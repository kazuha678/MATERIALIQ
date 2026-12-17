// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stage1_daos.dart';

// ignore_for_file: type=lint
mixin _$MasterDataDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTableTable get usersTable => attachedDatabase.usersTable;
  $SuppliersTableTable get suppliersTable => attachedDatabase.suppliersTable;
  $WarehouseLocationsTableTable get warehouseLocationsTable =>
      attachedDatabase.warehouseLocationsTable;
  $MaterialsTableTable get materialsTable => attachedDatabase.materialsTable;
  $AuditEventsTableTable get auditEventsTable =>
      attachedDatabase.auditEventsTable;
  MasterDataDaoManager get managers => MasterDataDaoManager(this);
}

class MasterDataDaoManager {
  final _$MasterDataDaoMixin _db;
  MasterDataDaoManager(this._db);
  $$UsersTableTableTableManager get usersTable =>
      $$UsersTableTableTableManager(_db.attachedDatabase, _db.usersTable);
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
  $$AuditEventsTableTableTableManager get auditEventsTable =>
      $$AuditEventsTableTableTableManager(
        _db.attachedDatabase,
        _db.auditEventsTable,
      );
}

mixin _$SyncOutboxDaoMixin on DatabaseAccessor<AppDatabase> {
  $SyncOutboxTableTable get syncOutboxTable => attachedDatabase.syncOutboxTable;
  $OutboxDeliveriesTableTable get outboxDeliveriesTable =>
      attachedDatabase.outboxDeliveriesTable;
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
  SyncOutboxDaoManager get managers => SyncOutboxDaoManager(this);
}

class SyncOutboxDaoManager {
  final _$SyncOutboxDaoMixin _db;
  SyncOutboxDaoManager(this._db);
  $$SyncOutboxTableTableTableManager get syncOutboxTable =>
      $$SyncOutboxTableTableTableManager(
        _db.attachedDatabase,
        _db.syncOutboxTable,
      );
  $$OutboxDeliveriesTableTableTableManager get outboxDeliveriesTable =>
      $$OutboxDeliveriesTableTableTableManager(
        _db.attachedDatabase,
        _db.outboxDeliveriesTable,
      );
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
}
