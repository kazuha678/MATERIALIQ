// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stage3_shipment_arrival_daos.dart';

// ignore_for_file: type=lint
mixin _$ShipmentDaoMixin on DatabaseAccessor<AppDatabase> {
  $SuppliersTableTable get suppliersTable => attachedDatabase.suppliersTable;
  $WarehouseLocationsTableTable get warehouseLocationsTable =>
      attachedDatabase.warehouseLocationsTable;
  $MaterialsTableTable get materialsTable => attachedDatabase.materialsTable;
  $PackingInstructionsTableTable get packingInstructionsTable =>
      attachedDatabase.packingInstructionsTable;
  $PurchaseOrdersTableTable get purchaseOrdersTable =>
      attachedDatabase.purchaseOrdersTable;
  $ShipmentsTableTable get shipmentsTable => attachedDatabase.shipmentsTable;
  $ShipmentCheckpointsTableTable get shipmentCheckpointsTable =>
      attachedDatabase.shipmentCheckpointsTable;
  $VehicleArrivalsTableTable get vehicleArrivalsTable =>
      attachedDatabase.vehicleArrivalsTable;
  ShipmentDaoManager get managers => ShipmentDaoManager(this);
}

class ShipmentDaoManager {
  final _$ShipmentDaoMixin _db;
  ShipmentDaoManager(this._db);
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
  $$ShipmentCheckpointsTableTableTableManager get shipmentCheckpointsTable =>
      $$ShipmentCheckpointsTableTableTableManager(
        _db.attachedDatabase,
        _db.shipmentCheckpointsTable,
      );
  $$VehicleArrivalsTableTableTableManager get vehicleArrivalsTable =>
      $$VehicleArrivalsTableTableTableManager(
        _db.attachedDatabase,
        _db.vehicleArrivalsTable,
      );
}
