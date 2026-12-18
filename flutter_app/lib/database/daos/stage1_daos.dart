import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../app_database.dart';
import '../tables/stage1_tables.dart';
import '../tables/stage6_outbox_tables.dart';
import '../tables/stage5_inspection_tables.dart';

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
    final query =
        select(warehouseLocationsTable)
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
    return into(
      auditEventsTable,
    ).insert(event, mode: InsertMode.insertOrIgnore);
  }
}

@DriftAccessor(
  tables: [SyncOutboxTable, OutboxDeliveriesTable, InspectionRecordsTable],
)
class SyncOutboxDao extends DatabaseAccessor<AppDatabase>
    with _$SyncOutboxDaoMixin {
  SyncOutboxDao(super.db);
  String _destinationForOperation(String operationType) {
    switch (operationType) {
      case 'inspection_alert_email':
        return 'email';
      case 'update_vehicle_tat':
        return 'tat';
      case 'generate_demo_inspection':
        return 'local_only';
      case 'record_barcode_scan':
      case 'open_inspection':
      case 'submit_inspection':
      case 'attach_evidence':
      case 'assign_quarantine_zone':
      case 'create_packing_instruction':
      case 'update_packing_instruction':
      case 'acknowledge_packing':
      case 'create_purchase_order':
      case 'update_po_status':
      case 'create_shipment':
      case 'advance_shipment_stage':
      case 'record_shipment_checkpoint':
      case 'report_shipment_delay':
      case 'record_dock_arrival':
      case 'assign_putaway':
        return 'remote';
      default:
        throw ArgumentError(
          'Unsupported outbox operation type: $operationType',
        );
    }
  }

  /// Enqueues an operation idempotently; duplicate eventId returns false safely.
  Future<bool> enqueueOperation(SyncOutboxTableCompanion entry) async {
    return transaction(() async {
      final eventId = entry.eventId.value;
      final operationType = entry.operationType.value;
      final destination = _destinationForOperation(operationType);
      final createdAt = entry.createdAt.value;

      final existing =
          await (select(syncOutboxTable)
            ..where((t) => t.eventId.equals(eventId))).getSingleOrNull();

      if (existing != null) {
        return false;
      }

      await into(syncOutboxTable).insert(entry);
      await into(outboxDeliveriesTable).insert(
        OutboxDeliveriesTableCompanion.insert(
          eventId: eventId,
          destination: destination,
          status: Value(destination == 'local_only' ? 'skipped' : 'queued'),
          createdAt: createdAt,
          updatedAt: createdAt,
        ),
      );
      if (destination == 'local_only') {
        await (update(syncOutboxTable)..where(
          (t) => t.eventId.equals(eventId),
        )).write(const SyncOutboxTableCompanion(status: Value('local_only')));
      }
      return true;
    });
  }

  Stream<List<SyncOutboxRow>> watchPendingOperations() {
    final query =
        select(syncOutboxTable)
          ..where((t) => t.status.isIn(['queued', 'failed']))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]);
    return query.watch();
  }

  Stream<List<TypedResult>> watchEmailDeliveries({
    required String scopedFacilityId,
  }) {
    final query =
        select(outboxDeliveriesTable).join([
            innerJoin(
              syncOutboxTable,
              syncOutboxTable.eventId.equalsExp(outboxDeliveriesTable.eventId),
            ),
            innerJoin(
              inspectionRecordsTable,
              inspectionRecordsTable.id.equalsExp(syncOutboxTable.aggregateId),
            ),
          ])
          ..where(
            outboxDeliveriesTable.destination.equals('email') &
                inspectionRecordsTable.facilityId.equals(scopedFacilityId),
          )
          ..orderBy([OrderingTerm.desc(outboxDeliveriesTable.createdAt)]);

    return query.watch();
  }

  Future<List<SyncOutboxRow>> getQueuedOperations() {
    final query =
        select(syncOutboxTable)
          ..where((t) => t.status.isIn(['queued', 'failed']))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]);
    return query.get();
  }

  Future<SyncOutboxRow?> getOperationByEventId(String eventId) {
    return (select(syncOutboxTable)
      ..where((t) => t.eventId.equals(eventId))).getSingleOrNull();
  }

  Future<String?> claimDelivery({
    required String eventId,
    required String destination,
    required DateTime now,
    required Duration leaseDuration,
  }) async {
    final leaseToken = const Uuid().v4();

    final updated = await (update(outboxDeliveriesTable)..where(
      (t) =>
          t.eventId.equals(eventId) &
          t.destination.equals(destination) &
          ((t.status.isIn(['queued', 'failed']) &
                  (t.nextAttemptAt.isNull() |
                      t.nextAttemptAt.isSmallerOrEqualValue(now)) &
                  (t.lockedUntil.isNull() |
                      t.lockedUntil.isSmallerOrEqualValue(now))) |
              (t.status.equals('processing') &
                  (t.lockedUntil.isNull() |
                      t.lockedUntil.isSmallerOrEqualValue(now)))),
    )).write(
      OutboxDeliveriesTableCompanion(
        status: const Value('processing'),
        lockedUntil: Value(now.add(leaseDuration)),
        leaseToken: Value(leaseToken),
        updatedAt: Value(now),
      ),
    );

    return updated == 1 ? leaseToken : null;
  }

  Future<bool> releaseDeliveryForRetry({
    required String eventId,
    required String destination,
    required String leaseToken,
    required DateTime now,
  }) async {
    final updated = await (update(outboxDeliveriesTable)..where(
      (t) =>
          t.eventId.equals(eventId) &
          t.destination.equals(destination) &
          t.status.equals('processing') &
          t.leaseToken.equals(leaseToken),
    )).write(
      OutboxDeliveriesTableCompanion(
        status: const Value('queued'),
        lockedUntil: const Value(null),
        leaseToken: const Value(null),
        nextAttemptAt: const Value(null),
        updatedAt: Value(now),
      ),
    );

    if (updated == 1) {
      await refreshParentStatus(eventId);
    }
    return updated == 1;
  }

  Future<bool> markDeliverySkipped({
    required String eventId,
    required String destination,
    required String leaseToken,
    required DateTime now,
  }) async {
    final updated = await (update(outboxDeliveriesTable)..where(
      (t) =>
          t.eventId.equals(eventId) &
          t.destination.equals(destination) &
          t.status.equals('processing') &
          t.leaseToken.equals(leaseToken),
    )).write(
      OutboxDeliveriesTableCompanion(
        status: const Value('skipped'),
        lockedUntil: const Value(null),
        leaseToken: const Value(null),
        nextAttemptAt: const Value(null),
        updatedAt: Value(now),
      ),
    );

    if (updated == 1) {
      await refreshParentStatus(eventId);
    }
    return updated == 1;
  }

  Future<bool> markDeliverySucceeded({
    required String eventId,
    required String destination,
    required String leaseToken,
    required DateTime now,
  }) async {
    final updated = await (update(outboxDeliveriesTable)..where(
      (t) =>
          t.eventId.equals(eventId) &
          t.destination.equals(destination) &
          t.status.equals('processing') &
          t.leaseToken.equals(leaseToken),
    )).write(
      OutboxDeliveriesTableCompanion(
        status: const Value('delivered'),
        lockedUntil: const Value(null),
        leaseToken: const Value(null),
        nextAttemptAt: const Value(null),
        lastError: const Value(null),
        updatedAt: Value(now),
      ),
    );

    if (updated == 1) {
      await refreshParentStatus(eventId);
    }
    return updated == 1;
  }

  Future<bool> markDeliveryConflict({
    required String eventId,
    required String destination,
    required String leaseToken,
    required String reason,
    required DateTime now,
  }) async {
    return transaction(() async {
      final updated = await (update(outboxDeliveriesTable)..where(
        (t) =>
            t.eventId.equals(eventId) &
            t.destination.equals(destination) &
            t.status.equals('processing') &
            t.leaseToken.equals(leaseToken),
      )).write(
        OutboxDeliveriesTableCompanion(
          status: const Value('conflict'),
          lockedUntil: const Value(null),
          leaseToken: const Value(null),
          lastError: Value(reason),
          updatedAt: Value(now),
        ),
      );

      if (updated == 1) {
        await markConflict(eventId, reason);
      }
      return updated == 1;
    });
  }

  Future<bool> recordDeliveryFailure({
    required String eventId,
    required String destination,
    required String leaseToken,
    required int nextAttemptCount,
    required DateTime nextAttemptAt,
    required String errorMessage,
    required DateTime now,
  }) async {
    final nextStatus = nextAttemptCount >= 8 ? 'dead_letter' : 'failed';

    final updated = await (update(outboxDeliveriesTable)..where(
      (t) =>
          t.eventId.equals(eventId) &
          t.destination.equals(destination) &
          t.status.equals('processing') &
          t.leaseToken.equals(leaseToken),
    )).write(
      OutboxDeliveriesTableCompanion(
        status: Value(nextStatus),
        attemptCount: Value(nextAttemptCount),
        nextAttemptAt: Value(nextAttemptAt),
        lockedUntil: const Value(null),
        leaseToken: const Value(null),
        lastError: Value(errorMessage),
        updatedAt: Value(now),
      ),
    );

    if (updated == 1) {
      await refreshParentStatus(eventId);
    }
    return updated == 1;
  }

  Future<List<OutboxDeliveryRow>> getDueDeliveries({
    required DateTime now,
    int limit = 50,
  }) {
    final query =
        select(outboxDeliveriesTable)
          ..where(
            (t) =>
                ((t.status.isIn(['queued', 'failed']) &
                        (t.nextAttemptAt.isNull() |
                            t.nextAttemptAt.isSmallerOrEqualValue(now)) &
                        (t.lockedUntil.isNull() |
                            t.lockedUntil.isSmallerOrEqualValue(now))) |
                    (t.status.equals('processing') &
                        (t.lockedUntil.isNull() |
                            t.lockedUntil.isSmallerOrEqualValue(now)))),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)])
          ..limit(limit);

    return query.get();
  }

  Future<void> markSynced(String eventId) {
    return (update(syncOutboxTable)
      ..where((t) => t.eventId.equals(eventId))).write(
      const SyncOutboxTableCompanion(
        status: Value('synced'),
        nextAttemptAt: Value(null),
        lastError: Value(null),
      ),
    );
  }

  Future<void> refreshParentStatus(String eventId) async {
    await transaction(() async {
      final deliveries =
          await (select(outboxDeliveriesTable)
            ..where((t) => t.eventId.equals(eventId))).get();

      if (deliveries.isEmpty) return;

      final statuses = deliveries.map((d) => d.status).toList();

      String nextStatus;

      if (statuses.contains('conflict')) {
        nextStatus = 'conflict';
      } else if (statuses.contains('dead_letter')) {
        nextStatus = 'dead_letter';
      } else if (statuses.every((s) => s == 'delivered' || s == 'skipped')) {
        nextStatus =
            statuses.every((s) => s == 'skipped') ? 'local_only' : 'synced';
      } else if (statuses.contains('failed')) {
        nextStatus = 'failed';
      } else {
        nextStatus = 'queued';
      }

      await (update(syncOutboxTable)..where(
        (t) => t.eventId.equals(eventId),
      )).write(SyncOutboxTableCompanion(status: Value(nextStatus)));
    });
  }

  Future<void> markConflict(String eventId, String reason) {
    return (update(syncOutboxTable)
      ..where((t) => t.eventId.equals(eventId))).write(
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
    return (update(syncOutboxTable)
      ..where((t) => t.eventId.equals(eventId))).write(
      SyncOutboxTableCompanion(
        status: Value(nextStatus),
        retryCount: Value(nextRetryCount),
        nextAttemptAt: Value(nextAttemptAt),
        lastError: Value(errorMessage),
      ),
    );
  }
}
