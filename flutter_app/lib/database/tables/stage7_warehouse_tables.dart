import 'package:drift/drift.dart';

import 'stage1_tables.dart';
import 'stage3_shipment_arrival_tables.dart';
import 'stage5_inspection_tables.dart';

/// Stage 7: Persistent warehouse inventory and append-only stock movements.

@TableIndex(name: 'idx_inventory_lots_shipment', columns: {#shipmentId})
@TableIndex(name: 'idx_inventory_lots_material', columns: {#materialId})
@TableIndex(name: 'idx_inventory_lots_location', columns: {#locationId})
@TableIndex(name: 'idx_inventory_lots_status', columns: {#status})
@DataClassName('InventoryLotRow')
class InventoryLotsTable extends Table {
  TextColumn get id => text()();

  TextColumn get inspectionId =>
      text().unique().references(InspectionRecordsTable, #id)();

  TextColumn get materialId => text().references(MaterialsTable, #id)();
  TextColumn get shipmentId => text().references(ShipmentsTable, #id)();
  TextColumn get shipmentRef => text()();
  TextColumn get facilityId => text()();

  TextColumn get locationId =>
      text().references(WarehouseLocationsTable, #id)();

  TextColumn get locationCode => text()();
  IntColumn get quantity => integer()();
  TextColumn get unit => text()();
  TextColumn get status =>
      text().withDefault(const Constant('pendingPutaway'))();

  DateTimeColumn get updatedAt => dateTime()();
  TextColumn get discrepancyNote => text().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get syncStatus =>
      text().withDefault(const Constant('pending_create'))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => const [
    'CHECK (quantity > 0)',
    "CHECK (status IN ('pendingPutaway', 'available'))",
    'CHECK (version > 0)',
  ];
}

@TableIndex(name: 'idx_stock_movements_lot', columns: {#lotId})
@TableIndex(name: 'idx_stock_movements_shipment', columns: {#shipmentId})
@TableIndex(name: 'idx_stock_movements_occurred', columns: {#occurredAt})
@TableIndex(name: 'idx_stock_movements_type', columns: {#movementType})
@DataClassName('StockMovementRow')
class StockMovementsTable extends Table {
  TextColumn get eventId => text()();

  TextColumn get materialId => text().references(MaterialsTable, #id)();
  TextColumn get shipmentId => text().references(ShipmentsTable, #id)();
  TextColumn get shipmentRef => text()();
  TextColumn get facilityId => text()();

  TextColumn get fromLocationCode => text()();
  TextColumn get toLocationCode => text()();

  IntColumn get quantityDelta => integer()();
  TextColumn get unit => text()();
  TextColumn get movementType => text()();

  TextColumn get performedBy => text()();
  DateTimeColumn get occurredAt => dateTime()();
  TextColumn get note => text()();

  TextColumn get lotId =>
      text().nullable().references(InventoryLotsTable, #id)();

  TextColumn get quarantineId =>
      text().nullable().references(QuarantineRecordsTable, #id)();

  @override
  Set<Column> get primaryKey => {eventId};

  @override
  List<String> get customConstraints => const [
    'CHECK (quantity_delta > 0)',
    "CHECK (movement_type IN ('receiving', 'putaway', 'quarantine', 'issue', 'adjustment'))",
    'CHECK (length(event_id) > 0)',
  ];
}
