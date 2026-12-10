import 'package:drift/drift.dart';

import 'stage1_tables.dart';

/// Stage 2 of 4 Drift Tables:
/// PackingInstructions, PurchaseOrders, PackingAcknowledgements.

@TableIndex(
  name: 'idx_packing_instructions_material',
  columns: {#materialId},
)
@DataClassName('PackingInstructionRow')
class PackingInstructionsTable extends Table {
  TextColumn get id => text()();
  TextColumn get code => text().unique()();
  TextColumn get materialId => text().references(MaterialsTable, #id)();
  TextColumn get title => text()();
  TextColumn get revision => text()();
  DateTimeColumn get effectiveDate => dateTime()();
  TextColumn get stepsJson => text()();
  TextColumn get requiredMaterialsJson => text()();
  TextColumn get handlingPrecautionsJson => text()();
  TextColumn get stackingRestrictions => text()();
  TextColumn get transportRequirements => text()();
  TextColumn get documentRef => text()();
  TextColumn get photoCaption => text()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  IntColumn get version => integer().withDefault(const Constant(1))();
  DateTimeColumn get updatedAt => dateTime()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => const [
        "CHECK (length(trim(code)) > 0)",
        "CHECK (length(trim(revision)) > 0)",
      ];
}

@TableIndex(name: 'idx_purchase_orders_supplier', columns: {#supplierId})
@TableIndex(name: 'idx_purchase_orders_material', columns: {#materialId})
@TableIndex(
  name: 'idx_purchase_orders_packing_instruction',
  columns: {#packingInstructionId},
)
@TableIndex(name: 'idx_purchase_orders_status', columns: {#status})
@TableIndex(name: 'idx_purchase_orders_facility', columns: {#facilityId})
@DataClassName('PurchaseOrderRow')
class PurchaseOrdersTable extends Table {
  TextColumn get id => text()();
  TextColumn get poNumber => text().unique()();
  TextColumn get supplierId => text().references(SuppliersTable, #id)();
  TextColumn get facilityId => text()();
  TextColumn get facilityName => text()();
  TextColumn get materialId => text().references(MaterialsTable, #id)();
  IntColumn get orderedQuantity => integer()();
  TextColumn get unit => text()();
  DateTimeColumn get requiredByDate => dateTime()();
  DateTimeColumn get issuedDate => dateTime()();
  TextColumn get packingInstructionId =>
      text().references(PackingInstructionsTable, #id)();
  TextColumn get status => text().withDefault(const Constant('open'))();
  BoolColumn get isUrgent => boolean().withDefault(const Constant(false))();
  IntColumn get version => integer().withDefault(const Constant(1))();
  DateTimeColumn get updatedAt => dateTime()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => const [
        'CHECK (ordered_quantity > 0)',
        'CHECK (required_by_date >= issued_date)',
        "CHECK (status IN ('open', 'packingAcknowledged', 'dispatched', 'fulfilled'))",
      ];
}

@TableIndex(name: 'idx_packing_acks_supplier', columns: {#supplierId})
@TableIndex(name: 'idx_packing_acks_po', columns: {#poId})
@TableIndex(name: 'idx_packing_acks_instruction', columns: {#instructionId})
@DataClassName('PackingAcknowledgementRow')
class PackingAcknowledgementsTable extends Table {
  TextColumn get id => text()();
  TextColumn get eventId => text().unique()();
  TextColumn get instructionId =>
      text().references(PackingInstructionsTable, #id)();
  TextColumn get poId => text().references(PurchaseOrdersTable, #id)();
  TextColumn get supplierId => text().references(SuppliersTable, #id)();
  TextColumn get acknowledgedBy => text()();
  DateTimeColumn get acknowledgedAt => dateTime()();
  TextColumn get revisionAcknowledged => text()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  TextColumn get syncStatus =>
      text().withDefault(const Constant('pending_create'))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
        {poId, instructionId, revisionAcknowledged},
      ];
}
