import 'dart:convert';

import 'package:drift/drift.dart';

import '../../core/constants/app_roles.dart';
import '../../core/errors/app_exception.dart';
import '../../core/utils/id_generator.dart';
import '../../database/app_database.dart';
import '../../domain/models/domain_models.dart';
import '../../domain/repositories/repositories.dart';
import '../../domain/rules/materialiq_rules.dart';
import '../../services/remote/notification_dispatch_gateway.dart';
import '../seed/stage5_seed_data.dart';
import 'drift_shipment_repository.dart';

InspectionEvidence _mapEvidence(InspectionEvidenceRow r) {
  return InspectionEvidence(
    id: r.id,
    inspectionId: r.inspectionId,
    localFilePath: r.localFilePath,
    mimeType: r.mimeType,
    caption: r.caption,
    capturedBy: r.capturedBy,
    capturedAt: r.capturedAt,
    syncStatus: SyncStatus.fromKey(r.syncStatus),
  );
}

List<InspectionChecklistItem> _decodeChecklist(String rawJson) {
  final list = jsonDecode(rawJson) as List<dynamic>;
  return list.map((item) {
    final map = item as Map<String, dynamic>;
    return InspectionChecklistItem(
      id: map['id'] as String? ?? '',
      label: map['label'] as String? ?? '',
      mandatory: map['mandatory'] as bool? ?? false,
      status: ChecklistStatus.fromKey(map['status'] as String? ?? 'unchecked'),
      remarks: map['remarks'] as String? ?? '',
    );
  }).toList();
}

String _encodeChecklist(List<InspectionChecklistItem> items) {
  return jsonEncode(
    items
        .map(
          (i) => {
            'id': i.id,
            'label': i.label,
            'mandatory': i.mandatory,
            'status': i.status.name,
            'remarks': i.remarks,
          },
        )
        .toList(),
  );
}

InspectionRecord _mapInspection(
  InspectionRecordRow r, {
  List<InspectionEvidence> evidence = const [],
}) {
  return InspectionRecord(
    id: r.id,
    inspectionRef: r.inspectionRef,
    shipmentId: r.shipmentId,
    shipmentRef: r.shipmentRef,
    materialId: r.materialId,
    supplierId: r.supplierId,
    facilityId: r.facilityId,
    expectedQuantity: r.expectedQuantity,
    receivedQuantity: r.receivedQuantity,
    acceptedQuantity: r.acceptedQuantity,
    rejectedQuantity: r.rejectedQuantity,
    packagingCondition: PackagingCondition.fromKey(r.packagingCondition),
    physicalDamageObserved: r.physicalDamageObserved,
    specificationCompliant: r.specificationCompliant,
    decision: InspectionDecision.fromKey(r.decision),
    rejectionReason: r.rejectionReason,
    inspectorName: r.inspectorName,
    createdAt: r.createdAt,
    inspectedAt: r.inspectedAt,
    checklist: _decodeChecklist(r.checklistJson),
    packingInstructionId: r.packingInstructionId,
    packingSnapshotJson: r.packingSnapshotJson,
    packingStandardCompliant: r.packingStandardCompliant,
    packingAbnormalities: r.packingAbnormalities,
    physicalDamageReason: r.physicalDamageReason,
    evidence: evidence,
    version: r.version,
    syncStatus: SyncStatus.fromKey(r.syncStatus),
  );
}

QuarantineRecord _mapQuarantine(QuarantineRecordRow r) {
  return QuarantineRecord(
    id: r.id,
    materialId: r.materialId,
    shipmentId: r.shipmentId,
    shipmentRef: r.shipmentRef,
    inspectionId: r.inspectionId,
    supplierId: r.supplierId,
    facilityId: r.facilityId,
    quarantineZoneCode: r.quarantineZoneCode,
    quantity: r.quantity,
    unit: r.unit,
    reason: r.reason,
    dispositionStatus: r.dispositionStatus,
    createdAt: r.createdAt,
    version: r.version,
  );
}

class DriftInspectionRepository implements InspectionRepository {
  DriftInspectionRepository(
    this._db, {
    NotificationDispatchGateway? notificationGateway,
  }) : _notificationGateway =
           notificationGateway ?? MockNotificationDispatchGateway();

