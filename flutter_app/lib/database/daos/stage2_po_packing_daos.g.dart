// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stage2_po_packing_daos.dart';

// ignore_for_file: type=lint
mixin _$PackingStandardsDaoMixin on DatabaseAccessor<AppDatabase> {
  $SuppliersTableTable get suppliersTable => attachedDatabase.suppliersTable;
  $WarehouseLocationsTableTable get warehouseLocationsTable =>
      attachedDatabase.warehouseLocationsTable;
  $MaterialsTableTable get materialsTable => attachedDatabase.materialsTable;
  $PackingInstructionsTableTable get packingInstructionsTable =>
      attachedDatabase.packingInstructionsTable;
  $PurchaseOrdersTableTable get purchaseOrdersTable =>
      attachedDatabase.purchaseOrdersTable;
  $PackingAcknowledgementsTableTable get packingAcknowledgementsTable =>
      attachedDatabase.packingAcknowledgementsTable;
  PackingStandardsDaoManager get managers => PackingStandardsDaoManager(this);
}

class PackingStandardsDaoManager {
  final _$PackingStandardsDaoMixin _db;
  PackingStandardsDaoManager(this._db);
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
  $$PackingAcknowledgementsTableTableTableManager
  get packingAcknowledgementsTable =>
      $$PackingAcknowledgementsTableTableTableManager(
        _db.attachedDatabase,
        _db.packingAcknowledgementsTable,
      );
}

mixin _$PurchaseOrderDaoMixin on DatabaseAccessor<AppDatabase> {
  $SuppliersTableTable get suppliersTable => attachedDatabase.suppliersTable;
  $WarehouseLocationsTableTable get warehouseLocationsTable =>
      attachedDatabase.warehouseLocationsTable;
  $MaterialsTableTable get materialsTable => attachedDatabase.materialsTable;
  $PackingInstructionsTableTable get packingInstructionsTable =>
      attachedDatabase.packingInstructionsTable;
  $PurchaseOrdersTableTable get purchaseOrdersTable =>
      attachedDatabase.purchaseOrdersTable;
  PurchaseOrderDaoManager get managers => PurchaseOrderDaoManager(this);
}

class PurchaseOrderDaoManager {
  final _$PurchaseOrderDaoMixin _db;
  PurchaseOrderDaoManager(this._db);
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
}
