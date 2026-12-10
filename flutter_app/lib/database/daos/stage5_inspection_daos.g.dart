// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stage5_inspection_daos.dart';

// ignore_for_file: type=lint
mixin _$InspectionDaoMixin on DatabaseAccessor<AppDatabase> {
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
  $InspectionEvidenceTableTable get inspectionEvidenceTable =>
      attachedDatabase.inspectionEvidenceTable;
  $QuarantineRecordsTableTable get quarantineRecordsTable =>
      attachedDatabase.quarantineRecordsTable;
  InspectionDaoManager get managers => InspectionDaoManager(this);
}

class InspectionDaoManager {
  final _$InspectionDaoMixin _db;
  InspectionDaoManager(this._db);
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
  $$InspectionEvidenceTableTableTableManager get inspectionEvidenceTable =>
      $$InspectionEvidenceTableTableTableManager(
        _db.attachedDatabase,
        _db.inspectionEvidenceTable,
      );
  $$QuarantineRecordsTableTableTableManager get quarantineRecordsTable =>
      $$QuarantineRecordsTableTableTableManager(
        _db.attachedDatabase,
        _db.quarantineRecordsTable,
      );
}
