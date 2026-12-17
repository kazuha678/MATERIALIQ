import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/stage1_tables.dart';
import '../tables/stage2_po_packing_tables.dart';

part 'stage2_po_packing_daos.g.dart';

@DriftAccessor(
  tables: [
    PackingInstructionsTable,
    PackingAcknowledgementsTable,
    PurchaseOrdersTable,
    MaterialsTable,
    SuppliersTable,
  ],
)
class PackingStandardsDao extends DatabaseAccessor<AppDatabase>
    with _$PackingStandardsDaoMixin {
  PackingStandardsDao(super.db);

  Future<int> countPackingInstructions() async {
    final rows = await select(packingInstructionsTable).get();
    return rows.length;
  }

  Future<int> countAcknowledgements() async {
    final rows = await select(packingAcknowledgementsTable).get();
    return rows.length;
  }

  Future<void> seedPackingInstructions(
    List<PackingInstructionsTableCompanion> instructions,
  ) async {
    await batch((b) {
      b.insertAllOnConflictUpdate(packingInstructionsTable, instructions);
    });
  }

  Future<void> seedAcknowledgements(
    List<PackingAcknowledgementsTableCompanion> acknowledgements,
  ) async {
    await batch((b) {
      b.insertAll(
        packingAcknowledgementsTable,
        acknowledgements,
        mode: InsertMode.insertOrIgnore,
      );
    });
  }

  Stream<List<PackingInstructionRow>> watchPackingInstructions({
    String? materialId,
    String? scopedSupplierId,
    bool activeOnly = false,
  }) {
    if (scopedSupplierId != null) {
      final query =
          select(packingInstructionsTable).join([
              innerJoin(
                materialsTable,
                materialsTable.id.equalsExp(
                  packingInstructionsTable.materialId,
                ),
              ),
            ])
            ..where(materialsTable.supplierId.equals(scopedSupplierId))
            ..orderBy([OrderingTerm.asc(packingInstructionsTable.code)]);

      if (materialId != null) {
        query.where(packingInstructionsTable.materialId.equals(materialId));
      }
      if (activeOnly) {
        query.where(packingInstructionsTable.isActive.equals(true));
      }

      return query.watch().map(
        (rows) =>
            rows.map((r) => r.readTable(packingInstructionsTable)).toList(),
      );
    }

    final query = select(packingInstructionsTable)
      ..orderBy([(t) => OrderingTerm.asc(t.code)]);
    if (materialId != null) {
      query.where((t) => t.materialId.equals(materialId));
    }
    if (activeOnly) {
      query.where((t) => t.isActive.equals(true));
    }
    return query.watch();
  }

  Future<PackingInstructionRow?> getPackingInstructionById(
    String id, {
    String? scopedSupplierId,
  }) async {
    if (scopedSupplierId != null) {
      final query =
          select(packingInstructionsTable).join([
              innerJoin(
                materialsTable,
                materialsTable.id.equalsExp(
                  packingInstructionsTable.materialId,
                ),
              ),
            ])
            ..where(packingInstructionsTable.id.equals(id))
            ..where(materialsTable.supplierId.equals(scopedSupplierId));

      final row = await query.getSingleOrNull();
      return row?.readTable(packingInstructionsTable);
    }

    return (select(packingInstructionsTable)
      ..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<void> upsertPackingInstruction(
    PackingInstructionsTableCompanion entry,
  ) {
    return into(packingInstructionsTable).insertOnConflictUpdate(entry);
  }

  Stream<List<PackingAcknowledgementRow>> watchAcknowledgements({
    String? poId,
    String? instructionId,
    String? scopedSupplierId,
  }) {
    final query = select(packingAcknowledgementsTable)
      ..orderBy([(t) => OrderingTerm.desc(t.acknowledgedAt)]);
    if (scopedSupplierId != null) {
      query.where((t) => t.supplierId.equals(scopedSupplierId));
    }
    if (poId != null) {
      query.where((t) => t.poId.equals(poId));
    }
    if (instructionId != null) {
      query.where((t) => t.instructionId.equals(instructionId));
    }
    return query.watch();
  }

  Future<PackingAcknowledgementRow?> getAcknowledgementByEventId(
    String eventId,
  ) {
    return (select(packingAcknowledgementsTable)
      ..where((t) => t.eventId.equals(eventId))).getSingleOrNull();
  }

  Future<PackingAcknowledgementRow?> getAcknowledgementForPoRevision({
    required String poId,
    required String instructionId,
    required String revision,
  }) {
    return (select(packingAcknowledgementsTable)..where(
      (t) =>
          t.poId.equals(poId) &
          t.instructionId.equals(instructionId) &
          t.revisionAcknowledged.equals(revision),
    )).getSingleOrNull();
  }

  Future<void> insertAcknowledgement(
    PackingAcknowledgementsTableCompanion entry,
  ) {
    return into(packingAcknowledgementsTable).insert(entry);
  }
}

@DriftAccessor(
  tables: [
    PurchaseOrdersTable,
    SuppliersTable,
    MaterialsTable,
    PackingInstructionsTable,
  ],
)
class PurchaseOrderDao extends DatabaseAccessor<AppDatabase>
    with _$PurchaseOrderDaoMixin {
  PurchaseOrderDao(super.db);

  Future<int> countPurchaseOrders() async {
    final rows = await select(purchaseOrdersTable).get();
    return rows.length;
  }

  Future<void> seedPurchaseOrders(
    List<PurchaseOrdersTableCompanion> orders,
  ) async {
    await batch((b) {
      b.insertAllOnConflictUpdate(purchaseOrdersTable, orders);
    });
  }

  Stream<List<PurchaseOrderRow>> watchPurchaseOrders({
    String? scopedSupplierId,
    String? facilityId,
    String? status,
    bool urgentOnly = false,
  }) {
    final query = select(purchaseOrdersTable)..orderBy([
      (t) => OrderingTerm.desc(t.isUrgent),
      (t) => OrderingTerm.asc(t.requiredByDate),
    ]);
    if (scopedSupplierId != null) {
      query.where((t) => t.supplierId.equals(scopedSupplierId));
    }
    if (facilityId != null) {
      query.where((t) => t.facilityId.equals(facilityId));
    }
    if (status != null) {
      query.where((t) => t.status.equals(status));
    }
    if (urgentOnly) {
      query.where((t) => t.isUrgent.equals(true));
    }
    return query.watch();
  }

  Future<PurchaseOrderRow?> getPurchaseOrderById(
    String id, {
    String? scopedSupplierId,
    String? facilityId,
  }) {
    final query = select(purchaseOrdersTable)..where((t) => t.id.equals(id));
    if (scopedSupplierId != null) {
      query.where((t) => t.supplierId.equals(scopedSupplierId));
    }
    if (facilityId != null) {
      query.where((t) => t.facilityId.equals(facilityId));
    }
    return query.getSingleOrNull();
  }

  Future<PurchaseOrderRow?> getPurchaseOrderByNumber(String poNumber) {
    return (select(purchaseOrdersTable)
      ..where((t) => t.poNumber.equals(poNumber))).getSingleOrNull();
  }

  Future<void> insertPurchaseOrder(PurchaseOrdersTableCompanion entry) {
    return into(purchaseOrdersTable).insert(entry);
  }

  Future<int> updatePurchaseOrderStatus({
    required String id,
    required String facilityId,
    required String status,
    required int nextVersion,
    required DateTime updatedAt,
    required String syncStatus,
  }) {
    return (update(purchaseOrdersTable)
      ..where((t) => t.id.equals(id) & t.facilityId.equals(facilityId))).write(
      PurchaseOrdersTableCompanion(
        status: Value(status),
        version: Value(nextVersion),
        updatedAt: Value(updatedAt),
        syncStatus: Value(syncStatus),
      ),
    );
  }

  Future<bool> supplierExists(String supplierId) async {
    final row =
        await (select(suppliersTable)
          ..where((t) => t.id.equals(supplierId))).getSingleOrNull();
    return row != null;
  }

  Future<MaterialRow?> getMaterialById(String materialId) {
    return (select(materialsTable)
      ..where((t) => t.id.equals(materialId))).getSingleOrNull();
  }
}
