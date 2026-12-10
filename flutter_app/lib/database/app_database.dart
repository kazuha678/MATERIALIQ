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
import 'tables/stage1_tables.dart';
import 'tables/stage2_po_packing_tables.dart';
import 'tables/stage3_shipment_arrival_tables.dart';
import 'tables/stage4_scan_tables.dart';
import 'tables/stage5_inspection_tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    UsersTable,
    SuppliersTable,
    MaterialsTable,
    WarehouseLocationsTable,
    SyncOutboxTable,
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
  ],
  daos: [
    MasterDataDao,
    SyncOutboxDao,
    PackingStandardsDao,
    PurchaseOrderDao,
    ShipmentDao,
    ScanHistoryDao,
    InspectionDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  factory AppDatabase.forTesting(QueryExecutor executor) => AppDatabase(executor);

  static Future<AppDatabase> openLocal() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'materialiq_v1.sqlite'));
    return AppDatabase(NativeDatabase.createInBackground(file));
  }

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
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
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}
