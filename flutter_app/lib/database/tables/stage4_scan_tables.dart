import 'package:drift/drift.dart';

/// Stage 4 (Part A — Barcode Scanning): ScanHistoryTable.
@TableIndex(name: 'idx_scan_history_scanned_at', columns: {#scannedAt})
@TableIndex(name: 'idx_scan_history_actor', columns: {#actorUid})
@TableIndex(name: 'idx_scan_history_raw', columns: {#rawValue})
@DataClassName('ScanHistoryRow')
class ScanHistoryTable extends Table {
  TextColumn get id => text()();
  TextColumn get eventId => text().unique()();
  TextColumn get rawValue => text()();
  TextColumn get format => text()();
  TextColumn get source => text()();
  TextColumn get outcome => text()();
  TextColumn get matchedEntityType => text().nullable()();
  TextColumn get matchedEntityId => text().nullable()();
  TextColumn get matchedEntityRef => text().nullable()();
  TextColumn get actorUid => text()();
  TextColumn get actorName => text()();
  TextColumn get facilityId => text()();
  TextColumn get supplierId => text().nullable()();
  DateTimeColumn get scannedAt => dateTime()();
  TextColumn get notes => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}
