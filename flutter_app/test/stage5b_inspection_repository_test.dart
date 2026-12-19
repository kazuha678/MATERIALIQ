import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:materialiq/core/constants/app_roles.dart';
import 'package:materialiq/core/constants/storage_locations.dart';
import 'package:materialiq/core/errors/app_exception.dart';
import 'package:materialiq/data/repositories/drift_inspection_repository.dart';
import 'package:materialiq/data/repositories/drift_shipment_repository.dart';
import 'package:materialiq/data/repositories/mock_repositories.dart';
import 'package:materialiq/data/seed/synthetic_seed_data.dart';
import 'package:materialiq/database/app_database.dart';
import 'package:materialiq/domain/models/domain_models.dart';
import 'package:materialiq/services/remote/notification_dispatch_gateway.dart';

class _SpyNotificationGateway implements NotificationDispatchGateway {
  final List<({String eventId, String subject, String targetId})> sent = [];

  @override
  bool get isLiveEmailConnected => false;

  @override
  Future<NotificationDispatchOutcome> dispatchInspectionNotification({
    required String eventId,
    required String recipientRole,
    required String targetId,
    required String subject,
    required String body,
  }) async {
    sent.add((eventId: eventId, subject: subject, targetId: targetId));
    return NotificationDispatchOutcome.queuedOfflineMock;
  }
}