  final AppDatabase _db;
  final NotificationDispatchGateway _notificationGateway;

  @override
  Future<void> seedIfEmpty() async {
    await DriftShipmentRepository(_db).seedIfEmpty();
    await _db.transaction(() async {
      final count = await _db.inspectionDao.countInspections();
      if (count > 0) return;

      await _db.inspectionDao.seedInspectionData(
        inspections: Stage5SeedData.inspectionCompanions(),
        evidence: Stage5SeedData.evidenceCompanions(),
        quarantine: Stage5SeedData.quarantineCompanions(),
      );
    });
  }

  Future<List<InspectionRecord>> _attachEvidence(
    List<InspectionRecordRow> rows,
  ) async {
    final result = <InspectionRecord>[];
    for (final row in rows) {
      final evRows = await _db.inspectionDao.getEvidenceForInspection(row.id);
      result.add(
        _mapInspection(row, evidence: evRows.map(_mapEvidence).toList()),
      );
    }
    return result;
  }

  @override
  Stream<List<InspectionRecord>> watchInspections(UserProfile actor) {
    if (actor.role == UserRole.supplier) {
      return _db.inspectionDao
          .watchInspections(scopedSupplierId: actor.supplierId ?? '')
          .asyncMap(_attachEvidence);
    }

    return _db.inspectionDao
        .watchInspectionsForFacility(facilityId: actor.facilityId)
        .asyncMap(_attachEvidence);
  }

  @override
  Future<InspectionRecord?> getInspectionById(
    UserProfile actor,
    String inspectionId,
  ) async {
    final row = await _db.inspectionDao.getInspectionById(inspectionId);
    if (row == null) return null;

    if (actor.role == UserRole.supplier) {
      RoleSecurityGuard.assertSupplierOwnership(actor, row.supplierId);
    } else if (row.facilityId != actor.facilityId) {
      return null;
    }

    final evRows = await _db.inspectionDao.getEvidenceForInspection(row.id);
    return _mapInspection(row, evidence: evRows.map(_mapEvidence).toList());
  }

  @override
  Future<InspectionRecord> createOrOpenInspectionForShipment({
    required UserProfile actor,
    required String eventId,
    required String shipmentId,
  }) async {
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canSubmitInspection,
      'open quality inspection',
    );

