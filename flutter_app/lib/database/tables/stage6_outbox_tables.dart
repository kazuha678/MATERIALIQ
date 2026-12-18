import 'package:drift/drift.dart';

import 'stage1_tables.dart';

@DataClassName('OutboxDeliveryRow')
class OutboxDeliveriesTable extends Table {
  TextColumn get eventId =>
      text().references(
        SyncOutboxTable,
        #eventId,
        onDelete: KeyAction.cascade,
      )();

  TextColumn get destination => text()();

  TextColumn get status => text().withDefault(const Constant('queued'))();

  IntColumn get attemptCount => integer().withDefault(const Constant(0))();

  DateTimeColumn get nextAttemptAt => dateTime().nullable()();

  DateTimeColumn get lockedUntil => dateTime().nullable()();

  TextColumn get leaseToken => text().nullable()();

  TextColumn get lastError => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {eventId, destination};
}
