import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'daos/stage1_daos.dart';
import 'daos/stage2_po_packing_daos.dart';
import 'daos/stage3_shipment_arrival_daos.dart';
import 'daos/stage4_scan_daos.dart';
import 'daos/stage5_inspection_daos.dart';
import 'daos/warehouse_dao.dart';
import 'tables/stage1_tables.dart';
import 'tables/stage2_po_packing_tables.dart';
import 'tables/stage3_shipment_arrival_tables.dart';
import 'tables/stage4_scan_tables.dart';
import 'tables/stage5_inspection_tables.dart';
import 'tables/stage6_outbox_tables.dart';
import 'tables/stage7_warehouse_tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    UsersTable,
    SuppliersTable,
    MaterialsTable,
    WarehouseLocationsTable,
    SyncOutboxTable,
    OutboxDeliveriesTable,
    AuditEventsTable,
    PackingInstructionsTable,
    PurchaseOrdersTable,
    PackingAcknowledgementsTable,
    ShipmentsTable,
    ShipmentCheckpointsTable,
    VehicleArrivalsTable,
    ScanHistoryTable,
    InspectionRecordsTable,
    InspectionEvidenceTable,
    QuarantineRecordsTable,
    InventoryLotsTable,
    StockMovementsTable,
  ],
  daos: [
    MasterDataDao,
    SyncOutboxDao,
    PackingStandardsDao,
    PurchaseOrderDao,
    ShipmentDao,
    ScanHistoryDao,
    InspectionDao,
    WarehouseDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  factory AppDatabase.forTesting(QueryExecutor executor) =>
      AppDatabase(executor);

  static Future<AppDatabase> openLocal() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'materialiq_v1.sqlite'));
    return AppDatabase(NativeDatabase.createInBackground(file));
  }

  @override
  int get schemaVersion => 11;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _createStockMovementLedgerTriggers();
      await _validateRelationshipIntegrityData();
      await _createRelationshipIntegrityTriggers();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.createTable(packingInstructionsTable);
        await m.createTable(purchaseOrdersTable);
        await m.createTable(packingAcknowledgementsTable);
        await m.createIndex(idxPackingInstructionsMaterial);
        await m.createIndex(idxPurchaseOrdersSupplier);
        await m.createIndex(idxPurchaseOrdersMaterial);
        await m.createIndex(idxPurchaseOrdersPackingInstruction);
        await m.createIndex(idxPurchaseOrdersStatus);
        await m.createIndex(idxPurchaseOrdersFacility);
        await m.createIndex(idxPackingAcksSupplier);
        await m.createIndex(idxPackingAcksPo);
        await m.createIndex(idxPackingAcksInstruction);
      }
      if (from < 3) {
        await m.createTable(shipmentsTable);
        await m.createTable(shipmentCheckpointsTable);
        await m.createTable(vehicleArrivalsTable);
        await m.createIndex(idxShipmentsPo);
        await m.createIndex(idxShipmentsSupplier);
        await m.createIndex(idxShipmentsMaterial);
        await m.createIndex(idxShipmentsStage);
        await m.createIndex(idxShipmentsFacility);
        await m.createIndex(idxShipmentCheckpointsShipment);
        await m.createIndex(idxShipmentCheckpointsSupplier);
        await m.createIndex(idxVehicleArrivalsShipment);
        await m.createIndex(idxVehicleArrivalsPo);
        await m.createIndex(idxVehicleArrivalsSupplier);
        await m.createIndex(idxVehicleArrivalsVehicle);
      }
      if (from < 4) {
        await m.createTable(scanHistoryTable);
        await m.createIndex(idxScanHistoryScannedAt);
        await m.createIndex(idxScanHistoryActor);
        await m.createIndex(idxScanHistoryRaw);
      }
      if (from < 5) {
        await m.createTable(inspectionRecordsTable);
        await m.createTable(inspectionEvidenceTable);
        await m.createTable(quarantineRecordsTable);
        await m.createIndex(idxInspectionsShipment);
        await m.createIndex(idxInspectionsSupplier);
        await m.createIndex(idxInspectionsDecision);
        await m.createIndex(idxInspectionEvidenceInspection);
        await m.createIndex(idxQuarantineShipment);
        await m.createIndex(idxQuarantineSupplier);
        await m.createIndex(idxQuarantineStatus);
      }
      if (from < 6) {
        await m.createTable(outboxDeliveriesTable);

        final outboxColumns =
            await customSelect('PRAGMA table_info(sync_outbox_table)').get();

        final columnNames =
            outboxColumns.map((row) => row.read<String>('name')).toSet();

        if (columnNames.containsAll({
          'event_id',
          'operation_type',
          'created_at',
        })) {
          await customStatement('''
      INSERT INTO outbox_deliveries_table (
        event_id,
        destination,
	status,
        created_at,
        updated_at
      )
      SELECT
        event_id,
        CASE
          WHEN operation_type = 'inspection_alert_email' THEN 'email'
          WHEN operation_type = 'update_vehicle_tat' THEN 'tat'
	  WHEN operation_type = 'generate_demo_inspection' THEN 'local_only'
          ELSE 'remote'
          END,

        CASE
          WHEN operation_type = 'generate_demo_inspection' THEN 'skipped'
          ELSE 'queued'
          END,
        created_at,
        created_at
      FROM sync_outbox_table
    ''');

          await customStatement('''
            UPDATE sync_outbox_table
            SET status = 'local_only'
            WHERE operation_type = 'generate_demo_inspection'
          ''');
        }
      }
      if (from < 7) {
        await m.createTable(inventoryLotsTable);
        await m.createTable(stockMovementsTable);
        await m.createIndex(idxInventoryLotsShipment);
        await m.createIndex(idxInventoryLotsMaterial);
        await m.createIndex(idxInventoryLotsLocation);
        await m.createIndex(idxInventoryLotsStatus);
        await m.createIndex(idxStockMovementsLot);
        await m.createIndex(idxStockMovementsShipment);
        await m.createIndex(idxStockMovementsOccurred);
        await m.createIndex(idxStockMovementsType);
      }
      if (from >= 5 && from < 8) {
        final inspectionTable =
            await customSelect('''
    SELECT name
    FROM sqlite_master
    WHERE type = 'table'
      AND name = 'inspection_records_table'
  ''').get();

        if (inspectionTable.isNotEmpty) {
          await m.addColumn(
            inspectionRecordsTable,
            inspectionRecordsTable.physicalDamageReason,
          );
        }
      }
      if (from >= 6 && from < 11) {
        await m.addColumn(
          outboxDeliveriesTable,
          outboxDeliveriesTable.leaseToken,
        );
      }
      await _createStockMovementLedgerTriggers();

      final hasRelationshipSchema = await _hasRelationshipIntegritySchema();

      if (from >= 8 && !hasRelationshipSchema) {
        throw StateError(
          'Cannot upgrade to schema version 10: required relationship '
          'tables or columns are missing.',
        );
      }

      if (hasRelationshipSchema) {
        await _validateRelationshipIntegrityData();
        await _createRelationshipIntegrityTriggers();
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  Future<void> _createStockMovementLedgerTriggers() async {
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS stock_movements_no_update
      BEFORE UPDATE ON stock_movements_table
      BEGIN
        SELECT RAISE(ABORT, 'Stock movements are append-only');
      END;
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS stock_movements_no_delete
      BEFORE DELETE ON stock_movements_table
      BEGIN
        SELECT RAISE(ABORT, 'Stock movements are append-only');
      END;
    ''');
  }

  Future<bool> _hasRelationshipIntegritySchema() async {
    const requiredColumns = <String, Set<String>>{
      'shipments_table': {
        'id',
        'shipment_ref',
        'supplier_id',
        'facility_id',
        'material_id',
        'expected_quantity',
        'unit',
      },
      'inspection_records_table': {
        'id',
        'shipment_id',
        'shipment_ref',
        'material_id',
        'supplier_id',
        'facility_id',
        'expected_quantity',
      },
      'inventory_lots_table': {
        'id',
        'inspection_id',
        'material_id',
        'shipment_id',
        'shipment_ref',
        'facility_id',
        'location_id',
        'location_code',
        'quantity',
        'unit',
      },
      'quarantine_records_table': {
        'id',
        'inspection_id',
        'material_id',
        'shipment_id',
        'shipment_ref',
        'supplier_id',
        'facility_id',
        'quantity',
        'unit',
      },
      'stock_movements_table': {
        'event_id',
        'material_id',
        'shipment_id',
        'shipment_ref',
        'facility_id',
        'unit',
        'lot_id',
        'quarantine_id',
      },
      'warehouse_locations_table': {'id', 'facility_id', 'code'},
    };

    for (final entry in requiredColumns.entries) {
      final rows = await customSelect('PRAGMA table_info(${entry.key})').get();

      final actualColumns = rows.map((row) => row.read<String>('name')).toSet();

      if (!actualColumns.containsAll(entry.value)) {
        return false;
      }
    }

    return true;
  }

  Future<void> _validateRelationshipIntegrityData() async {
    Future<void> assertNoInvalidRows(String description, String query) async {
      final result = await customSelect(query).getSingle();
      final count = result.read<int>('invalid_count');

      if (count > 0) {
        throw StateError(
          '$description: $count inconsistent row(s) found. '
          'Repair the data before completing the database migration.',
        );
      }
    }

    await assertNoInvalidRows('Inspection relationships', '''
        SELECT COUNT(*) AS invalid_count
        FROM inspection_records_table i
        LEFT JOIN shipments_table s ON s.id = i.shipment_id
        WHERE s.id IS NULL
          OR s.shipment_ref != i.shipment_ref
          OR s.material_id != i.material_id
          OR s.supplier_id != i.supplier_id
          OR s.facility_id != i.facility_id
          OR s.expected_quantity != i.expected_quantity
    ''');
    await assertNoInvalidRows('Inventory lot relationships', '''
        SELECT COUNT(*) AS invalid_count
        FROM inventory_lots_table l
        LEFT JOIN inspection_records_table i ON i.id = l.inspection_id
        LEFT JOIN shipments_table s ON s.id = l.shipment_id
        LEFT JOIN warehouse_locations_table w ON w.id = l.location_id
        WHERE i.id IS NULL
          OR s.id IS NULL
          OR w.id IS NULL
          OR i.shipment_id != l.shipment_id
          OR i.shipment_ref != l.shipment_ref
          OR i.material_id != l.material_id
          OR i.facility_id != l.facility_id
          OR i.supplier_id != s.supplier_id
          OR i.expected_quantity != s.expected_quantity
          OR s.shipment_ref != l.shipment_ref
          OR s.material_id != l.material_id
          OR s.facility_id != l.facility_id
          OR s.unit != l.unit
          OR w.facility_id != l.facility_id
          OR w.code != l.location_code
      ''');

    await assertNoInvalidRows('Quarantine record relationships', '''
        SELECT COUNT(*) AS invalid_count
        FROM quarantine_records_table q
        LEFT JOIN inspection_records_table i ON i.id = q.inspection_id
        LEFT JOIN shipments_table s ON s.id = q.shipment_id
        WHERE i.id IS NULL
          OR s.id IS NULL
          OR i.shipment_id != q.shipment_id
          OR i.shipment_ref != q.shipment_ref
          OR i.material_id != q.material_id
          OR i.supplier_id != q.supplier_id
          OR i.facility_id != q.facility_id
          OR i.expected_quantity != s.expected_quantity
          OR s.shipment_ref != q.shipment_ref
          OR s.material_id != q.material_id
          OR s.supplier_id != q.supplier_id
          OR s.facility_id != q.facility_id
          OR s.unit != q.unit
      ''');

    await assertNoInvalidRows('Stock movement relationships', '''
        SELECT COUNT(*) AS invalid_count
        FROM stock_movements_table m
        LEFT JOIN shipments_table s ON s.id = m.shipment_id
        LEFT JOIN inventory_lots_table l ON l.id = m.lot_id
        LEFT JOIN quarantine_records_table q ON q.id = m.quarantine_id
        WHERE s.id IS NULL
          OR s.shipment_ref != m.shipment_ref
          OR s.material_id != m.material_id
          OR s.facility_id != m.facility_id
          OR s.unit != m.unit
          OR (
            m.lot_id IS NOT NULL
            AND (
              l.id IS NULL
              OR l.shipment_id != m.shipment_id
              OR l.shipment_ref != m.shipment_ref
              OR l.material_id != m.material_id
              OR l.facility_id != m.facility_id
              OR l.unit != m.unit
            )
          )
          OR (
            m.quarantine_id IS NOT NULL
            AND (
              q.id IS NULL
              OR q.shipment_id != m.shipment_id
              OR q.shipment_ref != m.shipment_ref
              OR q.material_id != m.material_id
              OR q.facility_id != m.facility_id
              OR q.unit != m.unit
            )
          )
      ''');
  }

  Future<void> _createRelationshipIntegrityTriggers() async {
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS inventory_lot_relationship_insert
      BEFORE INSERT ON inventory_lots_table
      BEGIN
        SELECT CASE WHEN NOT EXISTS (
          SELECT 1
          FROM inspection_records_table i
          JOIN shipments_table s ON s.id = NEW.shipment_id
          JOIN warehouse_locations_table w ON w.id = NEW.location_id
          WHERE i.id = NEW.inspection_id
            AND i.shipment_id = NEW.shipment_id
            AND i.shipment_ref = NEW.shipment_ref
            AND i.material_id = NEW.material_id
            AND i.facility_id = NEW.facility_id
            AND i.supplier_id = s.supplier_id
            AND i.expected_quantity = s.expected_quantity
            AND s.shipment_ref = NEW.shipment_ref
            AND s.material_id = NEW.material_id
            AND s.facility_id = NEW.facility_id
            AND s.unit = NEW.unit
            AND w.facility_id = NEW.facility_id
            AND w.code = NEW.location_code
        ) THEN RAISE(ABORT, 'Inventory lot source relationship is invalid') END;
      END;
    ''');

    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS inventory_lot_relationship_update
      BEFORE UPDATE ON inventory_lots_table
      BEGIN
        SELECT CASE WHEN NOT EXISTS (
          SELECT 1
          FROM inspection_records_table i
          JOIN shipments_table s ON s.id = NEW.shipment_id
          JOIN warehouse_locations_table w ON w.id = NEW.location_id
          WHERE i.id = NEW.inspection_id
            AND i.shipment_id = NEW.shipment_id
            AND i.shipment_ref = NEW.shipment_ref
            AND i.material_id = NEW.material_id
            AND i.facility_id = NEW.facility_id
            AND i.supplier_id = s.supplier_id
            AND i.expected_quantity = s.expected_quantity
            AND s.shipment_ref = NEW.shipment_ref
            AND s.material_id = NEW.material_id
            AND s.facility_id = NEW.facility_id
            AND s.unit = NEW.unit
            AND w.facility_id = NEW.facility_id
            AND w.code = NEW.location_code
        ) THEN RAISE(ABORT, 'Inventory lot source relationship is invalid') END;
      END;
    ''');

    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS quarantine_relationship_insert
      BEFORE INSERT ON quarantine_records_table
      BEGIN
        SELECT CASE WHEN NOT EXISTS (
          SELECT 1
          FROM inspection_records_table i
          JOIN shipments_table s ON s.id = NEW.shipment_id
          WHERE i.id = NEW.inspection_id
            AND i.shipment_id = NEW.shipment_id
            AND i.shipment_ref = NEW.shipment_ref
            AND i.material_id = NEW.material_id
            AND i.supplier_id = NEW.supplier_id
            AND i.facility_id = NEW.facility_id
            AND i.expected_quantity = s.expected_quantity
            AND s.shipment_ref = NEW.shipment_ref
            AND s.material_id = NEW.material_id
            AND s.supplier_id = NEW.supplier_id
            AND s.facility_id = NEW.facility_id
            AND s.unit = NEW.unit
        ) THEN RAISE(ABORT, 'Quarantine source relationship is invalid') END;
      END;
    ''');

    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS quarantine_relationship_update
      BEFORE UPDATE ON quarantine_records_table
      BEGIN
        SELECT CASE WHEN NOT EXISTS (
          SELECT 1
          FROM inspection_records_table i
          JOIN shipments_table s ON s.id = NEW.shipment_id
          WHERE i.id = NEW.inspection_id
            AND i.shipment_id = NEW.shipment_id
            AND i.shipment_ref = NEW.shipment_ref
            AND i.material_id = NEW.material_id
            AND i.supplier_id = NEW.supplier_id
            AND i.facility_id = NEW.facility_id
            AND i.expected_quantity = s.expected_quantity
            AND s.shipment_ref = NEW.shipment_ref
            AND s.material_id = NEW.material_id
            AND s.supplier_id = NEW.supplier_id
            AND s.facility_id = NEW.facility_id
            AND s.unit = NEW.unit
        ) THEN RAISE(ABORT, 'Quarantine source relationship is invalid') END;
      END;
    ''');

    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS stock_movement_relationship_insert
      BEFORE INSERT ON stock_movements_table
      BEGIN
        SELECT CASE WHEN NOT EXISTS (
          SELECT 1
          FROM shipments_table s
          WHERE s.id = NEW.shipment_id
            AND s.shipment_ref = NEW.shipment_ref
            AND s.material_id = NEW.material_id
            AND s.facility_id = NEW.facility_id
            AND s.unit = NEW.unit
        ) THEN RAISE(ABORT, 'Stock movement shipment relationship is invalid') END;

        SELECT CASE WHEN NEW.lot_id IS NOT NULL AND NOT EXISTS (
          SELECT 1
          FROM inventory_lots_table l
          WHERE l.id = NEW.lot_id
            AND l.shipment_id = NEW.shipment_id
            AND l.shipment_ref = NEW.shipment_ref
            AND l.material_id = NEW.material_id
            AND l.facility_id = NEW.facility_id
            AND l.unit = NEW.unit
        ) THEN RAISE(ABORT, 'Stock movement inventory lot relationship is invalid') END;

        SELECT CASE WHEN NEW.quarantine_id IS NOT NULL AND NOT EXISTS (
          SELECT 1
          FROM quarantine_records_table q
          WHERE q.id = NEW.quarantine_id
            AND q.shipment_id = NEW.shipment_id
            AND q.shipment_ref = NEW.shipment_ref
            AND q.material_id = NEW.material_id
            AND q.facility_id = NEW.facility_id
            AND q.unit = NEW.unit
        ) THEN RAISE(ABORT, 'Stock movement quarantine relationship is invalid') END;
      END;
    ''');

    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS shipment_relationship_update
      BEFORE UPDATE ON shipments_table
      BEGIN
        SELECT CASE WHEN EXISTS (
          SELECT 1 FROM inspection_records_table i
          WHERE i.shipment_id = OLD.id
            AND (
              i.shipment_ref != NEW.shipment_ref
              OR i.material_id != NEW.material_id
              OR i.supplier_id != NEW.supplier_id
              OR i.facility_id != NEW.facility_id
              OR i.expected_quantity != NEW.expected_quantity
            )
        ) THEN RAISE(ABORT, 'Shipment update would invalidate an inspection') END;

        SELECT CASE WHEN EXISTS (
          SELECT 1 FROM inventory_lots_table l
          WHERE l.shipment_id = OLD.id
            AND (
              l.shipment_ref != NEW.shipment_ref
              OR l.material_id != NEW.material_id
              OR l.facility_id != NEW.facility_id
              OR l.unit != NEW.unit
            )
        ) THEN RAISE(ABORT, 'Shipment update would invalidate an inventory lot') END;

        SELECT CASE WHEN EXISTS (
          SELECT 1 FROM quarantine_records_table q
          WHERE q.shipment_id = OLD.id
            AND (
              q.shipment_ref != NEW.shipment_ref
              OR q.material_id != NEW.material_id
              OR q.supplier_id != NEW.supplier_id
              OR q.facility_id != NEW.facility_id
              OR q.unit != NEW.unit
            )
        ) THEN RAISE(ABORT, 'Shipment update would invalidate a quarantine record') END;

        SELECT CASE WHEN EXISTS (
          SELECT 1 FROM stock_movements_table m
          WHERE m.shipment_id = OLD.id
            AND (
              m.shipment_ref != NEW.shipment_ref
              OR m.material_id != NEW.material_id
              OR m.facility_id != NEW.facility_id
              OR m.unit != NEW.unit
            )
        ) THEN RAISE(ABORT, 'Shipment update would invalidate a stock movement') END;
      END;
    ''');

    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS inspection_relationship_insert
      BEFORE INSERT ON inspection_records_table
      BEGIN
        SELECT CASE WHEN NOT EXISTS (
          SELECT 1 FROM shipments_table s
          WHERE s.id = NEW.shipment_id
            AND s.shipment_ref = NEW.shipment_ref
            AND s.material_id = NEW.material_id
            AND s.supplier_id = NEW.supplier_id
            AND s.facility_id = NEW.facility_id
            AND s.expected_quantity = NEW.expected_quantity
        ) THEN RAISE(ABORT, 'Inspection insert has an invalid shipment relationship') END;
      END;
    ''');

    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS inspection_relationship_update
      BEFORE UPDATE ON inspection_records_table
      BEGIN
        SELECT CASE WHEN NOT EXISTS (
          SELECT 1 FROM shipments_table s
          WHERE s.id = NEW.shipment_id
            AND s.shipment_ref = NEW.shipment_ref
            AND s.material_id = NEW.material_id
            AND s.supplier_id = NEW.supplier_id
            AND s.facility_id = NEW.facility_id
            AND s.expected_quantity = NEW.expected_quantity
        ) THEN RAISE(ABORT, 'Inspection update would invalidate its shipment relationship') END;

        SELECT CASE WHEN EXISTS (
          SELECT 1 FROM inventory_lots_table l
          WHERE l.inspection_id = OLD.id
            AND (
              l.shipment_id != NEW.shipment_id
              OR l.shipment_ref != NEW.shipment_ref
              OR l.material_id != NEW.material_id
              OR l.facility_id != NEW.facility_id
            )
        ) THEN RAISE(ABORT, 'Inspection update would invalidate an inventory lot') END;

        SELECT CASE WHEN EXISTS (
          SELECT 1 FROM quarantine_records_table q
          WHERE q.inspection_id = OLD.id
            AND (
              q.shipment_id != NEW.shipment_id
              OR q.shipment_ref != NEW.shipment_ref
              OR q.material_id != NEW.material_id
              OR q.supplier_id != NEW.supplier_id
              OR q.facility_id != NEW.facility_id
            )
        ) THEN RAISE(ABORT, 'Inspection update would invalidate a quarantine record') END;
      END;
    ''');

    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS warehouse_location_relationship_update
      BEFORE UPDATE ON warehouse_locations_table
      WHEN (
        NEW.id != OLD.id
        OR NEW.facility_id != OLD.facility_id
        OR NEW.code != OLD.code
      )
      AND EXISTS (
        SELECT 1 FROM inventory_lots_table l
        WHERE l.location_id = OLD.id
      )
      BEGIN
        SELECT RAISE(ABORT, 'Warehouse location identity cannot change while inventory lots reference it');
      END;
    ''');
  }
}
