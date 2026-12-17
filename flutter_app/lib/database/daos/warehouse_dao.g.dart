// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'warehouse_dao.dart';

// ignore_for_file: type=lint
mixin _$WarehouseDaoMixin on DatabaseAccessor<AppDatabase> {
  $SuppliersTableTable get suppliersTable => attachedDatabase.suppliersTable;
  $WarehouseLocationsTableTable get warehouseLocationsTable =>
      attachedDatabase.warehouseLocationsTable;
  $MaterialsTableTable get materialsTable => attachedDatabase.materialsTable;
  $PackingInstructionsTableTable get packingInstructionsTable =>
      attachedDatabase.packingInstructionsTable;
  $PurchaseOrdersTableTable get purchaseOrdersTable =>
      attachedDatabase.purchaseOrdersTable;
  $ShipmentsTableTable get shipmentsTable => attachedDatabase.shipmentsTable;
  $InspectionRecordsTableTable get inspectionRecordsTable =>
      attachedDatabase.inspectionRecordsTable;
  $InventoryLotsTableTable get inventoryLotsTable =>
      attachedDatabase.inventoryLotsTable;
  $QuarantineRecordsTableTable get quarantineRecordsTable =>
      attachedDatabase.quarantineRecordsTable;
  $StockMovementsTableTable get stockMovementsTable =>
      attachedDatabase.stockMovementsTable;
  WarehouseDaoManager get managers => WarehouseDaoManager(this);
}

class WarehouseDaoManager {
  final _$WarehouseDaoMixin _db;
  WarehouseDaoManager(this._db);
  $$SuppliersTableTableTableManager get suppliersTable =>
      $$SuppliersTableTableTableManager(
        _db.attachedDatabase,
        _db.suppliersTable,
      );
  $$WarehouseLocationsTableTableTableManager get warehouseLocationsTable =>
      $$WarehouseLocationsTableTableTableManager(
        _db.attachedDatabase,
        _db.warehouseLocationsTable,
      );
  $$MaterialsTableTableTableManager get materialsTable =>
      $$MaterialsTableTableTableManager(
        _db.attachedDatabase,
        _db.materialsTable,
      );
  $$PackingInstructionsTableTableTableManager get packingInstructionsTable =>
      $$PackingInstructionsTableTableTableManager(
        _db.attachedDatabase,
        _db.packingInstructionsTable,
      );
  $$PurchaseOrdersTableTableTableManager get purchaseOrdersTable =>
      $$PurchaseOrdersTableTableTableManager(
        _db.attachedDatabase,
        _db.purchaseOrdersTable,
      );
  $$ShipmentsTableTableTableManager get shipmentsTable =>
      $$ShipmentsTableTableTableManager(
        _db.attachedDatabase,
        _db.shipmentsTable,
      );
  $$InspectionRecordsTableTableTableManager get inspectionRecordsTable =>
      $$InspectionRecordsTableTableTableManager(
        _db.attachedDatabase,
        _db.inspectionRecordsTable,
      );
  $$InventoryLotsTableTableTableManager get inventoryLotsTable =>
      $$InventoryLotsTableTableTableManager(
        _db.attachedDatabase,
        _db.inventoryLotsTable,
      );
  $$QuarantineRecordsTableTableTableManager get quarantineRecordsTable =>
      $$QuarantineRecordsTableTableTableManager(
        _db.attachedDatabase,
        _db.quarantineRecordsTable,
      );
  $$StockMovementsTableTableTableManager get stockMovementsTable =>
      $$StockMovementsTableTableTableManager(
        _db.attachedDatabase,
        _db.stockMovementsTable,
      );
}
