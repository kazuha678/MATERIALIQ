import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/stage1_tables.dart';

part 'stage1_daos.g.dart';

@DriftAccessor(
  tables: [
    UsersTable,
    SuppliersTable,
    MaterialsTable,
    WarehouseLocationsTable,
    AuditEventsTable,
  ],
)
class MasterDataDao extends DatabaseAccessor<AppDatabase>
    with _$MasterDataDaoMixin {
  MasterDataDao(super.db);

  Future<int> countSuppliers() async {
    final rows = await select(suppliersTable).get();
    return rows.length;
  }

  Future<void> seedStage1MasterData({
    required List<UsersTableCompanion> users,
    required List<SuppliersTableCompanion> suppliers,
    required List<MaterialsTableCompanion> materials,
    required List<WarehouseLocationsTableCompanion> locations,
    required List<AuditEventsTableCompanion> auditEvents,
  }) async {
    await batch((b) {
      b.insertAllOnConflictUpdate(usersTable, users);
      b.insertAllOnConflictUpdate(suppliersTable, suppliers);
      b.insertAllOnConflictUpdate(warehouseLocationsTable, locations);
      b.insertAllOnConflictUpdate(materialsTable, materials);
      b.insertAllOnConflictUpdate(auditEventsTable, auditEvents);
    });
  }

  Stream<List<SupplierRow>> watchSuppliers({String? scopedSupplierId}) {
    final query = select(suppliersTable)
      ..orderBy([(t) => OrderingTerm.asc(t.companyName)]);
    if (scopedSupplierId != null) {
      query.where((t) => t.id.equals(scopedSupplierId));
    }
    return query.watch();
  }

  Stream<List<MaterialRow>> watchMaterials({String? scopedSupplierId}) {
    final query = select(materialsTable)
      ..orderBy([(t) => OrderingTerm.asc(t.materialCode)]);
    if (scopedSupplierId != null) {
      query.where((t) => t.supplierId.equals(scopedSupplierId));
    }
    return query.watch();
  }

  Stream<List<WarehouseLocationRow>> watchStorageLocations() {
    final query = select(warehouseLocationsTable)
      ..where((t) => t.isActive.equals(true))
      ..orderBy([(t) => OrderingTerm.asc(t.code)]);
    return query.watch();
  }

  Stream<List<AuditEventRow>> watchAuditEvents() {
    final query = select(auditEventsTable)
      ..orderBy([(t) => OrderingTerm.desc(t.occurredAt)]);
    return query.watch();
  }

  Future<void> insertAuditEvent(AuditEventsTableCompanion event) {
    return into(auditEventsTable).insert(
      event,
      mode: InsertMode.insertOrIgnore,
    );
  }
}

@DriftAccessor(tables: [SyncOutboxTable])
class SyncOutboxDao extends DatabaseAccessor<AppDatabase>
    with _$SyncOutboxDaoMixin {
  SyncOutboxDao(super.db);

  /// Enqueues an operation idempotently; duplicate eventId returns false safely.
  Future<bool> enqueueOperation(SyncOutboxTableCompanion entry) async {
    return transaction(() async {
      final eventId = entry.eventId.value;
      final existing = await (select(syncOutboxTable)
            ..where((t) => t.eventId.equals(eventId)))
          .getSingleOrNull();
      if (existing != null) {
        return false;
      }
      await into(syncOutboxTable).insert(
        entry,
        mode: InsertMode.insertOrIgnore,
      );
      return true;
    });
  }

  Stream<List<SyncOutboxRow>> watchPendingOperations() {
    final query = select(syncOutboxTable)
      ..where((t) => t.status.isIn(['queued', 'failed']))
      ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]);
    return query.watch();
  }

  Future<List<SyncOutboxRow>> getQueuedOperations() {
    final query = select(syncOutboxTable)
      ..where((t) => t.status.isIn(['queued', 'failed']))
      ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]);
    return query.get();
  }

  Future<void> markSynced(String eventId) {
    return (delete(syncOutboxTable)..where((t) => t.eventId.equals(eventId)))
        .go();
  }

  Future<void> markConflict(String eventId, String reason) {
    return (update(syncOutboxTable)..where((t) => t.eventId.equals(eventId)))
        .write(
      SyncOutboxTableCompanion(
        status: const Value('conflict'),
        lastError: Value(reason),
      ),
    );
  }

  Future<void> recordRetryFailure(
    String eventId, {
    required int nextRetryCount,
    required DateTime nextAttemptAt,
    required String errorMessage,
  }) {
    final nextStatus = nextRetryCount >= 8 ? 'dead_letter' : 'failed';
    return (update(syncOutboxTable)..where((t) => t.eventId.equals(eventId)))
        .write(
      SyncOutboxTableCompanion(
        status: Value(nextStatus),
        retryCount: Value(nextRetryCount),
        nextAttemptAt: Value(nextAttemptAt),
        lastError: Value(errorMessage),
      ),
    );
  }
}
