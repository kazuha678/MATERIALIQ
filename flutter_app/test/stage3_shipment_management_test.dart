import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:materialiq/core/constants/app_roles.dart';
import 'package:materialiq/core/errors/app_exception.dart';
import 'package:materialiq/data/repositories/drift_shipment_repository.dart';
import 'package:materialiq/data/repositories/mock_repositories.dart';
import 'package:materialiq/data/seed/synthetic_seed_data.dart';
import 'package:materialiq/database/app_database.dart';
import 'package:materialiq/domain/models/domain_models.dart';
import 'package:materialiq/domain/rules/materialiq_rules.dart';
import 'package:materialiq/router/app_router.dart';
import 'package:materialiq/router/route_paths.dart';

void main() {
  group('Phase 2.3 Stage 3: Shipment management operations', () {
    late AppDatabase db;
    late DriftShipmentRepository repo;

    UserProfile userFor(UserRole role, {String? supplierId}) {
      final base = SyntheticSeedData.demoUsers.firstWhere(
        (u) => u.role == role,
      );
      if (role == UserRole.supplier && supplierId != null) {
        final supplier = SyntheticSeedData.suppliers.firstWhere(
          (s) => s.id == supplierId,
        );
        return UserProfile(
          id: base.id,
          name: supplier.contactName,
          role: UserRole.supplier,
          title: base.title,
          facilityId: 'SUP-FAC-${supplier.id}',
          facilityName: supplier.companyName,
          employeeCode: base.employeeCode,
          supplierId: supplier.id,
        );
      }
      return base;
    }

    setUp(() async {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      repo = DriftShipmentRepository(db);
      await DriftMasterDataRepository(db).seedIfEmpty();
      await repo.seedIfEmpty();
    });

    tearDown(() async {
      await db.close();
    });

    test(
      'records a checkpoint without changing stage and persists history, outbox, and version',
      () async {
        final warehouse = userFor(UserRole.warehouseOperator);
        final before = await repo.getShipmentById(warehouse, 'SHP-01');
        expect(before, isNotNull);
        expect(before!.stage, ShipmentStage.inTransit);
        final previousCheckpointCount = before.checkpoints.length;

        final updated = await repo.recordShipmentCheckpoint(
          actor: warehouse,
          eventId: 'EVT-CHK-01',
          shipmentId: 'SHP-01',
          note: '  Crossed Vellore toll plaza.  ',
        );

        expect(updated.stage, ShipmentStage.inTransit);
        expect(updated.version, before.version + 1);
        expect(updated.checkpoints.length, previousCheckpointCount + 1);
        expect(updated.checkpoints.last.note, 'Crossed Vellore toll plaza.');
        expect(updated.checkpoints.last.shipmentId, 'SHP-01');

        final reloaded = await repo.getShipmentById(warehouse, 'SHP-01');
        expect(reloaded!.checkpoints.length, updated.checkpoints.length);
        expect(reloaded.checkpoints.last.note, 'Crossed Vellore toll plaza.');

        final queued = await db.syncOutboxDao.getQueuedOperations();
        expect(queued.map((e) => e.eventId), contains('EVT-CHK-01'));
        expect(
          queued.singleWhere((e) => e.eventId == 'EVT-CHK-01').operationType,
          'record_shipment_checkpoint',
        );

        // Blank notes and replayed event IDs are rejected without writes.
        await expectLater(
          repo.recordShipmentCheckpoint(
            actor: warehouse,
            eventId: 'EVT-CHK-BLANK',
            shipmentId: 'SHP-01',
            note: '   ',
          ),
          throwsA(isA<DomainValidationException>()),
        );
        await expectLater(
          repo.recordShipmentCheckpoint(
            actor: warehouse,
            eventId: 'EVT-CHK-01',
            shipmentId: 'SHP-01',
            note: 'Replay attempt.',
          ),
          throwsA(isA<DuplicateEventException>()),
        );

        final afterFailures = await repo.getShipmentById(warehouse, 'SHP-01');
        expect(afterFailures!.checkpoints.length, updated.checkpoints.length);
      },
    );

    test(
      'validates permitted status transitions and persists valid stage advances',
      () async {
        final warehouse = userFor(UserRole.warehouseOperator);

        expect(
          canTransitionShipmentStage(
            ShipmentStage.inTransit,
            ShipmentStage.closed,
          ),
          isFalse,
        );
        await expectLater(
          repo.advanceShipmentStage(
            actor: warehouse,
            eventId: 'EVT-ADV-INVALID',
            shipmentId: 'SHP-01',
            nextStage: ShipmentStage.closed,
            note: 'Illegal jump.',
          ),
          throwsA(isA<InvalidStateTransitionException>()),
        );

        final unchanged = await repo.getShipmentById(warehouse, 'SHP-01');
        expect(unchanged!.stage, ShipmentStage.inTransit);

        final arrived = await repo.advanceShipmentStage(
          actor: warehouse,
          eventId: 'EVT-ADV-ARRIVED',
          shipmentId: 'SHP-01',
          nextStage: ShipmentStage.arrived,
          note: 'Vehicle entered the plant gate.',
        );
        expect(arrived.stage, ShipmentStage.arrived);
        expect(
          arrived.checkpoints.last.note,
          'Vehicle entered the plant gate.',
        );

        final atQc = await repo.advanceShipmentStage(
          actor: warehouse,
          eventId: 'EVT-ADV-QC',
          shipmentId: 'SHP-01',
          nextStage: ShipmentStage.inspectionPending,
          note: 'Moved to incoming QC bay.',
        );
        expect(atQc.stage, ShipmentStage.inspectionPending);

        final accepted = await repo.advanceShipmentStage(
          actor: warehouse,
          eventId: 'EVT-ADV-ACCEPTED',
          shipmentId: 'SHP-01',
          nextStage: ShipmentStage.accepted,
          note: 'Inspection accepted.',
        );
        expect(accepted.stage, ShipmentStage.accepted);

        await expectLater(
          repo.advanceShipmentStage(
            actor: warehouse,
            eventId: 'EVT-ADV-BACKWARDS',
            shipmentId: 'SHP-01',
            nextStage: ShipmentStage.inTransit,
            note: 'Backwards jump.',
          ),
          throwsA(isA<InvalidStateTransitionException>()),
        );

        final reloaded = await repo.getShipmentById(warehouse, 'SHP-01');
        expect(reloaded!.stage, ShipmentStage.accepted);
        expect(
          reloaded.checkpoints.map((c) => c.stage),
          containsAll([
            ShipmentStage.arrived,
            ShipmentStage.inspectionPending,
            ShipmentStage.accepted,
          ]),
        );
      },
    );

    test(
      'rejects invalid dock arrival operations and leaves shipment state untouched',
      () async {
        final warehouse = userFor(UserRole.warehouseOperator);

        // SHP-02 is already at inspectionPending and has an arrival record.
        await expectLater(
          repo.recordDockArrival(
            actor: warehouse,
            eventId: 'EVT-ARR-WRONG-STAGE',
            shipmentId: 'SHP-02',
            dockBay: 'Dock 01',
            podNote: 'Should be blocked.',
            arrivalTime: DateTime.utc(2026, 12, 1, 10, 0),
          ),
          throwsA(isA<DomainValidationException>()),
        );

        // SHP-01 arrival cannot precede dispatch.
        await expectLater(
          repo.recordDockArrival(
            actor: warehouse,
            eventId: 'EVT-ARR-EARLY',
            shipmentId: 'SHP-01',
            dockBay: 'Dock 03',
            podNote: 'Should be blocked.',
            arrivalTime: DateTime.utc(2026, 11, 29, 8, 0),
          ),
          throwsA(isA<DomainValidationException>()),
        );

        // Missing dock bay is rejected.
        await expectLater(
          repo.recordDockArrival(
            actor: warehouse,
            eventId: 'EVT-ARR-NO-DOCK',
            shipmentId: 'SHP-01',
            dockBay: '   ',
            podNote: 'Should be blocked.',
            arrivalTime: DateTime.utc(2026, 12, 1, 10, 0),
          ),
          throwsA(isA<DomainValidationException>()),
        );

        final unchanged = await repo.getShipmentById(warehouse, 'SHP-01');
        expect(unchanged!.stage, ShipmentStage.inTransit);
        expect(unchanged.actualArrivalDate, isNull);
        expect(unchanged.dockBay, isNull);
        expect(
          await repo.getVehicleArrivalByShipmentId(warehouse, 'SHP-01'),
          isNull,
        );

        final queuedEventIds =
            (await db.syncOutboxDao.getQueuedOperations())
                .map((e) => e.eventId)
                .toList();
        expect(queuedEventIds, isNot(contains('EVT-ARR-WRONG-STAGE')));
        expect(queuedEventIds, isNot(contains('EVT-ARR-EARLY')));
        expect(queuedEventIds, isNot(contains('EVT-ARR-NO-DOCK')));

        // A valid arrival persists and records the dock/arrival details.
        await repo.recordDockArrival(
          actor: warehouse,
          eventId: 'EVT-ARR-VALID',
          shipmentId: 'SHP-01',
          dockBay: 'Dock 05',
          podNote: 'Ten caged pallets unloaded intact.',
          arrivalTime: DateTime.utc(2026, 12, 2, 9, 30),
        );

        final arrived = await repo.getShipmentById(warehouse, 'SHP-01');
        expect(arrived!.stage, ShipmentStage.arrived);
        expect(arrived.dockBay, 'Dock 05');
        expect(
          arrived.actualArrivalDate!.toUtc(),
          DateTime.utc(2026, 12, 2, 9, 30),
        );
        expect(arrived.proofOfDeliveryRef, startsWith('POD-'));

        final arrival = await repo.getVehicleArrivalByShipmentId(
          warehouse,
          'SHP-01',
        );
        expect(arrival, isNotNull);
        expect(arrival!.dockBay, 'Dock 05');
        expect(arrival.gateInAt.toUtc(), DateTime.utc(2026, 12, 2, 9, 30));
      },
    );

    test(
      'reports delays with reason and revised ETA, and rejects invalid delay reports',
      () async {
        final procurement = userFor(UserRole.procurementOfficer);
        final revisedEta = DateTime.utc(2026, 12, 3, 10, 0);

        final delayed = await repo.reportShipmentDelay(
          actor: procurement,
          eventId: 'EVT-DELAY-MGMT',
          shipmentId: 'SHP-01',
          reason: '  Highway pile-up near Krishnagiri.  ',
          newExpectedDeliveryDate: revisedEta,
        );

        expect(delayed.isDelayed, isTrue);
        expect(delayed.delayReason, 'Highway pile-up near Krishnagiri.');
        expect(delayed.expectedDeliveryDate.toUtc(), revisedEta);
        expect(delayed.checkpoints.any((c) => c.isDelayEvent), isTrue);
        expect(
          delayed.checkpoints.singleWhere((c) => c.isDelayEvent).note,
          'Highway pile-up near Krishnagiri.',
        );

        final reloaded = await repo.getShipmentById(procurement, 'SHP-01');
        expect(reloaded!.isDelayed, isTrue);
        expect(reloaded.delayReason, 'Highway pile-up near Krishnagiri.');
        expect(reloaded.expectedDeliveryDate.toUtc(), revisedEta);

        final queued = await db.syncOutboxDao.getQueuedOperations();
        expect(
          queued
              .singleWhere((e) => e.eventId == 'EVT-DELAY-MGMT')
              .operationType,
          'report_shipment_delay',
        );

        await expectLater(
          repo.reportShipmentDelay(
            actor: procurement,
            eventId: 'EVT-DELAY-BLANK',
            shipmentId: 'SHP-01',
            reason: '   ',
            newExpectedDeliveryDate: revisedEta,
          ),
          throwsA(isA<DomainValidationException>()),
        );
        await expectLater(
          repo.reportShipmentDelay(
            actor: procurement,
            eventId: 'EVT-DELAY-EARLY',
            shipmentId: 'SHP-01',
            reason: 'Invalid revised ETA.',
            newExpectedDeliveryDate: DateTime.utc(2026, 11, 1),
          ),
          throwsA(isA<DomainValidationException>()),
        );

        final afterFailures = await repo.getShipmentById(procurement, 'SHP-01');
        expect(afterFailures!.delayReason, 'Highway pile-up near Krishnagiri.');
      },
    );

    test('guards shipment detail routes by role and supplier scope', () {
      final warehouse = userFor(UserRole.warehouseOperator);
      final supplier = userFor(UserRole.supplier, supplierId: 'SUP-04');

      expect(
        RoutePaths.employeeModuleForPath(RoutePaths.shipmentDetail('SHP-01')),
        EmployeeModuleId.shipments,
      );
      expect(
        evaluateRouteRedirect(warehouse, RoutePaths.shipmentDetail('SHP-01')),
        isNull,
      );
      expect(
        evaluateRouteRedirect(supplier, RoutePaths.shipmentDetail('SHP-01')),
        RoutePaths.supplierHome,
      );
    });
  });
}
