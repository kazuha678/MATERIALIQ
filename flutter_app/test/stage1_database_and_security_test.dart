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
    test('isolates suppliers and materials strictly by supplierId at repository/DAO layer', () async {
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
      expect(
        scopedMaterials.every((m) => m.supplierId == 'SUP-01'),
        isTrue,
      );
    });

    test('blocks suppliers from internal warehouse locations and audit events in repositories', () async {
      final supplier = SyntheticSeedData.demoUsers.firstWhere(
        (u) => u.role == UserRole.supplier,
      );
      final warehouseRepo = MockWarehouseRepository(StockMovementLedgerGuard());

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
    });

    test('SyncOutboxDao prevents duplicate enqueueing for identical eventId', () async {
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
    });

    test('MockWarehouseRepository executes putaway and blocks duplicate eventIds and unauthorized roles', () async {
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
      final quarantined = await repo.watchQuarantineRecords(warehouseOp).first;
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
    });
  });
}
