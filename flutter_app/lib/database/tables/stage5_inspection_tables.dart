import 'package:drift/drift.dart';

import 'stage1_tables.dart';
import 'stage2_po_packing_tables.dart';
import 'stage3_shipment_arrival_tables.dart';

/// Stage 5A Drift Tables:
/// InspectionRecordsTable, InspectionEvidenceTable, QuarantineRecordsTable.

@TableIndex(name: 'idx_inspections_shipment', columns: {#shipmentId})
@TableIndex(name: 'idx_inspections_supplier', columns: {#supplierId})
@TableIndex(name: 'idx_inspections_decision', columns: {#decision})
@DataClassName('InspectionRecordRow')
class InspectionRecordsTable extends Table {
  TextColumn get id => text()();
  TextColumn get inspectionRef => text().unique()();
  TextColumn get shipmentId => text().references(ShipmentsTable, #id)();
  TextColumn get shipmentRef => text()();
  TextColumn get materialId => text().references(MaterialsTable, #id)();
  TextColumn get supplierId => text().references(SuppliersTable, #id)();
  TextColumn get facilityId => text()();
  TextColumn get packingInstructionId =>
      text().references(PackingInstructionsTable, #id)();
  TextColumn get packingSnapshotJson => text()();
  IntColumn get expectedQuantity => integer()();
  IntColumn get receivedQuantity => integer()();
  IntColumn get acceptedQuantity => integer()();
  IntColumn get rejectedQuantity => integer()();
  TextColumn get packagingCondition =>
      text().withDefault(const Constant('unchecked'))();
  BoolColumn get physicalDamageObserved =>
      boolean().withDefault(const Constant(false))();
      TextColumn get physicalDamageReason =>
    text().withDefault(const Constant(''))();
  BoolColumn get specificationCompliant =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get packingStandardCompliant =>
      boolean().withDefault(const Constant(true))();
  TextColumn get packingAbnormalities =>
      text().withDefault(const Constant(''))();
  TextColumn get decision => text().withDefault(const Constant('pending'))();
  TextColumn get rejectionReason => text().withDefault(const Constant(''))();
  TextColumn get inspectorName => text()();
  TextColumn get checklistJson => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get inspectedAt => dateTime().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => const [
        'CHECK (expected_quantity >= 0)',
        'CHECK (received_quantity >= 0)',
        'CHECK (accepted_quantity >= 0)',
        'CHECK (rejected_quantity >= 0)',
        'CHECK (accepted_quantity + rejected_quantity = received_quantity)',
      ];
}

@TableIndex(
  name: 'idx_inspection_evidence_inspection',
  columns: {#inspectionId},
)
@DataClassName('InspectionEvidenceRow')
class InspectionEvidenceTable extends Table {
  TextColumn get id => text()();
  TextColumn get inspectionId => text()
      .references(InspectionRecordsTable, #id, onDelete: KeyAction.cascade)();
  TextColumn get localFilePath => text()();
  TextColumn get mimeType => text()();
  TextColumn get caption => text().withDefault(const Constant(''))();
  TextColumn get capturedBy => text()();
  DateTimeColumn get capturedAt => dateTime()();
  TextColumn get syncStatus =>
      text().withDefault(const Constant('pending_create'))();

  @override
  Set<Column> get primaryKey => {id};
}

@TableIndex(name: 'idx_quarantine_shipment', columns: {#shipmentId})
@TableIndex(name: 'idx_quarantine_supplier', columns: {#supplierId})
@TableIndex(name: 'idx_quarantine_status', columns: {#dispositionStatus})
@DataClassName('QuarantineRecordRow')
class QuarantineRecordsTable extends Table {
  TextColumn get id => text()();
  TextColumn get materialId => text().references(MaterialsTable, #id)();
  TextColumn get shipmentId => text().references(ShipmentsTable, #id)();
  TextColumn get shipmentRef => text()();
  TextColumn get inspectionId =>
      text().references(InspectionRecordsTable, #id)();
  TextColumn get supplierId => text().references(SuppliersTable, #id)();
  TextColumn get facilityId => text()();
  TextColumn get quarantineZoneCode => text()();
  IntColumn get quantity => integer()();
  TextColumn get unit => text()();
  TextColumn get reason => text()();
  TextColumn get dispositionStatus =>
      text().withDefault(const Constant('Recommended'))();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get syncStatus =>
      text().withDefault(const Constant('pending_create'))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => const [
        'CHECK (quantity > 0)',
        "CHECK (disposition_status IN ('Recommended', 'Isolated', 'ReturnedToSupplier', 'Scrapped'))",
      ];
}
