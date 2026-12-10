import 'package:drift/drift.dart';

/// Stage 1 of 4 Drift Tables:
/// Users, Suppliers, Materials, WarehouseLocations, SyncOutbox, AuditEvents.
/// Stages 2–4 will introduce PurchaseOrders, PackingInstructions, Shipments,
/// InspectionRecords, QuarantineRecords, InventoryLots, and StockMovements.

@DataClassName('UserRow')
class UsersTable extends Table {
  TextColumn get id => text()();
  TextColumn get employeeCode => text().unique()();
  TextColumn get name => text()();
  TextColumn get role => text()();
  TextColumn get title => text()();
  TextColumn get facilityId => text()();
  TextColumn get facilityName => text()();
  TextColumn get supplierId => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('SupplierRow')
class SuppliersTable extends Table {
  TextColumn get id => text()();
  TextColumn get code => text().unique()();
  TextColumn get companyName => text()();
  TextColumn get contactName => text()();
  TextColumn get contactEmail => text()();
  TextColumn get contactPhone => text()();
  TextColumn get city => text()();
  TextColumn get state => text()();
  TextColumn get categoriesJson => text()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  RealColumn get onTimeRatePercent => real()();
  RealColumn get qualityAcceptancePercent => real()();
  IntColumn get totalDeliveries => integer()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  DateTimeColumn get updatedAt => dateTime()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MaterialRow')
class MaterialsTable extends Table {
  TextColumn get id => text()();
  TextColumn get materialCode => text().unique()();
  TextColumn get name => text()();
  TextColumn get category => text()();
  TextColumn get description => text()();
  TextColumn get specifications => text()();
  TextColumn get unitOfMeasurement => text()();
  TextColumn get supplierId => text().references(SuppliersTable, #id)();
  IntColumn get expectedQuantity => integer()();
  TextColumn get qrIdentifier => text().unique()();
  TextColumn get packingInstructionId => text()();
  TextColumn get defaultLocationId =>
      text().references(WarehouseLocationsTable, #id)();
  TextColumn get facilityId => text()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  DateTimeColumn get updatedAt => dateTime()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('WarehouseLocationRow')
class WarehouseLocationsTable extends Table {
  TextColumn get id => text()();
  TextColumn get facilityId => text()();
  TextColumn get code => text().unique()();
  TextColumn get zoneType => text()(); // staging | storage | quarantine
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  IntColumn get capacityUnits => integer().nullable()();
  DateTimeColumn get updatedAt => dateTime()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('SyncOutboxRow')
class SyncOutboxTable extends Table {
  TextColumn get eventId => text()(); // Client UUID for idempotency
  TextColumn get aggregateType => text()();
  TextColumn get aggregateId => text()();
  TextColumn get operationType => text()();
  TextColumn get payloadJson => text()();
  IntColumn get baseVersion => integer().withDefault(const Constant(1))();
  TextColumn get status => text().withDefault(const Constant('queued'))();
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get nextAttemptAt => dateTime().nullable()();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {eventId};
}

@DataClassName('AuditEventRow')
class AuditEventsTable extends Table {
  TextColumn get id => text()();
  TextColumn get eventId => text().unique()();
  DateTimeColumn get occurredAt => dateTime()();
  TextColumn get actorUid => text()();
  TextColumn get actorName => text()();
  TextColumn get actorRole => text()();
  TextColumn get facilityId => text()();
  TextColumn get supplierId => text().nullable()();
  TextColumn get action => text()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get entityRef => text()();
  TextColumn get details => text()();
  TextColumn get syncStatus => text().withDefault(const Constant('pending_create'))();

  @override
  Set<Column> get primaryKey => {id};
}
