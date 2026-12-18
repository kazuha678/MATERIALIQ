import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:materialiq/core/constants/app_roles.dart';
import 'package:materialiq/core/constants/storage_locations.dart';
import 'package:materialiq/core/errors/app_exception.dart';
import 'package:materialiq/data/repositories/mock_repositories.dart';
import 'package:materialiq/data/seed/synthetic_seed_data.dart';
import 'package:materialiq/database/app_database.dart';
import 'package:materialiq/domain/models/domain_models.dart';
import 'package:materialiq/domain/rules/materialiq_rules.dart';

void main() {
  late AppDatabase db;
  late DriftMasterDataRepository masterRepo;
  late DriftAuditRepository auditRepo;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    masterRepo = DriftMasterDataRepository(db);
    auditRepo = DriftAuditRepository(db);
    await masterRepo.seedIfEmpty();
  });

  tearDown(() async {
    await db.close();
  });

  group('Stage 1 Drift Storage, Outbox Idempotency & Repository Security', () {
    test(
      'isolates suppliers and materials strictly by supplierId at repository/DAO layer',
      () async {
        final admin = SyntheticSeedData.demoUsers.firstWhere(
          (u) => u.role == UserRole.administrator,
        );
        final supplierOne = SyntheticSeedData.demoUsers.firstWhere(
          (u) => u.role == UserRole.supplier,
        );

        final allSuppliers = await masterRepo.watchSuppliers(admin).first;
        expect(allSuppliers.length, equals(5));

        final scopedSuppliers =
            await masterRepo.watchSuppliers(supplierOne).first;
        expect(scopedSuppliers.length, equals(1));
        expect(scopedSuppliers.single.id, equals('SUP-01'));

        final scopedMaterials =
            await masterRepo.watchMaterials(supplierOne).first;
        expect(scopedMaterials, isNotEmpty);
        expect(scopedMaterials.every((m) => m.supplierId == 'SUP-01'), isTrue);
      },
    );

    test(
      'blocks suppliers from internal warehouse locations and audit events in repositories',
      () async {
        final supplier = SyntheticSeedData.demoUsers.firstWhere(
          (u) => u.role == UserRole.supplier,
        );
        final warehouseRepo = MockWarehouseRepository(
          StockMovementLedgerGuard(),
        );

        expect(
          () => masterRepo.watchStorageLocations(supplier),
          throwsA(isA<UnauthorizedRoleException>()),
        );
        expect(
          () => auditRepo.watchAuditEvents(supplier),
          throwsA(isA<UnauthorizedRoleException>()),
        );
        expect(
          () => warehouseRepo.watchInventoryLots(supplier),
          throwsA(isA<UnauthorizedRoleException>()),
        );
        expect(
          () => warehouseRepo.watchQuarantineRecords(supplier),
          throwsA(isA<UnauthorizedRoleException>()),
        );
      },
    );

    test(
      'SyncOutboxDao prevents duplicate enqueueing for identical eventId',
      () async {
        final entry = SyncOutboxTableCompanion.insert(
          eventId: 'EVT-IDEMPOTENT-001',
          aggregateType: 'stock_movement',
          aggregateId: 'INV-01',
          operationType: 'assign_putaway',
          payloadJson: '{"lotId":"INV-01","targetLocationId":"LOC-A1-02"}',
          createdAt: DateTime.utc(2026, 12, 1, 9, 30),
        );

        final firstInsert = await db.syncOutboxDao.enqueueOperation(entry);
        final duplicateInsert = await db.syncOutboxDao.enqueueOperation(entry);

        expect(firstInsert, isTrue);
        expect(duplicateInsert, isFalse);

        final queued = await db.syncOutboxDao.getQueuedOperations();
        expect(queued.length, equals(1));
      },
    );

    test(
      'creates a remote delivery record when an outbox event is enqueued',
      () async {
        final now = DateTime.utc(2026, 12, 13, 9);

        final entry = SyncOutboxTableCompanion.insert(
          eventId: 'EVT-DELIVERY-001',
          aggregateType: 'stock_movement',
          aggregateId: 'INV-01',
          operationType: 'assign_putaway',
          payloadJson: '{"lotId":"INV-01"}',
          createdAt: now,
        );

        await db.syncOutboxDao.enqueueOperation(entry);

        final deliveries = await db.select(db.outboxDeliveriesTable).get();

        expect(deliveries.length, equals(1));
        expect(deliveries.single.eventId, equals('EVT-DELIVERY-001'));
        expect(deliveries.single.destination, equals('remote'));
        expect(deliveries.single.status, equals('queued'));
        expect(deliveries.single.attemptCount, equals(0));
      },
    );

    test('getDueDeliveries respects retry time and active locks', () async {
      final now = DateTime.utc(2026, 12, 13, 10);

      Future<void> enqueue(String eventId) async {
        await db.syncOutboxDao.enqueueOperation(
          SyncOutboxTableCompanion.insert(
            eventId: eventId,
            aggregateType: 'stock_movement',
            aggregateId: 'INV-01',
            operationType: 'assign_putaway',
            payloadJson: '{"lotId":"INV-01"}',
            createdAt: now,
          ),
        );
      }

      await enqueue('EVT-DUE-001');
      await enqueue('EVT-FUTURE-001');
      await enqueue('EVT-LOCKED-001');

      await (db.update(db.outboxDeliveriesTable)
        ..where((t) => t.eventId.equals('EVT-FUTURE-001'))).write(
        OutboxDeliveriesTableCompanion(
          nextAttemptAt: Value(now.add(const Duration(hours: 1))),
        ),
      );

      await (db.update(db.outboxDeliveriesTable)
        ..where((t) => t.eventId.equals('EVT-LOCKED-001'))).write(
        OutboxDeliveriesTableCompanion(
          lockedUntil: Value(now.add(const Duration(minutes: 5))),
        ),
      );

      final due = await db.syncOutboxDao.getDueDeliveries(now: now);

      expect(due.length, equals(1));
      expect(due.single.eventId, equals('EVT-DUE-001'));
    });

    test('claimDelivery allows only one successful claim', () async {
      final now = DateTime.utc(2026, 12, 13, 11);

      await db.syncOutboxDao.enqueueOperation(
        SyncOutboxTableCompanion.insert(
          eventId: 'EVT-CLAIM-001',
          aggregateType: 'stock_movement',
          aggregateId: 'INV-01',
          operationType: 'assign_putaway',
          payloadJson: '{"lotId":"INV-01"}',
          createdAt: now,
        ),
      );

      final firstClaim = await db.syncOutboxDao.claimDelivery(
        eventId: 'EVT-CLAIM-001',
        destination: 'remote',
        now: now,
        leaseDuration: const Duration(minutes: 2),
      );

      final secondClaim = await db.syncOutboxDao.claimDelivery(
        eventId: 'EVT-CLAIM-001',
        destination: 'remote',
        now: now,
        leaseDuration: const Duration(minutes: 2),
      );

      expect(firstClaim, isNotNull);
      expect(secondClaim, isNull);

      final deliveries = await db.select(db.outboxDeliveriesTable).get();

      expect(deliveries.single.status, equals('processing'));
      expect(
        deliveries.single.lockedUntil!.isAtSameMomentAs(
          now.add(const Duration(minutes: 2)),
        ),
        isTrue,
      );
    });

    test(
      'stale lease owner cannot modify a delivery reclaimed by another worker',
      () async {
        final firstNow = DateTime.utc(2026, 12, 13, 12);
        final secondNow = firstNow.add(const Duration(minutes: 3));

        await db.syncOutboxDao.enqueueOperation(
          SyncOutboxTableCompanion.insert(
            eventId: 'EVT-STALE-LEASE-001',
            aggregateType: 'stock_movement',
            aggregateId: 'INV-01',
            operationType: 'assign_putaway',
            payloadJson: '{"lotId":"INV-01"}',
            createdAt: firstNow,
          ),
        );

        final firstToken = await db.syncOutboxDao.claimDelivery(
          eventId: 'EVT-STALE-LEASE-001',
          destination: 'remote',
          now: firstNow,
          leaseDuration: const Duration(minutes: 2),
        );

        expect(firstToken, isNotNull);

        final secondToken = await db.syncOutboxDao.claimDelivery(
          eventId: 'EVT-STALE-LEASE-001',
          destination: 'remote',
          now: secondNow,
          leaseDuration: const Duration(minutes: 2),
        );

        expect(secondToken, isNotNull);
        expect(secondToken, isNot(equals(firstToken)));

        final parentBefore =
            await (db.select(db.syncOutboxTable)..where(
              (t) => t.eventId.equals('EVT-STALE-LEASE-001'),
            )).getSingle();

        expect(
          await db.syncOutboxDao.markDeliverySucceeded(
            eventId: 'EVT-STALE-LEASE-001',
            destination: 'remote',
            leaseToken: firstToken!,
            now: secondNow,
          ),
          isFalse,
        );

        expect(
          await db.syncOutboxDao.recordDeliveryFailure(
            eventId: 'EVT-STALE-LEASE-001',
            destination: 'remote',
            leaseToken: firstToken,
            nextAttemptCount: 1,
            nextAttemptAt: secondNow.add(const Duration(minutes: 2)),
            errorMessage: 'Stale worker failure',
            now: secondNow,
          ),
          isFalse,
        );

        expect(
          await db.syncOutboxDao.releaseDeliveryForRetry(
            eventId: 'EVT-STALE-LEASE-001',
            destination: 'remote',
            leaseToken: firstToken,
            now: secondNow,
          ),
          isFalse,
        );

        expect(
          await db.syncOutboxDao.markDeliveryConflict(
            eventId: 'EVT-STALE-LEASE-001',
            destination: 'remote',
            leaseToken: firstToken,
            reason: 'Stale worker conflict',
            now: secondNow,
          ),
          isFalse,
        );

        final deliveryAfterStaleAttempts =
            await (db.select(db.outboxDeliveriesTable)..where(
              (t) => t.eventId.equals('EVT-STALE-LEASE-001'),
            )).getSingle();

        final parentAfterStaleAttempts =
            await (db.select(db.syncOutboxTable)..where(
              (t) => t.eventId.equals('EVT-STALE-LEASE-001'),
            )).getSingle();

        expect(deliveryAfterStaleAttempts.status, equals('processing'));
        expect(deliveryAfterStaleAttempts.leaseToken, equals(secondToken));
        expect(parentAfterStaleAttempts.status, equals(parentBefore.status));

        expect(
          await db.syncOutboxDao.markDeliverySucceeded(
            eventId: 'EVT-STALE-LEASE-001',
            destination: 'remote',
            leaseToken: secondToken!,
            now: secondNow,
          ),
          isTrue,
        );

        final finalDelivery =
            await (db.select(db.outboxDeliveriesTable)..where(
              (t) => t.eventId.equals('EVT-STALE-LEASE-001'),
            )).getSingle();

        final finalParent =
            await (db.select(db.syncOutboxTable)..where(
              (t) => t.eventId.equals('EVT-STALE-LEASE-001'),
            )).getSingle();

        expect(finalDelivery.status, equals('delivered'));
        expect(finalDelivery.leaseToken, isNull);
        expect(finalParent.status, equals('synced'));
      },
    );
    test('markDeliverySucceeded updates delivery and parent status', () async {
      final now = DateTime.utc(2026, 12, 13, 12);

      await db.syncOutboxDao.enqueueOperation(
        SyncOutboxTableCompanion.insert(
          eventId: 'EVT-SUCCESS-001',
          aggregateType: 'stock_movement',
          aggregateId: 'INV-01',
          operationType: 'assign_putaway',
          payloadJson: '{"lotId":"INV-01"}',
          createdAt: now,
        ),
      );

      final leaseToken = await db.syncOutboxDao.claimDelivery(
        eventId: 'EVT-SUCCESS-001',
        destination: 'remote',
        now: now,
        leaseDuration: const Duration(minutes: 2),
      );

      await db.syncOutboxDao.markDeliverySucceeded(
        eventId: 'EVT-SUCCESS-001',
        destination: 'remote',
        leaseToken: leaseToken!,
        now: now.add(const Duration(seconds: 10)),
      );

      final delivery =
          await (db.select(db.outboxDeliveriesTable)
            ..where((t) => t.eventId.equals('EVT-SUCCESS-001'))).getSingle();

      final parent =
          await (db.select(db.syncOutboxTable)
            ..where((t) => t.eventId.equals('EVT-SUCCESS-001'))).getSingle();

      expect(delivery.status, equals('delivered'));
      expect(delivery.lockedUntil, isNull);
      expect(delivery.nextAttemptAt, isNull);
      expect(parent.status, equals('synced'));
    });

    test('recordDeliveryFailure updates delivery and parent status', () async {
      final now = DateTime.utc(2026, 12, 13, 12);
      final retryAt = now.add(const Duration(minutes: 2));

      await db.syncOutboxDao.enqueueOperation(
        SyncOutboxTableCompanion.insert(
          eventId: 'EVT-FAILURE-001',
          aggregateType: 'stock_movement',
          aggregateId: 'INV-01',
          operationType: 'assign_putaway',
          payloadJson: '{"lotId":"INV-01"}',
          createdAt: now,
        ),
      );

      final leaseToken = await db.syncOutboxDao.claimDelivery(
        eventId: 'EVT-FAILURE-001',
        destination: 'remote',
        now: now,
        leaseDuration: const Duration(minutes: 2),
      );

      await db.syncOutboxDao.recordDeliveryFailure(
        eventId: 'EVT-FAILURE-001',
        destination: 'remote',
        leaseToken: leaseToken!,
        nextAttemptCount: 1,
        nextAttemptAt: retryAt,
        errorMessage: 'Temporary network error',
        now: now,
      );

      final delivery =
          await (db.select(db.outboxDeliveriesTable)
            ..where((t) => t.eventId.equals('EVT-FAILURE-001'))).getSingle();

      final parent =
          await (db.select(db.syncOutboxTable)
            ..where((t) => t.eventId.equals('EVT-FAILURE-001'))).getSingle();

      expect(delivery.status, equals('failed'));
      expect(delivery.attemptCount, equals(1));
      expect(delivery.nextAttemptAt?.isAtSameMomentAs(retryAt), isTrue);
      expect(delivery.lockedUntil, isNull);
      expect(delivery.lastError, equals('Temporary network error'));
      expect(parent.status, equals('failed'));
    });

    test(
      'recordDeliveryFailure moves delivery to dead letter after 8 attempts',
      () async {
        final now = DateTime.utc(2026, 12, 13, 12);
        final retryAt = now.add(const Duration(minutes: 2));

        await db.syncOutboxDao.enqueueOperation(
          SyncOutboxTableCompanion.insert(
            eventId: 'EVT-DEAD-LETTER-001',
            aggregateType: 'stock_movement',
            aggregateId: 'INV-01',
            operationType: 'assign_putaway',
            payloadJson: '{"lotId":"INV-01"}',
            createdAt: now,
          ),
        );

        final leaseToken = await db.syncOutboxDao.claimDelivery(
          eventId: 'EVT-DEAD-LETTER-001',
          destination: 'remote',
          now: now,
          leaseDuration: const Duration(minutes: 2),
        );

        await db.syncOutboxDao.recordDeliveryFailure(
          eventId: 'EVT-DEAD-LETTER-001',
          destination: 'remote',
          leaseToken: leaseToken!,
          nextAttemptCount: 8,
          nextAttemptAt: retryAt,
          errorMessage: 'Maximum retry attempts reached',
          now: now,
        );

        final delivery =
            await (db.select(db.outboxDeliveriesTable)..where(
              (t) => t.eventId.equals('EVT-DEAD-LETTER-001'),
            )).getSingle();

        final parent =
            await (db.select(db.syncOutboxTable)..where(
              (t) => t.eventId.equals('EVT-DEAD-LETTER-001'),
            )).getSingle();

        final dueDeliveries = await db.syncOutboxDao.getDueDeliveries(
          now: now.add(const Duration(days: 1)),
        );

        expect(delivery.status, equals('dead_letter'));
        expect(delivery.attemptCount, equals(8));
        expect(delivery.lockedUntil, isNull);
        expect(delivery.lastError, equals('Maximum retry attempts reached'));
        expect(parent.status, equals('dead_letter'));
        expect(
          dueDeliveries.any((item) => item.eventId == 'EVT-DEAD-LETTER-001'),
          isFalse,
        );
      },
    );
    test(
      'MockWarehouseRepository executes putaway and blocks duplicate eventIds and unauthorized roles',
      () async {
        final warehouseOp = SyntheticSeedData.demoUsers.firstWhere(
          (u) => u.role == UserRole.warehouseOperator,
        );
        final qcInspector = SyntheticSeedData.demoUsers.firstWhere(
          (u) => u.role == UserRole.qualityInspector,
        );

        final repo = MockWarehouseRepository(StockMovementLedgerGuard())
          ..seedTestInventory(
            lots: [
              InventoryLot(
                id: 'INV-TEST-01',
                materialId: 'MAT-101',
                shipmentId: 'SHP-01',
                shipmentRef: 'SHP-2026-0895',
                facilityId: StorageLocations.defaultFacilityId,
                locationId: 'LOC-STG-01',
                locationCode: StorageLocations.stagingBay,
                quantity: 40,
                unit: 'PCS',
                status: InventoryLotStatus.pendingPutaway,
                updatedAt: DateTime.utc(2026, 12, 1),
              ),
              InventoryLot(
                id: 'INV-TEST-02',
                materialId: 'MAT-101',
                shipmentId: 'SHP-02',
                shipmentRef: 'SHP-2026-0896',
                facilityId: StorageLocations.defaultFacilityId,
                locationId: 'LOC-STG-01',
                locationCode: StorageLocations.stagingBay,
                quantity: 20,
                unit: 'PCS',
                status: InventoryLotStatus.pendingPutaway,
                updatedAt: DateTime.utc(2026, 12, 1),
              ),
            ],
            quarantined: [
              QuarantineRecord(
                id: 'QRN-TEST-01',
                materialId: 'MAT-103',
                shipmentId: 'SHP-03',
                shipmentRef: 'SHP-2026-0891',
                inspectionId: 'INS-2026-0411',
                supplierId: 'SUP-01',
                facilityId: StorageLocations.defaultFacilityId,
                quarantineZoneCode: StorageLocations.quarantineZoneQ1,
                quantity: 6,
                unit: 'PCS',
                reason: 'Torn VCI liner',
                dispositionStatus: 'Isolated',
                createdAt: DateTime.utc(2026, 12, 1),
              ),
            ],
          );

        // Quality inspector cannot perform warehouse putaway
        await expectLater(
          repo.assignWarehousePutaway(
            actor: qcInspector,
            eventId: 'EVT-UNAUTHORIZED',
            lotId: 'INV-TEST-01',
            targetLocationId: 'LOC-A1-02',
            operatorNote: 'Unauthorized attempt',
          ),
          throwsA(isA<UnauthorizedRoleException>()),
        );

        // Warehouse operator assigns putaway cleanly
        await repo.assignWarehousePutaway(
          actor: warehouseOp,
          eventId: 'EVT-PUT-100',
          lotId: 'INV-TEST-01',
          targetLocationId: 'LOC-A1-02',
          operatorNote: 'Placed into BAY-A1',
        );

        final lots = await repo.watchInventoryLots(warehouseOp).first;
        final completedLot = lots.firstWhere((l) => l.id == 'INV-TEST-01');
        expect(completedLot.status, equals(InventoryLotStatus.available));
        expect(completedLot.locationId, equals('LOC-A1-02'));

        final movements = await repo.watchStockMovements(warehouseOp).first;
        expect(movements.length, equals(1));
        expect(movements.single.eventId, equals('EVT-PUT-100'));

        // Quarantined record stays isolated and never appears in available inventory lots
        final quarantined =
            await repo.watchQuarantineRecords(warehouseOp).first;
        expect(quarantined.length, equals(1));
        expect(lots.any((l) => l.shipmentId == 'SHP-03'), isFalse);

        // Duplicate eventId blocked by StockMovementLedgerGuard even on another pending lot
        await expectLater(
          repo.assignWarehousePutaway(
            actor: warehouseOp,
            eventId: 'EVT-PUT-100',
            lotId: 'INV-TEST-02',
            targetLocationId: 'LOC-A1-02',
            operatorNote: 'Replay',
          ),
          throwsA(isA<DuplicateEventException>()),
        );
      },
    );
  });
}
