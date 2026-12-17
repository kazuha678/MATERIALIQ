import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:materialiq/core/constants/app_roles.dart';
import 'package:materialiq/core/constants/storage_locations.dart';
import 'package:materialiq/core/errors/app_exception.dart';
import 'package:materialiq/data/repositories/drift_inspection_repository.dart';
import 'package:materialiq/data/repositories/drift_shipment_repository.dart';
import 'package:materialiq/data/repositories/drift_warehouse_repository.dart';
import 'package:materialiq/data/repositories/mock_repositories.dart';
import 'package:materialiq/data/seed/synthetic_seed_data.dart';
import 'package:materialiq/database/app_database.dart';
import 'package:materialiq/domain/models/domain_models.dart';

void main() {
  late AppDatabase db;
  late DriftInspectionRepository inspectionRepo;
  late DriftWarehouseRepository warehouseRepo;
  late UserProfile qc;
  late UserProfile warehouseOp;
  late String lotId;

  UserProfile userFor(UserRole role) {
    return SyntheticSeedData.demoUsers.firstWhere((u) => u.role == role);
  }

  List<InspectionChecklistItem> passAll(List<InspectionChecklistItem> items) {
    return items
        .map(
          (i) => InspectionChecklistItem(
            id: i.id,
            label: i.label,
            mandatory: i.mandatory,
            status: ChecklistStatus.pass,
          ),
        )
        .toList();
  }

  group('Stage 7: Drift Warehouse Repository', () {
    setUp(() async {
      db = AppDatabase.forTesting(NativeDatabase.memory());

      await DriftMasterDataRepository(db).seedIfEmpty();

      final shipmentRepo = DriftShipmentRepository(db);
      await shipmentRepo.seedIfEmpty();

      inspectionRepo = DriftInspectionRepository(db);
      await inspectionRepo.seedIfEmpty();

      warehouseRepo = DriftWarehouseRepository(db);

      qc = userFor(UserRole.qualityInspector);
      warehouseOp = userFor(UserRole.warehouseOperator);

      // Create genuine inventory through the QC workflow.
      final inspection = await inspectionRepo.getInspectionById(
        qc,
        'INS-2026-0415',
      );

      expect(inspection, isNotNull);

      await inspectionRepo.submitInspection(
        actor: qc,
        eventId: 'EVT-STAGE7-QC-001',
        inspectionId: inspection!.id,
        receivedQuantity: 18,
        acceptedQuantity: 15,
        rejectedQuantity: 3,
        packagingCondition: PackagingCondition.minorWear,
        physicalDamageObserved: true,
        physicalDamageReason:
            'Three units damaged during transit; the remaining 15 are usable.',
        specificationCompliant: true,
        decision: InspectionDecision.partiallyAccepted,
        rejectionReason: '3 units have thread damage.',
        checklist: passAll(inspection.checklist),
        packingStandardCompliant: false,
        packingAbnormalities: 'Missing protective thread caps.',
      );

      final lots =
          await db.warehouseDao
              .watchInventoryLots(
                facilityId: StorageLocations.defaultFacilityId,
              )
              .first;

      expect(lots.length, 1);
      expect(lots.single.quantity, 15);

      lotId = lots.single.id;
    });

    tearDown(() async {
      await db.close();
    });

    test('warehouse operator successfully assigns putaway', () async {
      await warehouseRepo.assignWarehousePutaway(
        actor: warehouseOp,
        eventId: 'EVT-STAGE7-PUT-001',
        lotId: lotId,
        targetLocationId: 'LOC-A1-02',
        operatorNote: 'Put away after QC clearance.',
      );
      // Replaying the same event must be rejected.
      await expectLater(
        warehouseRepo.assignWarehousePutaway(
          actor: warehouseOp,
          eventId: 'EVT-STAGE7-PUT-001',
          lotId: lotId,
          targetLocationId: 'LOC-A1-02',
          operatorNote: 'Duplicate retry attempt.',
        ),
        throwsA(isA<DuplicateEventException>()),
      );

      final lot = await db.warehouseDao.getInventoryLotById(
        lotId,
        facilityId: StorageLocations.defaultFacilityId,
      );

      expect(lot, isNotNull);
      expect(lot!.quantity, 15);
      expect(lot.locationId, 'LOC-A1-02');
      expect(lot.locationCode, 'BAY-A1 / RACK-04 / BIN-02');
      expect(lot.status, 'available');
      expect(lot.version, 2);

      final movements =
          await db.warehouseDao
              .watchStockMovements(
                facilityId: StorageLocations.defaultFacilityId,
              )
              .first;

      expect(movements.length, 2);
      expect(movements.any((m) => m.eventId == 'EVT-STAGE7-PUT-001'), isTrue);
    });
    test('rejects putaway when destination capacity is insufficient', () async {
      // Reduce the destination bin capacity to 10 units.
      await (db.update(db.warehouseLocationsTable)
        ..where((t) => t.id.equals('LOC-A1-02'))).write(
        const WarehouseLocationsTableCompanion(capacityUnits: Value(10)),
      );

      // The lot contains 15 units, so putaway must be rejected.
      await expectLater(
        warehouseRepo.assignWarehousePutaway(
          actor: warehouseOp,
          eventId: 'EVT-STAGE7-CAPACITY-001',
          lotId: lotId,
          targetLocationId: 'LOC-A1-02',
          operatorNote: 'Capacity validation test.',
        ),
        throwsA(isA<DomainValidationException>()),
      );

      // Failed putaway must leave the lot in staging.
      final lot = await db.warehouseDao.getInventoryLotById(
        lotId,
        facilityId: StorageLocations.defaultFacilityId,
      );

      expect(lot, isNotNull);
      expect(lot!.locationId, 'LOC-STG-01');
      expect(lot.status, 'pendingPutaway');
      expect(lot.version, 1);

      // Only the original receiving movement should exist.
      final movements =
          await db.warehouseDao
              .watchStockMovements(
                facilityId: StorageLocations.defaultFacilityId,
              )
              .first;

      expect(movements.length, 1);
    });

    test(
      'rejects putaway when lot material differs from source inspection',
      () async {
        await db.customStatement(
          'DROP TRIGGER IF EXISTS inventory_lot_relationship_update',
        );

        await (db.update(db.inventoryLotsTable)
          ..where((t) => t.id.equals(lotId))).write(
          const InventoryLotsTableCompanion(materialId: Value('MAT-104')),
        );

        await expectLater(
          warehouseRepo.assignWarehousePutaway(
            actor: warehouseOp,
            eventId: 'EVT-STAGE7-REL-MATERIAL-001',
            lotId: lotId,
            targetLocationId: 'LOC-A1-02',
            operatorNote: 'Material relationship validation test.',
          ),
          throwsA(isA<DomainValidationException>()),
        );

        final lot = await db.warehouseDao.getInventoryLotById(
          lotId,
          facilityId: StorageLocations.defaultFacilityId,
        );

        expect(lot, isNotNull);
        expect(lot!.materialId, 'MAT-104');
        expect(lot.status, 'pendingPutaway');
        expect(lot.locationId, 'LOC-STG-01');
        expect(lot.version, 1);

        final movements =
            await db.warehouseDao
                .watchStockMovements(
                  facilityId: StorageLocations.defaultFacilityId,
                )
                .first;

        expect(movements.length, 1);
        expect(
          movements.any((m) => m.eventId == 'EVT-STAGE7-REL-MATERIAL-001'),
          isFalse,
        );
      },
    );

    test(
      'rejects putaway when lot shipment reference differs from source inspection',
      () async {
        await db.customStatement(
          'DROP TRIGGER IF EXISTS inventory_lot_relationship_update',
        );

        await (db.update(db.inventoryLotsTable)
          ..where((t) => t.id.equals(lotId))).write(
          const InventoryLotsTableCompanion(
            shipmentRef: Value('SHP-TEST-MISMATCH'),
          ),
        );

        await expectLater(
          warehouseRepo.assignWarehousePutaway(
            actor: warehouseOp,
            eventId: 'EVT-STAGE7-REL-SHIPREF-001',
            lotId: lotId,
            targetLocationId: 'LOC-A1-02',
            operatorNote: 'Shipment reference validation test.',
          ),
          throwsA(isA<DomainValidationException>()),
        );

        final lot = await db.warehouseDao.getInventoryLotById(
          lotId,
          facilityId: StorageLocations.defaultFacilityId,
        );

        expect(lot, isNotNull);
        expect(lot!.shipmentRef, 'SHP-TEST-MISMATCH');
        expect(lot.status, 'pendingPutaway');
        expect(lot.locationId, 'LOC-STG-01');
        expect(lot.version, 1);

        final movements =
            await db.warehouseDao
                .watchStockMovements(
                  facilityId: StorageLocations.defaultFacilityId,
                )
                .first;

        expect(movements.length, 1);
        expect(
          movements.any((m) => m.eventId == 'EVT-STAGE7-REL-SHIPREF-001'),
          isFalse,
        );
      },
    );

    test(
      'database trigger rejects inventory lot relationship corruption',
      () async {
        await expectLater(
          db.customStatement(
            "UPDATE inventory_lots_table "
            "SET material_id = 'MAT-104' "
            "WHERE id = '$lotId'",
          ),
          throwsA(anything),
        );

        final lot = await db.warehouseDao.getInventoryLotById(
          lotId,
          facilityId: StorageLocations.defaultFacilityId,
        );

        expect(lot, isNotNull);
        expect(lot!.materialId, 'MAT-102');
        expect(lot.status, 'pendingPutaway');
        expect(lot.locationId, 'LOC-STG-01');
        expect(lot.version, 1);
      },
    );
    test(
      'database trigger rejects stock movement with mismatched material',
      () async {
        const eventId = 'EVT-STAGE7-INVALID-MATERIAL-001';

        await expectLater(
          db.customStatement(
            "INSERT INTO stock_movements_table "
            "(event_id, material_id, shipment_id, shipment_ref, facility_id, "
            "from_location_code, to_location_code, quantity_delta, unit, "
            "movement_type, performed_by, occurred_at, note, lot_id, quarantine_id) "
            "SELECT '$eventId', 'MAT-104', shipment_id, shipment_ref, facility_id, "
            "from_location_code, to_location_code, quantity_delta, unit, "
            "movement_type, performed_by, occurred_at, note, lot_id, quarantine_id "
            "FROM stock_movements_table "
            "WHERE event_id = 'EVT-STAGE7-QC-001_STOCK_RECEIVED'",
          ),
          throwsA(anything),
        );

        final movement = await db.warehouseDao.getStockMovementByEventId(
          eventId,
        );
        expect(movement, isNull);
      },
    );
    test(
      'database trigger rejects quarantine insert with mismatched facility',
      () async {
        await expectLater(
          db.customStatement(
            "INSERT INTO quarantine_records_table "
            "(id, material_id, shipment_id, shipment_ref, inspection_id, "
            "supplier_id, facility_id, quarantine_zone_code, quantity, unit, "
            "reason, disposition_status, created_at, version, sync_status) "
            "SELECT 'Q-INVALID-TEST', material_id, shipment_id, shipment_ref, "
            "inspection_id, supplier_id, 'FAC-HSR-02', quarantine_zone_code, "
            "quantity, unit, reason, disposition_status, created_at, version, "
            "sync_status FROM quarantine_records_table LIMIT 1",
          ),
          throwsA(anything),
        );

        final inserted =
            await db
                .customSelect(
                  "SELECT COUNT(*) AS total FROM quarantine_records_table "
                  "WHERE id = 'Q-INVALID-TEST'",
                )
                .getSingle();

        expect(inserted.read<int>('total'), 0);
      },
    );
    test(
      'database trigger rejects quarantine update with mismatched facility',
      () async {
        final quarantine =
            await db
                .customSelect(
                  "SELECT id, facility_id FROM quarantine_records_table",
                )
                .getSingle();

        final quarantineId = quarantine.read<String>('id');
        final originalFacility = quarantine.read<String>('facility_id');

        await expectLater(
          db.customStatement(
            "UPDATE quarantine_records_table "
            "SET facility_id = 'FAC-HSR-02' "
            "WHERE id = '$quarantineId'",
          ),
          throwsA(anything),
        );

        final unchanged =
            await db
                .customSelect(
                  "SELECT facility_id FROM quarantine_records_table "
                  "WHERE id = '$quarantineId'",
                )
                .getSingle();

        expect(unchanged.read<String>('facility_id'), originalFacility);
      },
    );
    test(
      'database trigger prevents changing a warehouse location referenced by inventory',
      () async {
        await expectLater(
          db.customStatement(
            "UPDATE warehouse_locations_table "
            "SET facility_id = 'FAC-HSR-02' "
            "WHERE id = 'LOC-STG-01'",
          ),
          throwsA(anything),
        );

        final location =
            await db
                .customSelect(
                  "SELECT facility_id FROM warehouse_locations_table "
                  "WHERE id = 'LOC-STG-01'",
                )
                .getSingle();

        expect(
          location.read<String>('facility_id'),
          StorageLocations.defaultFacilityId,
        );
      },
    );
    test('stock movement ledger prevents updates and deletions', () async {
      const eventId = 'EVT-STAGE7-QC-001_STOCK_RECEIVED';

      // Attempt to modify an existing stock movement.
      await expectLater(
        db.customStatement(
          "UPDATE stock_movements_table "
          "SET note = 'Tampered movement' "
          "WHERE event_id = '$eventId'",
        ),
        throwsA(anything),
      );

      // Attempt to delete the same stock movement.
      await expectLater(
        db.customStatement(
          "DELETE FROM stock_movements_table "
          "WHERE event_id = '$eventId'",
        ),
        throwsA(anything),
      );

      // The original record must still exist unchanged.
      final movement = await db.warehouseDao.getStockMovementByEventId(eventId);

      expect(movement, isNotNull);
      expect(movement!.note, 'Accepted quantity received after QC inspection.');
    });
  });
}
