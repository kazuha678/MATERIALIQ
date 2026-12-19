import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/stage1_tables.dart';
import '../tables/stage2_po_packing_tables.dart';
import '../tables/stage3_shipment_arrival_tables.dart';
import '../tables/stage5_inspection_tables.dart';

part 'stage5_inspection_daos.g.dart';

@DriftAccessor(
  tables: [
    InspectionRecordsTable,
    InspectionEvidenceTable,
    QuarantineRecordsTable,
    ShipmentsTable,
    MaterialsTable,
    SuppliersTable,
    PackingInstructionsTable,
  ],
)
class InspectionDao extends DatabaseAccessor<AppDatabase>
    with _$InspectionDaoMixin {
  InspectionDao(super.db);

  Future<int> countInspections() async {
    final rows = await select(inspectionRecordsTable).get();
    return rows.length;
  }

  Future<void> seedInspectionData({
    required List<InspectionRecordsTableCompanion> inspections,
    required List<InspectionEvidenceTableCompanion> evidence,
    required List<QuarantineRecordsTableCompanion> quarantine,
  }) async {
    await batch((b) {
      b.insertAllOnConflictUpdate(inspectionRecordsTable, inspections);
      b.insertAll(
        inspectionEvidenceTable,
        evidence,
        mode: InsertMode.insertOrIgnore,
      );
      b.insertAll(
        quarantineRecordsTable,
        quarantine,
        mode: InsertMode.insertOrIgnore,
      );
    });
  }

  Stream<List<InspectionRecordRow>> watchInspections({
    String? scopedSupplierId,
    String? decision,
  }) {
    final query = select(inspectionRecordsTable)
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
    if (scopedSupplierId != null) {
      query.where((t) => t.supplierId.equals(scopedSupplierId));
    }
    if (decision != null) {
      query.where((t) => t.decision.equals(decision));
    }
    return query.watch();
  }

  Stream<List<InspectionRecordRow>> watchInspectionsForFacility({
    required String facilityId,
  }) {
    final query =
        select(inspectionRecordsTable)
          ..where((t) => t.facilityId.equals(facilityId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
    return query.watch();
  }

  Stream<List<QuarantineRecordRow>> watchQuarantineForFacility({
    required String facilityId,
  }) {
    final query =
        select(quarantineRecordsTable)
          ..where((t) => t.facilityId.equals(facilityId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
    return query.watch();
  }

  Future<InspectionRecordRow?> getInspectionById(String id) {
    return (select(inspectionRecordsTable)
      ..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<InspectionRecordRow?> getInspectionByShipmentId(String shipmentId) {
    return (select(inspectionRecordsTable)
      ..where((t) => t.shipmentId.equals(shipmentId))).getSingleOrNull();
  }

  Future<void> insertInspection(InspectionRecordsTableCompanion entry) {
    return into(inspectionRecordsTable).insert(entry);
  }

  Future<int> updateInspection({
    required String id,
    required String facilityId,
    required int expectedVersion,
    required InspectionRecordsTableCompanion companion,
  }) {
    return (update(inspectionRecordsTable)..where(
      (t) =>
          t.id.equals(id) &
          t.facilityId.equals(facilityId) &
          t.version.equals(expectedVersion),
    )).write(companion);
  }

  Future<List<InspectionEvidenceRow>> getEvidenceForInspection(
    String inspectionId,
  ) {
    return (select(inspectionEvidenceTable)
          ..where((t) => t.inspectionId.equals(inspectionId))
          ..orderBy([(t) => OrderingTerm.asc(t.capturedAt)]))
        .get();
  }

  Future<void> insertEvidence(InspectionEvidenceTableCompanion entry) {
    return into(inspectionEvidenceTable).insert(entry);
  }

  Stream<List<QuarantineRecordRow>> watchQuarantineRecords({
    String? scopedSupplierId,
    String? dispositionStatus,
  }) {
    final query = select(quarantineRecordsTable)
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
    if (scopedSupplierId != null) {
      query.where((t) => t.supplierId.equals(scopedSupplierId));
    }
    if (dispositionStatus != null) {
      query.where((t) => t.dispositionStatus.equals(dispositionStatus));
    }
    return query.watch();
  }

  Future<void> insertQuarantineRecord(QuarantineRecordsTableCompanion entry) {
    return into(quarantineRecordsTable).insert(entry);
  }

  Future<int> updateQuarantineDisposition({
    required String id,
    required String facilityId,
    required int expectedVersion,
    required String dispositionStatus,
    required String quarantineZoneCode,
    required int nextVersion,
    required String syncStatus,
  }) {
    return (update(quarantineRecordsTable)..where(
      (t) =>
          t.id.equals(id) &
          t.facilityId.equals(facilityId) &
          t.version.equals(expectedVersion),
    )).write(
      QuarantineRecordsTableCompanion(
        dispositionStatus: Value(dispositionStatus),
        quarantineZoneCode: Value(quarantineZoneCode),
        version: Value(nextVersion),
        syncStatus: Value(syncStatus),
      ),
    );
  }
}
