import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/stage1_tables.dart';
import '../tables/stage3_shipment_arrival_tables.dart';
import '../tables/stage4_scan_tables.dart';

part 'stage4_scan_daos.g.dart';

@DriftAccessor(
  tables: [
    ScanHistoryTable,
    ShipmentsTable,
    MaterialsTable,
    SuppliersTable,
    WarehouseLocationsTable,
  ],
)
class ScanHistoryDao extends DatabaseAccessor<AppDatabase>
    with _$ScanHistoryDaoMixin {
  ScanHistoryDao(super.db);

  Future<void> insertScanHistory(ScanHistoryTableCompanion entry) {
    return into(scanHistoryTable).insert(entry);
  }

  Stream<List<ScanHistoryRow>> watchRecentScans({
    int limit = 25,
    String? scopedSupplierId,
  }) {
    final query = select(scanHistoryTable)
      ..orderBy([(t) => OrderingTerm.desc(t.scannedAt)])
      ..limit(limit);
    if (scopedSupplierId != null) {
      query.where((t) => t.supplierId.equals(scopedSupplierId));
    }
    return query.watch();
  }

  Future<List<ShipmentRow>> findShipmentsByIdentifier(String normalized) {
    final upper = normalized.toUpperCase();
    return (select(shipmentsTable)
          ..where(
            (t) =>
                t.qrIdentifier.upper().equals(upper) |
                t.shipmentRef.upper().equals(upper),
          ))
        .get();
  }

  Future<List<MaterialRow>> findMaterialsByIdentifier(String normalized) {
    final upper = normalized.toUpperCase();
    return (select(materialsTable)
          ..where(
            (t) =>
                t.qrIdentifier.upper().equals(upper) |
                t.materialCode.upper().equals(upper),
          ))
        .get();
  }

  Future<SupplierRow?> getSupplierById(String supplierId) {
    return (select(suppliersTable)..where((t) => t.id.equals(supplierId)))
        .getSingleOrNull();
  }

  Future<WarehouseLocationRow?> getLocationById(String locationId) {
    return (select(warehouseLocationsTable)
          ..where((t) => t.id.equals(locationId)))
        .getSingleOrNull();
  }
}
