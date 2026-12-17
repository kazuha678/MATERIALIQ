import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/stage1_tables.dart';
import '../tables/stage5_inspection_tables.dart';
import '../tables/stage7_warehouse_tables.dart';

part 'warehouse_dao.g.dart';

@DriftAccessor(
  tables: [
    InventoryLotsTable,
    StockMovementsTable,
    QuarantineRecordsTable,
    WarehouseLocationsTable,
  ],
)
class WarehouseDao extends DatabaseAccessor<AppDatabase>
    with _$WarehouseDaoMixin {
  WarehouseDao(super.db);

  Stream<List<InventoryLotRow>> watchInventoryLots({
    required String facilityId,
  }) {
    final query =
        select(inventoryLotsTable)
          ..where((t) => t.facilityId.equals(facilityId))
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]);
    return query.watch();
  }

  Stream<List<QuarantineRecordRow>> watchQuarantineRecords({
    required String facilityId,
  }) {
    final query =
        select(quarantineRecordsTable)
          ..where((t) => t.facilityId.equals(facilityId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
    return query.watch();
  }

  Stream<List<StockMovementRow>> watchStockMovements({
    required String facilityId,
  }) {
    final query =
        select(stockMovementsTable)
          ..where((t) => t.facilityId.equals(facilityId))
          ..orderBy([(t) => OrderingTerm.desc(t.occurredAt)]);
    return query.watch();
  }

  Stream<List<WarehouseLocationRow>> watchWarehouseLocations({
    required String facilityId,
  }) {
    final query =
        select(warehouseLocationsTable)
          ..where(
            (t) => t.facilityId.equals(facilityId) & t.isActive.equals(true),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.code)]);
    return query.watch();
  }

  Future<int> getOccupiedQuantityAtLocation({
    required String locationId,
    required String facilityId,
  }) async {
    final query =
        selectOnly(inventoryLotsTable)
          ..addColumns([inventoryLotsTable.quantity.sum()])
          ..where(
            inventoryLotsTable.locationId.equals(locationId) &
                inventoryLotsTable.facilityId.equals(facilityId),
          );

    final result = await query.getSingle();
    return result.read(inventoryLotsTable.quantity.sum()) ?? 0;
  }

  Future<InventoryLotRow?> getInventoryLotById(
    String id, {
    required String facilityId,
  }) {
    return (select(inventoryLotsTable)..where(
      (t) => t.id.equals(id) & t.facilityId.equals(facilityId),
    )).getSingleOrNull();
  }

  Future<WarehouseLocationRow?> getWarehouseLocationById(
    String id, {
    required String facilityId,
  }) {
    return (select(warehouseLocationsTable)..where(
      (t) => t.id.equals(id) & t.facilityId.equals(facilityId),
    )).getSingleOrNull();
  }

  Future<StockMovementRow?> getStockMovementByEventId(String eventId) {
    return (select(stockMovementsTable)
      ..where((t) => t.eventId.equals(eventId))).getSingleOrNull();
  }

  Future<void> insertStockMovement(StockMovementsTableCompanion entry) {
    return into(stockMovementsTable).insert(entry);
  }

  Future<int> updateInventoryLotIfVersion({
    required String id,
    required String facilityId,
    required int expectedVersion,
    required InventoryLotsTableCompanion entry,
  }) {
    return (update(inventoryLotsTable)..where(
      (t) =>
          t.id.equals(id) &
          t.facilityId.equals(facilityId) &
          t.version.equals(expectedVersion),
    )).write(entry);
  }
}