void main() {
  late AppDatabase db;
  late DriftInspectionRepository inspectionRepo;
  late DriftShipmentRepository shipmentRepo;
  late _SpyNotificationGateway spyNotif;

  UserProfile userFor(UserRole role, {String? supplierId}) {
    final base = SyntheticSeedData.demoUsers.firstWhere((u) => u.role == role);
    if (role == UserRole.supplier && supplierId != null) {
      final sup = SyntheticSeedData.suppliers.firstWhere(
        (s) => s.id == supplierId,
      );
      return UserProfile(
        id: base.id,
        name: sup.contactName,
        role: UserRole.supplier,
        title: base.title,
        facilityId: 'SUP-FAC-${sup.id}',
        facilityName: sup.companyName,
        employeeCode: base.employeeCode,
        supplierId: sup.id,
      );
    }
    return base;
  }

  List<InspectionChecklistItem> passAll(List<InspectionChecklistItem> items) {
    return items
        .map(
          (i) => InspectionChecklistItem(
            id: i.id,
            label: i.label,
            mandatory: i.mandatory,
            status: ChecklistStatus.pass,
          ),
        )
        .toList();
  }

  group('Phase 2.5 Stage 5B: Inspection Business Logic & Repository', () {
    setUp(() async {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      spyNotif = _SpyNotificationGateway();
      await DriftMasterDataRepository(db).seedIfEmpty();
      shipmentRepo = DriftShipmentRepository(db);
      await shipmentRepo.seedIfEmpty();
      inspectionRepo = DriftInspectionRepository(
        db,
        notificationGateway: spyNotif,
      );
      await inspectionRepo.seedIfEmpty();
    });

    tearDown(() async {
      await db.close();
    });

    test(
      'database trigger rejects shipment update that invalidates inspection',
      () async {
        await expectLater(
          db.customStatement(
            "UPDATE shipments_table "
            "SET facility_id = 'FAC-HSR-02' "
            "WHERE id = 'SHP-02'",
          ),
          throwsA(anything),
        );

        final shipment =
            await db
                .customSelect(
                  "SELECT facility_id FROM shipments_table WHERE id = 'SHP-02'",
                )
                .getSingle();

        expect(
          shipment.read<String>('facility_id'),
          StorageLocations.defaultFacilityId,
        );
      },
    );
    test(
      'database trigger rejects inspection insert with mismatched material',
      () async {
        await expectLater(
          db.customStatement('''
            INSERT INTO inspection_records_table (
              id, inspection_ref, shipment_id, shipment_ref,
              material_id, supplier_id, facility_id,
              packing_instruction_id, packing_snapshot_json,
              expected_quantity, received_quantity,
              accepted_quantity, rejected_quantity,
              inspector_name, checklist_json, created_at
            )
            SELECT
              'INS-INVALID-INSERT',
              'INS-INVALID-INSERT',
              shipment_id,
              shipment_ref,
              'MAT-104',
              supplier_id,
              facility_id,
              packing_instruction_id,
              packing_snapshot_json,
              expected_quantity,
              received_quantity,
              accepted_quantity,
              rejected_quantity,
              inspector_name,
              checklist_json,
              created_at
            FROM inspection_records_table
            WHERE id = 'INS-2026-0415'
            '''),
          throwsA(anything),
        );

        final inserted =
            await db
                .customSelect(
                  "SELECT COUNT(*) AS total FROM inspection_records_table "
                  "WHERE id = 'INS-INVALID-INSERT'",
                )
                .getSingle();

        expect(inserted.read<int>('total'), 0);
      },
    );

    test(
      'database trigger rejects inspection update with mismatched material',
      () async {
        await expectLater(
          db.customStatement(
            "UPDATE inspection_records_table "
            "SET material_id = 'MAT-104' "
            "WHERE id = 'INS-2026-0415'",
          ),
          throwsA(anything),
        );

        final inspection =
            await db
                .customSelect(
                  "SELECT material_id FROM inspection_records_table "
                  "WHERE id = 'INS-2026-0415'",
                )
                .getSingle();

        expect(inspection.read<String>('material_id'), 'MAT-102');
      },
    );
    test(
      'rejects inspection submission when linked shipment belongs to another facility',
      () async {
        final qc = userFor(UserRole.qualityInspector);
        final inspection = await inspectionRepo.getInspectionById(
          qc,
          'INS-2026-0415',
        );
        expect(inspection, isNotNull);

        final stockBefore = await db.select(db.stockMovementsTable).get();
        final quarantineBefore =
            await db.select(db.quarantineRecordsTable).get();
        final outboxBefore = await db.syncOutboxDao.getQueuedOperations();

        await db.customStatement(
          'DROP TRIGGER IF EXISTS shipment_relationship_update',
        );
        await db.customStatement(
          "UPDATE shipments_table SET facility_id = 'FAC-HSR-02' WHERE id = 'SHP-02'",
        );

        await expectLater(
          inspectionRepo.submitInspection(
            actor: qc,
            eventId: 'EVT-5B-CROSS-FACILITY-SHIPMENT',
            inspectionId: inspection!.id,
            receivedQuantity: 18,
            acceptedQuantity: 18,
            rejectedQuantity: 0,
            packagingCondition: PackagingCondition.intact,
            physicalDamageObserved: false,
            specificationCompliant: true,
            decision: InspectionDecision.accepted,
            rejectionReason: '',
            checklist: passAll(inspection.checklist),
          ),
          throwsA(isA<DomainValidationException>()),
        );

        final inspectionAfter = await inspectionRepo.getInspectionById(
          qc,
          inspection.id,
        );
        expect(inspectionAfter!.decision, InspectionDecision.pending);
        expect(
          await db.select(db.stockMovementsTable).get(),
          hasLength(stockBefore.length),
        );
        expect(
          await db.select(db.quarantineRecordsTable).get(),
          hasLength(quarantineBefore.length),
        );
        expect(
          await db.syncOutboxDao.getQueuedOperations(),
          hasLength(outboxBefore.length),
        );
        expect(spyNotif.sent, isEmpty);
      },
    );
    test(
      'rejects inspection submission when linked shipment relationships are inconsistent',
      () async {
        final qc = userFor(UserRole.qualityInspector);

        final mismatchCases = <(String, String, String)>[
          ('material_id', 'MAT-104', 'MAT-102'),
          ('supplier_id', 'SUP-04', 'SUP-02'),
          ('shipment_ref', 'SHP-TEST-MISMATCH', 'SHP-2026-0894'),
          ('expected_quantity', '19', '18'),
        ];

        await db.customStatement(
          'DROP TRIGGER IF EXISTS shipment_relationship_update',
        );

        for (final mismatch in mismatchCases) {
          final inspection = await inspectionRepo.getInspectionById(
            qc,
            'INS-2026-0415',
          );
          expect(inspection, isNotNull);

          final stockBefore = await db.select(db.stockMovementsTable).get();
          final lotsBefore = await db.select(db.inventoryLotsTable).get();
          final quarantineBefore =
              await db.select(db.quarantineRecordsTable).get();
          final outboxBefore = await db.syncOutboxDao.getQueuedOperations();

          await db.customStatement(
            "UPDATE shipments_table SET ${mismatch.$1} = '${mismatch.$2}' WHERE id = 'SHP-02'",
          );

          try {
            await expectLater(
              inspectionRepo.submitInspection(
                actor: qc,
                eventId: 'EVT-5B-REL-${mismatch.$1}',
                inspectionId: inspection!.id,
                receivedQuantity: 18,
                acceptedQuantity: 18,
                rejectedQuantity: 0,
                packagingCondition: PackagingCondition.intact,
                physicalDamageObserved: false,
                specificationCompliant: true,
                decision: InspectionDecision.accepted,
                rejectionReason: '',
                checklist: passAll(inspection.checklist),
              ),
              throwsA(isA<DomainValidationException>()),
            );

            final inspectionAfter = await inspectionRepo.getInspectionById(
              qc,
              inspection.id,
            );
            expect(inspectionAfter!.decision, InspectionDecision.pending);

            expect(
              await db.select(db.stockMovementsTable).get(),
              hasLength(stockBefore.length),
            );
            expect(
              await db.select(db.inventoryLotsTable).get(),
              hasLength(lotsBefore.length),
            );
            expect(
              await db.select(db.quarantineRecordsTable).get(),
              hasLength(quarantineBefore.length),
            );
            expect(
              await db.syncOutboxDao.getQueuedOperations(),
              hasLength(outboxBefore.length),
            );
            expect(spyNotif.sent, isEmpty);
          } finally {
            await db.customStatement(
              "UPDATE shipments_table SET ${mismatch.$1} = '${mismatch.$3}' WHERE id = 'SHP-02'",
            );
          }
        }
      },
    );

    test(
      'creates inspection idempotently with packing snapshot and accepts approved cardboard packaging',
      () async {
        final supplier1 = userFor(UserRole.supplier, supplierId: 'SUP-01');
        final warehouseOp = userFor(UserRole.warehouseOperator);
        final qc = userFor(UserRole.qualityInspector);

        // Create shipment for PO-2026-7734 (MAT-103, PKG-03 = 5-Ply Corrugated Carton)
        final dispatch = DateTime.utc(2026, 12, 2, 8, 0);
        await shipmentRepo.createShipment(
          actor: supplier1,
          eventId: 'EVT-5B-SHP-1',
          shipment: Shipment(
            id: 'SHP-CARDBOARD-01',
            shipmentRef: 'SHP-2026-0910',
            poId: 'PO-2026-7734',
            poNumber: 'PO-AL-2026-7734',
            supplierId: 'SUP-01',
            facilityId: StorageLocations.defaultFacilityId,
            destinationFacility: StorageLocations.defaultFacilityName,
            stage: ShipmentStage.dispatched,
            dispatchDate: dispatch,
            expectedDeliveryDate: DateTime.utc(2026, 12, 4, 14, 0),
            carrierName: 'Southern Freight',
            vehicleNumber: 'TN-22-CQ-4812',
            driverName: 'Murugan S.',
            driverPhone: '+91 98400 11223',
            materialId: 'MAT-103',
            expectedQuantity: 60,
            dispatchedQuantity: 60,
            acceptedQuantity: 0,
            rejectedQuantity: 0,
            unit: 'PCS',
            packageCount: 6,
            qrIdentifier: 'QR-SHP-0910-MAT103',
            updatedAt: dispatch,
          ),
        );

        await shipmentRepo.recordDockArrival(
          actor: warehouseOp,
          eventId: 'EVT-5B-ARR-1',
          shipmentId: 'SHP-CARDBOARD-01',
          dockBay: 'Dock 01',
          podNote: '6 corrugated cartons arrived intact.',
          arrivalTime: DateTime.utc(2026, 12, 2, 12, 0),
        );

        // Open inspection (transitions shipment arrived -> inspectionPending)
        final opened = await inspectionRepo.createOrOpenInspectionForShipment(
          actor: qc,
          eventId: 'EVT-5B-OPEN-1',
          shipmentId: 'SHP-CARDBOARD-01',
        );
        expect(opened.decision, equals(InspectionDecision.pending));
        expect(opened.packingInstructionId, equals('PKG-03'));
        final snap =
            jsonDecode(opened.packingSnapshotJson) as Map<String, dynamic>;
        expect(snap['code'], equals('SOP-PKG-DT-03'));

        // Calling open again returns existing inspection idempotently
        final reopened = await inspectionRepo.createOrOpenInspectionForShipment(
          actor: qc,
          eventId: 'EVT-5B-OPEN-2',
          shipmentId: 'SHP-CARDBOARD-01',
        );
        expect(reopened.id, equals(opened.id));

        // Attach local evidence
        final ev = await inspectionRepo.addInspectionEvidence(
          actor: qc,
          eventId: 'EVT-5B-EVD-1',
          inspectionId: opened.id,
          localFilePath: '/local/evidence/cardboard_cartons.jpg',
          mimeType: 'image/jpeg',
          caption: 'Intact 5-ply corrugated carton per SOP-PKG-DT-03',
        );
        expect(ev.inspectionId, equals(opened.id));

        // Cardboard packaging matching PKG-03 is accepted cleanly
        final accepted = await inspectionRepo.submitInspection(
          actor: qc,
          eventId: 'EVT-5B-SUB-1',
          inspectionId: opened.id,
          receivedQuantity: 60,
          acceptedQuantity: 60,
          rejectedQuantity: 0,
          packagingCondition: PackagingCondition.intact,
          physicalDamageObserved: false,
          specificationCompliant: true,
          decision: InspectionDecision.accepted,
          rejectionReason: '',
          checklist: passAll(opened.checklist),
          packingStandardCompliant: true,
        );
        expect(accepted.decision, equals(InspectionDecision.accepted));
        expect(accepted.evidence.length, equals(1));
        expect(spyNotif.sent, isEmpty);

        // Historical inspection cannot be re-submitted
        await expectLater(
          inspectionRepo.submitInspection(
            actor: qc,
            eventId: 'EVT-5B-SUB-RE',
            inspectionId: opened.id,
            receivedQuantity: 60,
            acceptedQuantity: 0,
            rejectedQuantity: 60,
            packagingCondition: PackagingCondition.damaged,
            physicalDamageObserved: true,
            specificationCompliant: false,
            decision: InspectionDecision.rejected,
            rejectionReason: 'Attempted overwrite',
            checklist: passAll(opened.checklist),
            packingStandardCompliant: false,
            packingAbnormalities: 'Crushed',
          ),
          throwsA(isA<InvalidStateTransitionException>()),
        );
      },
    );

    test(
      'handles partial acceptance, quarantine recommendation, authorized zone assignment, and notifications',
      () async {
        final qc = userFor(UserRole.qualityInspector);
        final warehouseOp = userFor(UserRole.warehouseOperator);

        final seeded = await inspectionRepo.getInspectionById(
          qc,
          'INS-2026-0415',
        );
        expect(seeded, isNotNull);

        // Partial acceptance: 15 accepted, 3 rejected
        final partial = await inspectionRepo.submitInspection(
          actor: qc,
          eventId: 'EVT-5B-PARTIAL-1',
          inspectionId: seeded!.id,
          receivedQuantity: 18,
          acceptedQuantity: 15,
          rejectedQuantity: 3,
          packagingCondition: PackagingCondition.minorWear,
          physicalDamageObserved: true,
          physicalDamageReason:
              'Thread damage on 3 housings; remaining 15 housings are usable.',
          specificationCompliant: true,
          decision: InspectionDecision.partiallyAccepted,
          rejectionReason: '3 housings had thread damage on Stillage #3.',
          checklist: passAll(seeded.checklist),
          packingStandardCompliant: false,
          packingAbnormalities: 'Missing LDPE thread caps on 3 units.',
        );
        expect(partial.decision, equals(InspectionDecision.partiallyAccepted));
        expect(partial.acceptedQuantity, equals(15));
        expect(partial.rejectedQuantity, equals(3));
        // Accepted quantity must become persistent warehouse inventory.
        final inventoryLots =
            await db.warehouseDao
                .watchInventoryLots(
                  facilityId: StorageLocations.defaultFacilityId,
                )
                .first;

        expect(inventoryLots.length, equals(1));
        expect(inventoryLots.single.quantity, equals(15));
        expect(inventoryLots.single.locationId, equals('LOC-STG-01'));
        expect(inventoryLots.single.status, equals('pendingPutaway'));

        // Receiving movement must be recorded in the stock ledger.
        final stockMovements =
            await db.warehouseDao
                .watchStockMovements(
                  facilityId: StorageLocations.defaultFacilityId,
                )
                .first;

        expect(stockMovements.length, equals(1));
        expect(stockMovements.single.quantityDelta, equals(15));
        expect(stockMovements.single.movementType, equals('receiving'));

        // Quarantine recommendation created without auto-assigning a physical zone
        final qList = await inspectionRepo.watchQuarantineRecords(qc).first;
        expect(qList.length, equals(1));
        expect(qList.single.quantity, equals(3));
        expect(qList.single.dispositionStatus, equals('Recommended'));
        expect(
          qList.single.quarantineZoneCode,
          equals('UNASSIGNED_QUARANTINE'),
        );
        // Cross-facility operator must not see or modify this record.
        const otherFacilityOperator = UserProfile(
          id: 'TEST-WHS-OTHER',
          name: 'Other Facility Operator',
          role: UserRole.warehouseOperator,
          title: 'Warehouse Operator',
          facilityId: 'FAC-TEST-OTHER',
          facilityName: 'Other Test Facility',
          employeeCode: 'TEST-OTHER-01',
        );

        expect(
          await inspectionRepo
              .watchQuarantineRecords(otherFacilityOperator)
              .first,
          isEmpty,
        );

        await expectLater(
          inspectionRepo.assignQuarantineZoneAndDisposition(
            actor: otherFacilityOperator,
            eventId: 'EVT-5B-CROSS-FACILITY',
            quarantineId: qList.single.id,
            quarantineZoneCode: StorageLocations.quarantineZoneQ1,
            dispositionStatus: 'Isolated',
          ),
          throwsA(isA<DomainValidationException>()),
        );

        // Failed cross-facility update must not enqueue a sync operation.
        final afterCrossFacilityAttempt =
            await db.syncOutboxDao.getQueuedOperations();

        expect(
          afterCrossFacilityAttempt.map((e) => e.eventId),
          isNot(contains('EVT-5B-CROSS-FACILITY')),
        );

        // Post-transaction notification dispatched & SyncOutbox queued
        expect(spyNotif.sent.length, equals(1));
        final queued = await db.syncOutboxDao.getQueuedOperations();
        expect(
          queued.map((e) => e.eventId),
          containsAll(['EVT-5B-PARTIAL-1', 'EVT-5B-PARTIAL-1_NOTIF']),
        );

        // Non-quarantine bin rejected
        await expectLater(
          inspectionRepo.assignQuarantineZoneAndDisposition(
            actor: warehouseOp,
            eventId: 'EVT-5B-QRN-BAD',
            quarantineId: qList.single.id,
            quarantineZoneCode: 'BAY-A1 / RACK-04 / BIN-02',
            dispositionStatus: 'Isolated',
          ),
          throwsA(isA<DomainValidationException>()),
        );

        // Authorized zone assignment succeeds
        final isolated = await inspectionRepo
            .assignQuarantineZoneAndDisposition(
              actor: warehouseOp,
              eventId: 'EVT-5B-QRN-OK',
              quarantineId: qList.single.id,
              quarantineZoneCode: StorageLocations.quarantineZoneQ1,
              dispositionStatus: 'Isolated',
            );
        expect(isolated.dispositionStatus, equals('Isolated'));
        expect(
          isolated.quarantineZoneCode,
          equals(StorageLocations.quarantineZoneQ1),
        );
      },
    );

    test(
      'enforces validation, duplicate eventId prevention, RBAC, supplier isolation, and rollback',
      () async {
        final qc = userFor(UserRole.qualityInspector);
        final warehouseOp = userFor(UserRole.warehouseOperator);
        final supplier1 = userFor(UserRole.supplier, supplierId: 'SUP-01');
        final supplier2 = userFor(UserRole.supplier, supplierId: 'SUP-02');

        final seeded = await inspectionRepo.getInspectionById(
          qc,
          'INS-2026-0415',
        );

        // Unauthorized role cannot submit inspection
        await expectLater(
          inspectionRepo.submitInspection(
            actor: warehouseOp,
            eventId: 'EVT-5B-UNAUTH',
            inspectionId: seeded!.id,
            receivedQuantity: 18,
            acceptedQuantity: 18,
            rejectedQuantity: 0,
            packagingCondition: PackagingCondition.intact,
            physicalDamageObserved: false,
            specificationCompliant: true,
            decision: InspectionDecision.accepted,
            rejectionReason: '',
            checklist: passAll(seeded.checklist),
          ),
          throwsA(isA<UnauthorizedRoleException>()),
        );

        // Supplier isolated from foreign inspection & internal quarantine
        await expectLater(
          inspectionRepo.getInspectionById(supplier1, 'INS-2026-0415'),
          throwsA(isA<SupplierScopeViolationException>()),
        );
        expect(
          () => inspectionRepo.watchQuarantineRecords(supplier2),
          throwsA(isA<UnauthorizedRoleException>()),
        );

        // Damaged packaging without abnormality remarks fails validation & rolls back
        await expectLater(
          inspectionRepo.submitInspection(
            actor: qc,
            eventId: 'EVT-5B-ROLLBACK',
            inspectionId: seeded.id,
            receivedQuantity: 18,
            acceptedQuantity: 0,
            rejectedQuantity: 18,
            packagingCondition: PackagingCondition.damaged,
            physicalDamageObserved: true,
            physicalDamageReason:
                'All 18 housings have visible rust and are unusable.',
            specificationCompliant: false,
            decision: InspectionDecision.rejected,
            rejectionReason: 'Damaged',
            checklist: passAll(seeded.checklist),
            packingStandardCompliant: false,
            packingAbnormalities: '   ',
          ),
          throwsA(isA<DomainValidationException>()),
        );

        // Verify rollback: inspection still pending, no quarantine created
        final afterRollback = await inspectionRepo.getInspectionById(
          qc,
          seeded.id,
        );
        expect(afterRollback!.decision, equals(InspectionDecision.pending));
        expect(await inspectionRepo.watchQuarantineRecords(qc).first, isEmpty);

        // Full rejection succeeds with valid remarks
        final rejected = await inspectionRepo.submitInspection(
          actor: qc,
          eventId: 'EVT-5B-REJ-1',
          inspectionId: seeded.id,
          receivedQuantity: 18,
          acceptedQuantity: 0,
          rejectedQuantity: 18,
          packagingCondition: PackagingCondition.damaged,
          physicalDamageObserved: true,
          physicalDamageReason:
              'Dimensional deviation observed on 3 housings; 15 remain acceptable.',
          specificationCompliant: false,
          decision: InspectionDecision.rejected,
          rejectionReason: 'All 18 housings rusted.',
          checklist: passAll(seeded.checklist),
          packingStandardCompliant: false,
          packingAbnormalities: 'Water ingress inside stillage.',
        );
        expect(rejected.decision, equals(InspectionDecision.rejected));
      },
    );

    test(
      'blocks over-receipt and acceptance without specification compliance while preserving partial acceptance',
      () async {
        final qc = userFor(UserRole.qualityInspector);

        final seeded = await inspectionRepo.getInspectionById(
          qc,
          'INS-2026-0415',
        );
        expect(seeded, isNotNull);
        expect(seeded!.expectedQuantity, equals(18));

        // Received quantity exceeds both expected and dispatched quantity (18).
        await expectLater(
          inspectionRepo.submitInspection(
            actor: qc,
            eventId: 'EVT-5B-OVER-RECEIPT',
            inspectionId: seeded.id,
            receivedQuantity: 20,
            acceptedQuantity: 20,
            rejectedQuantity: 0,
            packagingCondition: PackagingCondition.intact,
            physicalDamageObserved: false,
            specificationCompliant: true,
            decision: InspectionDecision.accepted,
            rejectionReason: '',
            checklist: passAll(seeded.checklist),
          ),
          throwsA(isA<DomainValidationException>()),
        );

        // Full acceptance is blocked when specifications are not compliant.
        await expectLater(
          inspectionRepo.submitInspection(
            actor: qc,
            eventId: 'EVT-5B-SPEC-FAIL',
            inspectionId: seeded.id,
            receivedQuantity: 18,
            acceptedQuantity: 18,
            rejectedQuantity: 0,
            packagingCondition: PackagingCondition.intact,
            physicalDamageObserved: false,
            specificationCompliant: false,
            decision: InspectionDecision.accepted,
            rejectionReason: '',
            checklist: passAll(seeded.checklist),
          ),
          throwsA(isA<DomainValidationException>()),
        );

        // Failed submissions roll back completely: still pending, no writes.
        final afterFailures = await inspectionRepo.getInspectionById(
          qc,
          seeded.id,
        );
        expect(afterFailures!.decision, equals(InspectionDecision.pending));
        expect(afterFailures.receivedQuantity, equals(18));
        expect(afterFailures.acceptedQuantity, equals(18));
        expect(afterFailures.rejectedQuantity, equals(0));
        expect(await inspectionRepo.watchQuarantineRecords(qc).first, isEmpty);

        final queuedAfterFailures =
            await db.syncOutboxDao.getQueuedOperations();
        final failedEventIds =
            queuedAfterFailures.map((e) => e.eventId).toList();
        expect(failedEventIds, isNot(contains('EVT-5B-OVER-RECEIPT')));
        expect(failedEventIds, isNot(contains('EVT-5B-SPEC-FAIL')));

        // Partial acceptance remains valid even when specifications are not met.
        final partial = await inspectionRepo.submitInspection(
          actor: qc,
          eventId: 'EVT-5B-SPEC-PARTIAL',
          inspectionId: seeded.id,
          receivedQuantity: 18,
          acceptedQuantity: 15,
          rejectedQuantity: 3,
          packagingCondition: PackagingCondition.minorWear,
          physicalDamageObserved: true,
          physicalDamageReason:
              'Dimensional deviation observed on 3 housings; 15 remain acceptable.',
          specificationCompliant: false,
          decision: InspectionDecision.partiallyAccepted,
          rejectionReason: '3 housings outside dimensional tolerance.',
          checklist: passAll(seeded.checklist),
          packingStandardCompliant: true,
        );
        expect(partial.decision, equals(InspectionDecision.partiallyAccepted));
        expect(partial.acceptedQuantity, equals(15));
        expect(partial.rejectedQuantity, equals(3));
      },
    );

    test(
      'DAO updateQuarantineDisposition rejects stale expectedVersion and preserves newer state',
      () async {
        final qc = userFor(UserRole.qualityInspector);
        final warehouseOp = userFor(UserRole.warehouseOperator);

        final seeded = await inspectionRepo.getInspectionById(
          qc,
          'INS-2026-0415',
        );
        expect(seeded, isNotNull);

        await inspectionRepo.submitInspection(
          actor: qc,
          eventId: 'EVT-5B-QRN-STALE-INS',
          inspectionId: seeded!.id,
          receivedQuantity: 18,
          acceptedQuantity: 15,
          rejectedQuantity: 3,
          packagingCondition: PackagingCondition.minorWear,
          physicalDamageObserved: false,
          specificationCompliant: true,
          decision: InspectionDecision.partiallyAccepted,
          rejectionReason: '3 housings had thread damage.',
          checklist: passAll(seeded.checklist),
          packingStandardCompliant: true,
        );

        final qList = await inspectionRepo.watchQuarantineRecords(qc).first;
        expect(qList, hasLength(1));
        final qrn = qList.single;
        final staleVersion = qrn.version;

        // Advance the record via a valid repository update (version 1 -> 2).
        await inspectionRepo.assignQuarantineZoneAndDisposition(
          actor: warehouseOp,
          eventId: 'EVT-5B-QRN-CONCURRENT-OK',
          quarantineId: qrn.id,
          quarantineZoneCode: StorageLocations.quarantineZoneQ2,
          dispositionStatus: 'Isolated',
        );

        // Stale DAO update with expectedVersion == 1 must affect 0 rows.
        final updatedCount =
            await db.inspectionDao.updateQuarantineDisposition(
          id: qrn.id,
          facilityId: warehouseOp.facilityId,
          expectedVersion: staleVersion,
          dispositionStatus: 'ReturnedToSupplier',
          quarantineZoneCode: StorageLocations.quarantineZoneQ1,
          nextVersion: staleVersion + 1,
          syncStatus: SyncStatus.pendingUpdate.key,
        );
        expect(updatedCount, equals(0));

        final afterRows = await inspectionRepo.watchQuarantineRecords(qc).first;
        expect(afterRows.single.version, equals(staleVersion + 1));
        expect(
          afterRows.single.quarantineZoneCode,
          equals(StorageLocations.quarantineZoneQ2),
        );
        expect(afterRows.single.dispositionStatus, equals('Isolated'));
      },
    );
  });
}