    return _db.transaction(() async {
      final existing = await _db.inspectionDao.getInspectionByShipmentId(
        shipmentId,
      );
      if (existing != null) {
        if (actor.role == UserRole.supplier) {
          RoleSecurityGuard.assertSupplierOwnership(actor, existing.supplierId);
        } else if (existing.facilityId != actor.facilityId) {
          throw const DomainValidationException([
            'Inspection record not found in your facility.',
          ]);
        }
        final evRows = await _db.inspectionDao.getEvidenceForInspection(
          existing.id,
        );
        return _mapInspection(
          existing,
          evidence: evRows.map(_mapEvidence).toList(),
        );
      }

      final isSupplier = actor.role == UserRole.supplier;
      final shipRow = await _db.shipmentDao.getShipmentById(
        shipmentId,
        scopedSupplierId: isSupplier ? actor.supplierId ?? '' : null,
        facilityId: isSupplier ? null : actor.facilityId,
      );
      if (shipRow == null) {
        throw const DomainValidationException([
          'Shipment not found in your facility.',
        ]);
      }
      if (actor.role == UserRole.supplier) {
        RoleSecurityGuard.assertSupplierOwnership(actor, shipRow.supplierId);
      } else if (shipRow.facilityId != actor.facilityId) {
        throw const DomainValidationException([
          'Shipment not found in your facility.',
        ]);
      }

      final currentStage = ShipmentStage.fromKey(shipRow.stage);
      if (currentStage != ShipmentStage.arrived &&
          currentStage != ShipmentStage.inspectionPending) {
        throw InvalidStateTransitionException(
          'Cannot open inspection for shipment in ${currentStage.label} stage.',
        );
      }

      final matRow = await _db.purchaseOrderDao.getMaterialById(
        shipRow.materialId,
      );
      if (matRow == null) {
        throw const DomainValidationException(['Material not found.']);
      }

      final instrRow = await _db.packingStandardsDao.getPackingInstructionById(
        matRow.packingInstructionId,
      );
      if (instrRow == null) {
        throw const DomainValidationException([
          'Approved packing instruction not found for material.',
        ]);
      }

      final now = DateTime.now().toUtc();
      final enqueued = await _db.syncOutboxDao.enqueueOperation(
        SyncOutboxTableCompanion.insert(
          eventId: eventId,
          aggregateType: 'inspection',
          aggregateId: shipmentId,
          operationType: 'open_inspection',
          payloadJson: jsonEncode({
            'shipmentId': shipmentId,
            'shipmentRef': shipRow.shipmentRef,
            'packingInstructionId': instrRow.id,
          }),
          createdAt: now,
        ),
      );
      if (!enqueued) {
        throw DuplicateEventException(
          'Duplicate inspection creation blocked for eventId $eventId.',
        );
      }

      if (currentStage == ShipmentStage.arrived) {
        assertValidStageTransition(
          currentStage,
          ShipmentStage.inspectionPending,
        );
        final updatedCount = await _db.shipmentDao.updateShipment(
          shipmentId,
          facilityId: shipRow.facilityId,
          expectedVersion: shipRow.version,
          companion: ShipmentsTableCompanion(
            stage: Value(ShipmentStage.inspectionPending.name),
            version: Value(shipRow.version + 1),
            updatedAt: Value(now),
            syncStatus: Value(SyncStatus.pendingUpdate.key),
          ),
        );
        if (updatedCount != 1) {
          throw const InvalidStateTransitionException(
            'Shipment was modified concurrently; please refresh and retry.',
          );
        }
        await _db.shipmentDao.insertCheckpoint(
          ShipmentCheckpointsTableCompanion.insert(
            eventId: '${eventId}_CHK_QC',
            shipmentId: shipmentId,
            supplierId: shipRow.supplierId,
            stage: ShipmentStage.inspectionPending.name,
            occurredAt: now,
            actorName: actor.name,
            note: 'Routed to Incoming QC Inspection.',
          ),
        );
      }

      final steps = List<String>.from(
        jsonDecode(instrRow.stepsJson) as List<dynamic>,
      );
      final snapshotJson = jsonEncode({
        'id': instrRow.id,
        'code': instrRow.code,
        'revision': instrRow.revision,
        'title': instrRow.title,
        'steps': steps,
        'requiredMaterials': jsonDecode(instrRow.requiredMaterialsJson),
        'handlingPrecautions': jsonDecode(instrRow.handlingPrecautionsJson),
        'stackingRestrictions': instrRow.stackingRestrictions,
        'transportRequirements': instrRow.transportRequirements,
      });

      final checklist = [
        for (var i = 0; i < steps.length; i++)
          InspectionChecklistItem(
            id: 'CHK-${i + 1}',
            label: steps[i],
            mandatory: true,
          ),
      ];

      final inspectionId = IdGenerator.prefixedId('INS');
      await _db.inspectionDao.insertInspection(
        InspectionRecordsTableCompanion.insert(
          id: inspectionId,
          inspectionRef: inspectionId,
          shipmentId: shipRow.id,
          shipmentRef: shipRow.shipmentRef,
          materialId: shipRow.materialId,
          supplierId: shipRow.supplierId,
          facilityId: shipRow.facilityId,
          packingInstructionId: instrRow.id,
          packingSnapshotJson: snapshotJson,
          expectedQuantity: shipRow.expectedQuantity,
          receivedQuantity: shipRow.dispatchedQuantity,
          acceptedQuantity: shipRow.dispatchedQuantity,
          rejectedQuantity: 0,
          inspectorName: actor.name,
          checklistJson: _encodeChecklist(checklist),
          createdAt: now,
          syncStatus: Value(SyncStatus.pendingCreate.key),
        ),
      );

      await _db.masterDataDao.insertAuditEvent(
        AuditEventsTableCompanion.insert(
          id: IdGenerator.prefixedId('AUD'),
          eventId: IdGenerator.newEventId(),
          occurredAt: now,
          actorUid: actor.id,
          actorName: actor.name,
          actorRole: actor.role.storageKey,
          facilityId: shipRow.facilityId,
          supplierId: Value(shipRow.supplierId),
          action: 'OPEN_INSPECTION',
          entityType: 'Inspection',
          entityId: inspectionId,
          entityRef: inspectionId,
          details:
              'Opened QC inspection for ${shipRow.shipmentRef} against ${instrRow.code} (${instrRow.revision}).',
        ),
      );

      final saved = await _db.inspectionDao.getInspectionById(inspectionId);
      return _mapInspection(saved!);
    });
  }

  @override
  Future<InspectionRecord> submitInspection({
    required UserProfile actor,
    required String eventId,
    required String inspectionId,
    required int receivedQuantity,
    required int acceptedQuantity,
    required int rejectedQuantity,
    required PackagingCondition packagingCondition,
    required bool physicalDamageObserved,
    required bool specificationCompliant,
    required InspectionDecision decision,
    required String rejectionReason,
    required List<InspectionChecklistItem> checklist,
    bool packingStandardCompliant = true,
    String packingAbnormalities = '',
    String physicalDamageReason = '',
  }) async {
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canSubmitInspection,
      'submit quality inspection',
    );

    final updatedRecord = await _db.transaction(() async {
      final row = await _db.inspectionDao.getInspectionById(inspectionId);
      if (row == null) {
        throw const DomainValidationException(['Inspection record not found.']);
      }
      if (actor.role == UserRole.supplier) {
        RoleSecurityGuard.assertSupplierOwnership(actor, row.supplierId);
      } else if (row.facilityId != actor.facilityId) {
        throw const DomainValidationException([
          'Inspection record not found in your facility.',
        ]);
      }

      if (InspectionDecision.fromKey(row.decision) !=
          InspectionDecision.pending) {
        throw const InvalidStateTransitionException(
          'Historical inspection record is already finalized and cannot be modified.',
        );
      }

      final isSupplier = actor.role == UserRole.supplier;
      final shipRow = await _db.shipmentDao.getShipmentById(
        row.shipmentId,
        scopedSupplierId: isSupplier ? actor.supplierId ?? '' : null,
        facilityId: isSupplier ? null : actor.facilityId,
      );
      if (shipRow == null) {
        throw const DomainValidationException(['Linked shipment not found.']);
      }
      if (row.facilityId != shipRow.facilityId) {
        throw const DomainValidationException([
          'Inspection and linked shipment belong to different facilities.',
        ]);
      }
      if (actor.role == UserRole.supplier) {
        RoleSecurityGuard.assertSupplierOwnership(actor, shipRow.supplierId);
      } else if (shipRow.facilityId != actor.facilityId) {
        throw const DomainValidationException([
          'Linked shipment not found in your facility.',
        ]);
      }

      if (row.materialId != shipRow.materialId) {
        throw const DomainValidationException([
          'Inspection material does not match the linked shipment.',
        ]);
      }
      if (row.supplierId != shipRow.supplierId) {
        throw const DomainValidationException([
          'Inspection supplier does not match the linked shipment.',
        ]);
      }
      if (row.shipmentRef != shipRow.shipmentRef) {
        throw const DomainValidationException([
          'Inspection shipment reference does not match the linked shipment.',
        ]);
      }
      if (row.expectedQuantity != shipRow.expectedQuantity) {
        throw const DomainValidationException([
          'Inspection expected quantity does not match the linked shipment.',
        ]);
      }

      final check = validateInspectionSubmission(
        checklist: checklist,
        packagingCondition: packagingCondition,
        decision: decision,
        expectedQuantity: row.expectedQuantity,
        dispatchedQuantity: shipRow.dispatchedQuantity,
        receivedQuantity: receivedQuantity,
        acceptedQuantity: acceptedQuantity,
        rejectedQuantity: rejectedQuantity,
        rejectionReason: rejectionReason,
        specificationCompliant: specificationCompliant,
        packingStandardCompliant: packingStandardCompliant,
        packingAbnormalities: packingAbnormalities,
        physicalDamageObserved: physicalDamageObserved,
        physicalDamageReason: physicalDamageReason,
      );
      if (!check.valid) {
        throw DomainValidationException(check.errors);
      }

      final nextShipmentStage = switch (decision) {
        InspectionDecision.accepted => ShipmentStage.accepted,
        InspectionDecision.partiallyAccepted => ShipmentStage.partiallyAccepted,
        InspectionDecision.rejected => ShipmentStage.rejected,
        InspectionDecision.pending => ShipmentStage.inspectionPending,
      };
      final currentShipmentStage = ShipmentStage.fromKey(shipRow.stage);
      assertValidStageTransition(currentShipmentStage, nextShipmentStage);

      final now = DateTime.now().toUtc();
      final enqueued = await _db.syncOutboxDao.enqueueOperation(
        SyncOutboxTableCompanion.insert(
          eventId: eventId,
          aggregateType: 'inspection',
          aggregateId: inspectionId,
          operationType: 'submit_inspection',
          payloadJson: jsonEncode({
            'inspectionId': inspectionId,
            'shipmentId': row.shipmentId,
            'decision': decision.name,
            'receivedQuantity': receivedQuantity,
            'acceptedQuantity': acceptedQuantity,
            'rejectedQuantity': rejectedQuantity,
          }),
          baseVersion: Value(row.version),
          createdAt: now,
        ),
      );
      if (!enqueued) {
        throw DuplicateEventException(
          'Duplicate inspection submission blocked for eventId $eventId.',
        );
      }

      final updatedInspectionCount = await _db.inspectionDao.updateInspection(
        id: inspectionId,
        facilityId: row.facilityId,
        expectedVersion: row.version,
        companion: InspectionRecordsTableCompanion(
          receivedQuantity: Value(receivedQuantity),
          acceptedQuantity: Value(acceptedQuantity),
          rejectedQuantity: Value(rejectedQuantity),
          packagingCondition: Value(packagingCondition.name),
          physicalDamageObserved: Value(physicalDamageObserved),
          specificationCompliant: Value(specificationCompliant),
          packingStandardCompliant: Value(packingStandardCompliant),
          packingAbnormalities: Value(packingAbnormalities.trim()),
          physicalDamageReason: Value(physicalDamageReason.trim()),
          decision: Value(decision.name),
          rejectionReason: Value(rejectionReason.trim()),
          inspectorName: Value(actor.name),
          checklistJson: Value(_encodeChecklist(checklist)),
          inspectedAt: Value(now),
          version: Value(row.version + 1),
          syncStatus: Value(SyncStatus.pendingUpdate.key),
        ),
      );

      if (updatedInspectionCount != 1) {
        throw const DomainValidationException([
          'Inspection could not be updated. It may have changed or is outside your facility.',
        ]);
      }

      final updatedShipmentCount = await _db.shipmentDao.updateShipment(
        shipRow.id,
        facilityId: shipRow.facilityId,
        expectedVersion: shipRow.version,
        companion: ShipmentsTableCompanion(
          stage: Value(nextShipmentStage.name),
          acceptedQuantity: Value(acceptedQuantity),
          rejectedQuantity: Value(rejectedQuantity),
          version: Value(shipRow.version + 1),
          updatedAt: Value(now),
          syncStatus: Value(SyncStatus.pendingUpdate.key),
        ),
      );
      if (updatedShipmentCount != 1) {
        throw const InvalidStateTransitionException(
          'Shipment was modified concurrently; please refresh and retry.',
        );
      }

      await _db.shipmentDao.insertCheckpoint(
        ShipmentCheckpointsTableCompanion.insert(
          eventId: '${eventId}_CHK_DECISION',
          shipmentId: shipRow.id,
          supplierId: shipRow.supplierId,
          stage: nextShipmentStage.name,
          occurredAt: now,
          actorName: actor.name,
          note:
              'QC ${decision.label}: $acceptedQuantity accepted, $rejectedQuantity rejected.',
        ),
      );
      // Create accepted inventory in the staging bay.
      if (acceptedQuantity > 0) {
        final stagingLocation = await _db.warehouseDao.getWarehouseLocationById(
          'LOC-STG-01',
          facilityId: row.facilityId,
        );

        if (stagingLocation == null ||
            !stagingLocation.isActive ||
            stagingLocation.facilityId != row.facilityId ||
            stagingLocation.zoneType != WarehouseZoneType.staging.name) {
          throw const DomainValidationException([
            'The configured staging location LOC-STG-01 is unavailable or invalid.',
          ]);
        }

        final lotId = IdGenerator.prefixedId('LOT');

        await _db
            .into(_db.inventoryLotsTable)
            .insert(
              InventoryLotsTableCompanion.insert(
                id: lotId,
                inspectionId: row.id,
                materialId: row.materialId,
                shipmentId: row.shipmentId,
                shipmentRef: row.shipmentRef,
                facilityId: row.facilityId,
                locationId: stagingLocation.id,
                locationCode: stagingLocation.code,
                quantity: acceptedQuantity,
                unit: shipRow.unit,
                updatedAt: now,
                discrepancyNote: Value(
                  packingAbnormalities.trim().isEmpty
                      ? null
                      : packingAbnormalities.trim(),
                ),
                syncStatus: Value(SyncStatus.pendingCreate.key),
              ),
            );

        await _db.warehouseDao.insertStockMovement(
          StockMovementsTableCompanion.insert(
            eventId: '${eventId}_STOCK_RECEIVED',
            materialId: row.materialId,
            shipmentId: row.shipmentId,
            shipmentRef: row.shipmentRef,
            facilityId: row.facilityId,
            fromLocationCode: 'INBOUND_RECEIVING',
            toLocationCode: stagingLocation.code,
            quantityDelta: acceptedQuantity,
            unit: shipRow.unit,
            movementType: MovementType.receiving.name,
            performedBy: actor.name,
            occurredAt: now,
            note: 'Accepted quantity received after QC inspection.',
            lotId: Value(lotId),
          ),
        );
      }
      if (rejectedQuantity > 0) {
        await _db.inspectionDao.insertQuarantineRecord(
          QuarantineRecordsTableCompanion.insert(
            id: IdGenerator.prefixedId('QRN'),
            materialId: row.materialId,
            shipmentId: row.shipmentId,
            shipmentRef: row.shipmentRef,
            inspectionId: row.id,
            supplierId: row.supplierId,
            facilityId: row.facilityId,
            quarantineZoneCode: 'UNASSIGNED_QUARANTINE',
            quantity: rejectedQuantity,
            unit: shipRow.unit,
            reason: rejectionReason.trim(),
            dispositionStatus: const Value('Recommended'),
            createdAt: now,
            syncStatus: Value(SyncStatus.pendingCreate.key),
          ),
        );
      }

      await _db.masterDataDao.insertAuditEvent(
        AuditEventsTableCompanion.insert(
          id: IdGenerator.prefixedId('AUD'),
          eventId: IdGenerator.newEventId(),
          occurredAt: now,
          actorUid: actor.id,
          actorName: actor.name,
          actorRole: actor.role.storageKey,
          facilityId: row.facilityId,
          supplierId: Value(row.supplierId),
          action: 'SUBMIT_INSPECTION',
          entityType: 'Inspection',
          entityId: row.id,
          entityRef: row.inspectionRef,
          details:
              '${decision.label} ${row.shipmentRef}: $acceptedQuantity accepted, $rejectedQuantity rejected.',
        ),
      );

      if (decision == InspectionDecision.rejected ||
          decision == InspectionDecision.partiallyAccepted) {
        await _db.syncOutboxDao.enqueueOperation(
          SyncOutboxTableCompanion.insert(
            eventId: '${eventId}_NOTIF',
            aggregateType: 'notification_dispatch',
            aggregateId: row.id,
            operationType: 'inspection_alert_email',
            payloadJson: jsonEncode({
              'inspectionRef': row.inspectionRef,
              'shipmentRef': row.shipmentRef,
              'supplierId': row.supplierId,
              'decision': decision.label,
              'rejectedQuantity': rejectedQuantity,
              'reason': rejectionReason.trim(),
            }),
            createdAt: now,
          ),
        );
      }

      final saved = await _db.inspectionDao.getInspectionById(inspectionId);
      final evRows = await _db.inspectionDao.getEvidenceForInspection(
        inspectionId,
      );
      return _mapInspection(
        saved!,
        evidence: evRows.map(_mapEvidence).toList(),
      );
    });

    // Post-transaction mockable notification dispatch (never inside DB transaction).
    if (decision == InspectionDecision.rejected ||
        decision == InspectionDecision.partiallyAccepted) {
      await _notificationGateway.dispatchInspectionNotification(
        eventId: '${eventId}_NOTIF',
        recipientRole: 'supplier_and_buyer',
        targetId: updatedRecord.supplierId,
        subject:
            'QC ${decision.label}: ${updatedRecord.shipmentRef} (${updatedRecord.inspectionRef})',
        body:
            '$rejectedQuantity unit(s) recommended for quarantine. Reason: ${updatedRecord.rejectionReason}',
      );
    }

    return updatedRecord;
  }

  @override
  Future<InspectionEvidence> addInspectionEvidence({
    required UserProfile actor,
    required String eventId,
    required String inspectionId,
    required String localFilePath,
    required String mimeType,
    String caption = '',
  }) async {
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canSubmitInspection,
      'attach inspection evidence',
    );
    if (localFilePath.trim().isEmpty || mimeType.trim().isEmpty) {
      throw const DomainValidationException([
        'Evidence local file path and MIME type are required.',
      ]);
    }

    return _db.transaction(() async {
      final row = await _db.inspectionDao.getInspectionById(inspectionId);
      if (row == null) {
        throw const DomainValidationException(['Inspection record not found.']);
      }
      if (actor.role == UserRole.supplier) {
        RoleSecurityGuard.assertSupplierOwnership(actor, row.supplierId);
      } else if (row.facilityId != actor.facilityId) {
        throw const DomainValidationException([
          'Inspection record not found in your facility.',
        ]);
      }

      final now = DateTime.now().toUtc();
      final enqueued = await _db.syncOutboxDao.enqueueOperation(
        SyncOutboxTableCompanion.insert(
          eventId: eventId,
          aggregateType: 'inspection_evidence',
          aggregateId: inspectionId,
          operationType: 'attach_evidence',
          payloadJson: jsonEncode({
            'inspectionId': inspectionId,
            'localFilePath': localFilePath.trim(),
            'mimeType': mimeType.trim(),
          }),
          createdAt: now,
        ),
      );
      if (!enqueued) {
        throw DuplicateEventException(
          'Duplicate evidence attachment blocked for eventId $eventId.',
        );
      }

      final evId = IdGenerator.prefixedId('EVD');
      await _db.inspectionDao.insertEvidence(
        InspectionEvidenceTableCompanion.insert(
          id: evId,
          inspectionId: inspectionId,
          localFilePath: localFilePath.trim(),
          mimeType: mimeType.trim(),
          caption: Value(caption.trim()),
          capturedBy: actor.name,
          capturedAt: now,
          syncStatus: Value(SyncStatus.pendingCreate.key),
        ),
      );

      await _db.masterDataDao.insertAuditEvent(
        AuditEventsTableCompanion.insert(
          id: IdGenerator.prefixedId('AUD'),
          eventId: IdGenerator.newEventId(),
          occurredAt: now,
          actorUid: actor.id,
          actorName: actor.name,
          actorRole: actor.role.storageKey,
          facilityId: row.facilityId,
          supplierId: Value(row.supplierId),
          action: 'ATTACH_INSPECTION_EVIDENCE',
          entityType: 'Inspection',
          entityId: row.id,
          entityRef: row.inspectionRef,
          details:
              'Attached local evidence ($mimeType) to ${row.inspectionRef}.',
        ),
      );

      return InspectionEvidence(
        id: evId,
        inspectionId: inspectionId,
        localFilePath: localFilePath.trim(),
        mimeType: mimeType.trim(),
        caption: caption.trim(),
        capturedBy: actor.name,
        capturedAt: now,
        syncStatus: SyncStatus.pendingCreate,
      );
    });
  }

  @override
  Stream<List<QuarantineRecord>> watchQuarantineRecords(UserProfile actor) {
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canViewInternalQuarantine,
      'view internal quarantine records',
    );
    return _db.warehouseDao
        .watchQuarantineRecords(facilityId: actor.facilityId)
        .map((rows) => rows.map(_mapQuarantine).toList());
  }

  @override
  Future<QuarantineRecord> assignQuarantineZoneAndDisposition({
    required UserProfile actor,
    required String eventId,
    required String quarantineId,
    required String quarantineZoneCode,
    required String dispositionStatus,
  }) async {
    RoleSecurityGuard.assertPermission(
      actor,
      (p) =>
          p.canViewInternalQuarantine &&
          (p.canSubmitInspection ||
              p.canAssignPutaway ||
              p.canApproveAdjustments),
      'assign quarantine zone and disposition',
    );

    const allowedDispositions = {
      'Recommended',
      'Isolated',
      'ReturnedToSupplier',
      'Scrapped',
    };
    if (!allowedDispositions.contains(dispositionStatus)) {
      throw DomainValidationException([
        'Invalid quarantine disposition status: $dispositionStatus.',
      ]);
    }

    return _db.transaction(() async {
      final facilityRecords =
          await _db.warehouseDao
              .watchQuarantineRecords(facilityId: actor.facilityId)
              .first;

      final existing =
          facilityRecords.where((q) => q.id == quarantineId).firstOrNull;

      if (existing == null) {
        throw const DomainValidationException(['Quarantine record not found.']);
      }

      final locations = await _db.masterDataDao.watchStorageLocations().first;
      final validZone = locations.any(
        (loc) =>
            loc.code == quarantineZoneCode.trim() &&
            loc.zoneType == WarehouseZoneType.quarantine.name &&
            loc.isActive &&
            loc.facilityId == actor.facilityId,
      );
      if (!validZone) {
        throw DomainValidationException([
          'Quarantine zone "${quarantineZoneCode.trim()}" is not an active quarantine zone in ${actor.facilityId}.',
        ]);
      }

      final now = DateTime.now().toUtc();
      final enqueued = await _db.syncOutboxDao.enqueueOperation(
        SyncOutboxTableCompanion.insert(
          eventId: eventId,
          aggregateType: 'quarantine',
          aggregateId: quarantineId,
          operationType: 'assign_quarantine_zone',
          payloadJson: jsonEncode({
            'quarantineId': quarantineId,
            'quarantineZoneCode': quarantineZoneCode.trim(),
            'dispositionStatus': dispositionStatus,
          }),
          baseVersion: Value(existing.version),
          createdAt: now,
        ),
      );
      if (!enqueued) {
        throw DuplicateEventException(
          'Duplicate quarantine assignment blocked for eventId $eventId.',
        );
      }

      final updatedCount = await _db.inspectionDao.updateQuarantineDisposition(
        id: quarantineId,
        facilityId: actor.facilityId,
        expectedVersion: existing.version,
        dispositionStatus: dispositionStatus,
        quarantineZoneCode: quarantineZoneCode.trim(),
        nextVersion: existing.version + 1,
        syncStatus: SyncStatus.pendingUpdate.key,
      );

      if (updatedCount != 1) {
        throw const InvalidStateTransitionException(
          'Quarantine record was modified concurrently; please refresh and retry.',
        );
      }

      await _db.masterDataDao.insertAuditEvent(
        AuditEventsTableCompanion.insert(
          id: IdGenerator.prefixedId('AUD'),
          eventId: IdGenerator.newEventId(),
          occurredAt: now,
          actorUid: actor.id,
          actorName: actor.name,
          actorRole: actor.role.storageKey,
          facilityId: existing.facilityId,
          supplierId: Value(existing.supplierId),
          action: 'ASSIGN_QUARANTINE_ZONE',
          entityType: 'Quarantine',
          entityId: existing.id,
          entityRef: existing.shipmentRef,
          details:
              'Assigned ${existing.quantity} ${existing.unit} to ${quarantineZoneCode.trim()} ($dispositionStatus).',
        ),
      );

      final updatedRows =
          await _db.warehouseDao
              .watchQuarantineRecords(facilityId: actor.facilityId)
              .first;

      return _mapQuarantine(
        updatedRows.firstWhere((q) => q.id == quarantineId),
      );
    });
  }
}
