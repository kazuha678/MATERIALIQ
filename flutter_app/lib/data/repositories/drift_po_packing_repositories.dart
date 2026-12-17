import 'dart:convert';

import 'package:drift/drift.dart';

import '../../core/constants/app_roles.dart';
import '../../core/errors/app_exception.dart';
import '../../core/utils/id_generator.dart';
import '../../database/app_database.dart';
import '../../domain/models/domain_models.dart';
import '../../domain/repositories/repositories.dart';
import '../../domain/rules/materialiq_rules.dart';
import '../seed/stage2_seed_data.dart';

PackingInstruction _mapPackingInstruction(PackingInstructionRow r) {
  return PackingInstruction(
    id: r.id,
    code: r.code,
    materialId: r.materialId,
    title: r.title,
    revision: r.revision,
    effectiveDate: r.effectiveDate,
    steps: List<String>.from(jsonDecode(r.stepsJson) as List<dynamic>),
    requiredMaterials: List<String>.from(
      jsonDecode(r.requiredMaterialsJson) as List<dynamic>,
    ),
    handlingPrecautions: List<String>.from(
      jsonDecode(r.handlingPrecautionsJson) as List<dynamic>,
    ),
    stackingRestrictions: r.stackingRestrictions,
    transportRequirements: r.transportRequirements,
    documentRef: r.documentRef,
    photoCaption: r.photoCaption,
    isActive: r.isActive,
    version: r.version,
    updatedAt: r.updatedAt,
    syncStatus: SyncStatus.fromKey(r.syncStatus),
  );
}

PackingAcknowledgement _mapAcknowledgement(PackingAcknowledgementRow r) {
  return PackingAcknowledgement(
    id: r.id,
    eventId: r.eventId,
    instructionId: r.instructionId,
    poId: r.poId,
    supplierId: r.supplierId,
    acknowledgedBy: r.acknowledgedBy,
    acknowledgedAt: r.acknowledgedAt,
    revisionAcknowledged: r.revisionAcknowledged,
    notes: r.notes,
    syncStatus: SyncStatus.fromKey(r.syncStatus),
  );
}

PurchaseOrder _mapPurchaseOrder(PurchaseOrderRow r) {
  return PurchaseOrder(
    id: r.id,
    poNumber: r.poNumber,
    supplierId: r.supplierId,
    facilityId: r.facilityId,
    facilityName: r.facilityName,
    materialId: r.materialId,
    orderedQuantity: r.orderedQuantity,
    unit: r.unit,
    requiredByDate: r.requiredByDate,
    issuedDate: r.issuedDate,
    packingInstructionId: r.packingInstructionId,
    status: PurchaseOrderStatus.fromKey(r.status),
    isUrgent: r.isUrgent,
    version: r.version,
    updatedAt: r.updatedAt,
    syncStatus: SyncStatus.fromKey(r.syncStatus),
  );
}

class DriftPackingStandardsRepository implements PackingStandardsRepository {
  DriftPackingStandardsRepository(this._db);
  final AppDatabase _db;

  @override
  Future<void> seedIfEmpty() async {
    await _db.transaction(() async {
      final instrCount =
          await _db.packingStandardsDao.countPackingInstructions();
      if (instrCount == 0) {
        await _db.packingStandardsDao.seedPackingInstructions(
          Stage2SeedData.packingInstructionCompanions(),
        );
      }
      final poCount = await _db.purchaseOrderDao.countPurchaseOrders();
      final ackCount = await _db.packingStandardsDao.countAcknowledgements();
      if (poCount > 0 && ackCount == 0) {
        await _db.packingStandardsDao.seedAcknowledgements(
          Stage2SeedData.acknowledgementCompanions(),
        );
      }
    });
  }

  @override
  Stream<List<PackingInstruction>> watchPackingInstructions(
    UserProfile actor, {
    String? materialId,
    bool activeOnly = false,
  }) {
    final scopedSupplierId =
        actor.role == UserRole.supplier ? (actor.supplierId ?? '') : null;

    return _db.packingStandardsDao
        .watchPackingInstructions(
          materialId: materialId,
          scopedSupplierId: scopedSupplierId,
          activeOnly: activeOnly,
        )
        .map((rows) => rows.map(_mapPackingInstruction).toList());
  }

  @override
  Future<PackingInstruction?> getPackingInstructionById(
    UserProfile actor,
    String instructionId,
  ) async {
    if (actor.role == UserRole.supplier) {
      final scoped = await _db.packingStandardsDao.getPackingInstructionById(
        instructionId,
        scopedSupplierId: actor.supplierId ?? '',
      );
      if (scoped != null) {
        return _mapPackingInstruction(scoped);
      }
      final unscoped = await _db.packingStandardsDao.getPackingInstructionById(
        instructionId,
      );
      if (unscoped != null) {
        throw const SupplierScopeViolationException(
          'Supplier session cannot access packing instructions for foreign materials.',
        );
      }
      return null;
    }

    final row = await _db.packingStandardsDao.getPackingInstructionById(
      instructionId,
    );
    return row == null ? null : _mapPackingInstruction(row);
  }

  @override
  Future<PackingInstruction> upsertPackingInstruction({
    required UserProfile actor,
    required String eventId,
    required PackingInstruction instruction,
  }) async {
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canManageSuppliers,
      'create or update packing instruction',
    );

    final check = validatePackingInstructionInput(
      code: instruction.code,
      materialId: instruction.materialId,
      title: instruction.title,
      revision: instruction.revision,
      steps: instruction.steps,
      requiredMaterials: instruction.requiredMaterials,
      stackingRestrictions: instruction.stackingRestrictions,
      transportRequirements: instruction.transportRequirements,
    );
    if (!check.valid) {
      throw DomainValidationException(check.errors);
    }

    return _db.transaction(() async {
      final mat = await _db.purchaseOrderDao.getMaterialById(
        instruction.materialId,
      );
      if (mat == null) {
        throw const DomainValidationException([
          'Referenced material does not exist.',
        ]);
      }

      final existing = await _db.packingStandardsDao.getPackingInstructionById(
        instruction.id,
      );
      final nextVersion = existing != null ? existing.version + 1 : 1;
      final now = DateTime.now().toUtc();

      final payloadMap = {
        'id': instruction.id,
        'code': instruction.code.trim(),
        'materialId': instruction.materialId,
        'revision': instruction.revision.trim(),
        'isActive': instruction.isActive,
      };

      final enqueued = await _db.syncOutboxDao.enqueueOperation(
        SyncOutboxTableCompanion.insert(
          eventId: eventId,
          aggregateType: 'packing_instruction',
          aggregateId: instruction.id,
          operationType:
              existing == null
                  ? 'create_packing_instruction'
                  : 'update_packing_instruction',
          payloadJson: jsonEncode(payloadMap),
          baseVersion: Value(existing?.version ?? 1),
          createdAt: now,
        ),
      );
      if (!enqueued) {
        throw DuplicateEventException(
          'Duplicate packing instruction operation blocked for eventId $eventId.',
        );
      }

      final syncStatus =
          existing == null
              ? SyncStatus.pendingCreate
              : SyncStatus.pendingUpdate;

      await _db.packingStandardsDao.upsertPackingInstruction(
        PackingInstructionsTableCompanion.insert(
          id: instruction.id,
          code: instruction.code.trim(),
          materialId: instruction.materialId,
          title: instruction.title.trim(),
          revision: instruction.revision.trim(),
          effectiveDate: instruction.effectiveDate,
          stepsJson: jsonEncode(instruction.steps),
          requiredMaterialsJson: jsonEncode(instruction.requiredMaterials),
          handlingPrecautionsJson: jsonEncode(instruction.handlingPrecautions),
          stackingRestrictions: instruction.stackingRestrictions.trim(),
          transportRequirements: instruction.transportRequirements.trim(),
          documentRef: instruction.documentRef.trim(),
          photoCaption: instruction.photoCaption.trim(),
          isActive: Value(instruction.isActive),
          version: Value(nextVersion),
          updatedAt: now,
          syncStatus: Value(syncStatus.key),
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
          facilityId: actor.facilityId,
          supplierId: Value(mat.supplierId),
          action:
              existing == null
                  ? 'CREATE_PACKING_STANDARD'
                  : 'UPDATE_PACKING_STANDARD',
          entityType: 'PackingInstruction',
          entityId: instruction.id,
          entityRef:
              '${instruction.code.trim()} (${instruction.revision.trim()})',
          details:
              '${existing == null ? "Created" : "Updated"} packing standard for ${mat.materialCode}.',
        ),
      );

      final saved = await _db.packingStandardsDao.getPackingInstructionById(
        instruction.id,
      );
      return _mapPackingInstruction(saved!);
    });
  }

  @override
  Stream<List<PackingAcknowledgement>> watchAcknowledgements(
    UserProfile actor, {
    String? poId,
    String? instructionId,
  }) {
    final scopedSupplierId =
        actor.role == UserRole.supplier ? (actor.supplierId ?? '') : null;

    return _db.packingStandardsDao
        .watchAcknowledgements(
          poId: poId,
          instructionId: instructionId,
          scopedSupplierId: scopedSupplierId,
        )
        .map((rows) => rows.map(_mapAcknowledgement).toList());
  }

  @override
  Future<PackingAcknowledgement> acknowledgePackingInstruction({
    required UserProfile actor,
    required String eventId,
    required String poId,
    required String instructionId,
    String notes = '',
  }) async {
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canAcknowledgePacking,
      'acknowledge packing instruction',
    );

    return _db.transaction(() async {
      final poRow = await _db.purchaseOrderDao.getPurchaseOrderById(
        poId,
        scopedSupplierId: actor.supplierId ?? '',
      );
      if (poRow == null) {
        final unscopedPoRow = await _db.purchaseOrderDao.getPurchaseOrderById(
          poId,
        );
        if (unscopedPoRow != null) {
          RoleSecurityGuard.assertSupplierOwnership(
            actor,
            unscopedPoRow.supplierId,
          );
        }
        throw const DomainValidationException(['Purchase order not found.']);
      }
      RoleSecurityGuard.assertSupplierOwnership(actor, poRow.supplierId);

      final instrRow = await _db.packingStandardsDao.getPackingInstructionById(
        instructionId,
      );
      if (instrRow == null) {
        throw const DomainValidationException([
          'Packing instruction not found.',
        ]);
      }

      final po = _mapPurchaseOrder(poRow);
      final instr = _mapPackingInstruction(instrRow);
      final check = validatePackingAcknowledgement(
        purchaseOrder: po,
        instruction: instr,
        acknowledgedBy: actor.name,
      );
      if (!check.valid) {
        throw DomainValidationException(check.errors);
      }

      final dupEvent = await _db.packingStandardsDao
          .getAcknowledgementByEventId(eventId);
      if (dupEvent != null) {
        throw DuplicateEventException(
          'Duplicate packing acknowledgement blocked for eventId $eventId.',
        );
      }

      final existingRevisionAck = await _db.packingStandardsDao
          .getAcknowledgementForPoRevision(
            poId: po.id,
            instructionId: instr.id,
            revision: instr.revision,
          );
      if (existingRevisionAck != null) {
        throw DomainValidationException([
          'Packing instruction ${instr.code} (${instr.revision}) is already acknowledged for PO ${po.poNumber}.',
        ]);
      }

      final now = DateTime.now().toUtc();
      final ackId = IdGenerator.prefixedId('ACK');

      final enqueued = await _db.syncOutboxDao.enqueueOperation(
        SyncOutboxTableCompanion.insert(
          eventId: eventId,
          aggregateType: 'packing_acknowledgement',
          aggregateId: ackId,
          operationType: 'acknowledge_packing',
          payloadJson: jsonEncode({
            'id': ackId,
            'poId': po.id,
            'instructionId': instr.id,
            'supplierId': po.supplierId,
            'revisionAcknowledged': instr.revision,
            'acknowledgedBy': actor.name,
          }),
          baseVersion: Value(po.version),
          createdAt: now,
        ),
      );
      if (!enqueued) {
        throw DuplicateEventException(
          'Duplicate packing acknowledgement blocked for eventId $eventId.',
        );
      }

      await _db.packingStandardsDao.insertAcknowledgement(
        PackingAcknowledgementsTableCompanion.insert(
          id: ackId,
          eventId: eventId,
          instructionId: instr.id,
          poId: po.id,
          supplierId: po.supplierId,
          acknowledgedBy: actor.name,
          acknowledgedAt: now,
          revisionAcknowledged: instr.revision,
          notes: Value(notes.trim()),
          syncStatus: Value(SyncStatus.pendingCreate.key),
        ),
      );

      if (po.status == PurchaseOrderStatus.open) {
        assertValidPoStatusTransition(
          po.status,
          PurchaseOrderStatus.packingAcknowledged,
        );
        final updatedCount = await _db.purchaseOrderDao
            .updatePurchaseOrderStatus(
              id: po.id,
              facilityId: po.facilityId,
              status: PurchaseOrderStatus.packingAcknowledged.name,
              nextVersion: po.version + 1,
              updatedAt: now,
              syncStatus: SyncStatus.pendingUpdate.key,
            );
        if (updatedCount != 1) {
          throw const DomainValidationException([
            'Purchase order not found in your facility.',
          ]);
        }
      }

      await _db.masterDataDao.insertAuditEvent(
        AuditEventsTableCompanion.insert(
          id: IdGenerator.prefixedId('AUD'),
          eventId: IdGenerator.newEventId(),
          occurredAt: now,
          actorUid: actor.id,
          actorName: actor.name,
          actorRole: actor.role.storageKey,
          facilityId: po.facilityId,
          supplierId: Value(po.supplierId),
          action: 'ACKNOWLEDGE_PACKING',
          entityType: 'PackingInstruction',
          entityId: instr.id,
          entityRef: '${instr.code} (${instr.revision})',
          details:
              'Supplier acknowledged packing standard ${instr.code} for ${po.poNumber}.',
        ),
      );

      final saved = await _db.packingStandardsDao.getAcknowledgementByEventId(
        eventId,
      );
      return _mapAcknowledgement(saved!);
    });
  }
}

class DriftPurchaseOrderRepository implements PurchaseOrderRepository {
  DriftPurchaseOrderRepository(this._db);
  final AppDatabase _db;

  @override
  Future<void> seedIfEmpty() async {
    await _db.transaction(() async {
      final instrCount =
          await _db.packingStandardsDao.countPackingInstructions();
      if (instrCount == 0) {
        await _db.packingStandardsDao.seedPackingInstructions(
          Stage2SeedData.packingInstructionCompanions(),
        );
      }
      final poCount = await _db.purchaseOrderDao.countPurchaseOrders();
      if (poCount == 0) {
        await _db.purchaseOrderDao.seedPurchaseOrders(
          Stage2SeedData.purchaseOrderCompanions(),
        );
      }
      final ackCount = await _db.packingStandardsDao.countAcknowledgements();
      if (ackCount == 0) {
        await _db.packingStandardsDao.seedAcknowledgements(
          Stage2SeedData.acknowledgementCompanions(),
        );
      }
    });
  }

  @override
  Stream<List<PurchaseOrder>> watchPurchaseOrders(
    UserProfile actor, {
    PurchaseOrderStatus? status,
    bool urgentOnly = false,
  }) {
    final isSupplier = actor.role == UserRole.supplier;
    final scopedSupplierId = isSupplier ? (actor.supplierId ?? '') : null;
    final facilityId = isSupplier ? null : actor.facilityId;

    return _db.purchaseOrderDao
        .watchPurchaseOrders(
          scopedSupplierId: scopedSupplierId,
          facilityId: facilityId,
          status: status?.name,
          urgentOnly: urgentOnly,
        )
        .map((rows) => rows.map(_mapPurchaseOrder).toList());
  }

  @override
  Future<PurchaseOrder?> getPurchaseOrderById(
    UserProfile actor,
    String poId,
  ) async {
    final isSupplier = actor.role == UserRole.supplier;
    final row = await _db.purchaseOrderDao.getPurchaseOrderById(
      poId,
      scopedSupplierId: isSupplier ? actor.supplierId ?? '' : null,
      facilityId: isSupplier ? null : actor.facilityId,
    );
    if (row == null) {
      if (isSupplier) {
        final unscopedRow = await _db.purchaseOrderDao.getPurchaseOrderById(
          poId,
        );
        if (unscopedRow != null) {
          RoleSecurityGuard.assertSupplierOwnership(
            actor,
            unscopedRow.supplierId,
          );
        }
      }
      return null;
    }
    if (isSupplier) {
      RoleSecurityGuard.assertSupplierOwnership(actor, row.supplierId);
    }
    return _mapPurchaseOrder(row);
  }

  @override
  Future<PurchaseOrder> createPurchaseOrder({
    required UserProfile actor,
    required String eventId,
    required PurchaseOrder purchaseOrder,
  }) async {
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canManageSuppliers,
      'create purchase order',
    );

    final check = validatePurchaseOrderInput(
      poNumber: purchaseOrder.poNumber,
      supplierId: purchaseOrder.supplierId,
      facilityId: purchaseOrder.facilityId,
      materialId: purchaseOrder.materialId,
      orderedQuantity: purchaseOrder.orderedQuantity,
      unit: purchaseOrder.unit,
      issuedDate: purchaseOrder.issuedDate,
      requiredByDate: purchaseOrder.requiredByDate,
      packingInstructionId: purchaseOrder.packingInstructionId,
    );
    if (!check.valid) {
      throw DomainValidationException(check.errors);
    }

    return _db.transaction(() async {
      final dupNumber = await _db.purchaseOrderDao.getPurchaseOrderByNumber(
        purchaseOrder.poNumber.trim(),
      );
      if (dupNumber != null) {
        throw DomainValidationException([
          'Purchase order number ${purchaseOrder.poNumber.trim()} already exists.',
        ]);
      }

      final supplierOk = await _db.purchaseOrderDao.supplierExists(
        purchaseOrder.supplierId,
      );
      if (!supplierOk) {
        throw const DomainValidationException([
          'Referenced supplier does not exist.',
        ]);
      }

      final material = await _db.purchaseOrderDao.getMaterialById(
        purchaseOrder.materialId,
      );
      if (material == null) {
        throw const DomainValidationException([
          'Referenced material does not exist.',
        ]);
      }
      if (material.supplierId != purchaseOrder.supplierId) {
        throw const DomainValidationException([
          'Selected material is not assigned to the selected supplier.',
        ]);
      }

      final instr = await _db.packingStandardsDao.getPackingInstructionById(
        purchaseOrder.packingInstructionId,
      );
      if (instr == null || !instr.isActive) {
        throw const DomainValidationException([
          'Active packing instruction does not exist.',
        ]);
      }

      final now = DateTime.now().toUtc();
      final enqueued = await _db.syncOutboxDao.enqueueOperation(
        SyncOutboxTableCompanion.insert(
          eventId: eventId,
          aggregateType: 'purchase_order',
          aggregateId: purchaseOrder.id,
          operationType: 'create_purchase_order',
          payloadJson: jsonEncode({
            'id': purchaseOrder.id,
            'poNumber': purchaseOrder.poNumber.trim(),
            'supplierId': purchaseOrder.supplierId,
            'materialId': purchaseOrder.materialId,
            'orderedQuantity': purchaseOrder.orderedQuantity,
            'packingInstructionId': purchaseOrder.packingInstructionId,
          }),
          createdAt: now,
        ),
      );
      if (!enqueued) {
        throw DuplicateEventException(
          'Duplicate purchase order creation blocked for eventId $eventId.',
        );
      }

      await _db.purchaseOrderDao.insertPurchaseOrder(
        PurchaseOrdersTableCompanion.insert(
          id: purchaseOrder.id,
          poNumber: purchaseOrder.poNumber.trim(),
          supplierId: purchaseOrder.supplierId,
          facilityId: purchaseOrder.facilityId.trim(),
          facilityName: purchaseOrder.facilityName.trim(),
          materialId: purchaseOrder.materialId,
          orderedQuantity: purchaseOrder.orderedQuantity,
          unit: purchaseOrder.unit.trim(),
          requiredByDate: purchaseOrder.requiredByDate,
          issuedDate: purchaseOrder.issuedDate,
          packingInstructionId: purchaseOrder.packingInstructionId,
          status: Value(PurchaseOrderStatus.open.name),
          isUrgent: Value(purchaseOrder.isUrgent),
          version: const Value(1),
          updatedAt: now,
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
          facilityId: purchaseOrder.facilityId,
          supplierId: Value(purchaseOrder.supplierId),
          action: 'CREATE_PURCHASE_ORDER',
          entityType: 'PurchaseOrder',
          entityId: purchaseOrder.id,
          entityRef: purchaseOrder.poNumber.trim(),
          details:
              'Issued ${purchaseOrder.poNumber.trim()} for ${purchaseOrder.orderedQuantity} ${purchaseOrder.unit}.',
        ),
      );

      final saved = await _db.purchaseOrderDao.getPurchaseOrderById(
        purchaseOrder.id,
        facilityId: purchaseOrder.facilityId,
      );
      return _mapPurchaseOrder(saved!);
    });
  }

  @override
  Future<PurchaseOrder> updatePurchaseOrderStatus({
    required UserProfile actor,
    required String eventId,
    required String poId,
    required PurchaseOrderStatus nextStatus,
  }) async {
    RoleSecurityGuard.assertEmployee(actor, 'update purchase order status');
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canManageSuppliers || p.canRecordArrival,
      'update purchase order status',
    );

    return _db.transaction(() async {
      final existing = await _db.purchaseOrderDao.getPurchaseOrderById(
        poId,
        facilityId: actor.facilityId,
      );
      if (existing == null) {
        throw const DomainValidationException(['Purchase order not found.']);
      }

      final currentStatus = PurchaseOrderStatus.fromKey(existing.status);
      assertValidPoStatusTransition(currentStatus, nextStatus);

      final now = DateTime.now().toUtc();
      final enqueued = await _db.syncOutboxDao.enqueueOperation(
        SyncOutboxTableCompanion.insert(
          eventId: eventId,
          aggregateType: 'purchase_order',
          aggregateId: poId,
          operationType: 'update_po_status',
          payloadJson: jsonEncode({
            'id': poId,
            'fromStatus': currentStatus.name,
            'toStatus': nextStatus.name,
          }),
          baseVersion: Value(existing.version),
          createdAt: now,
        ),
      );
      if (!enqueued) {
        throw DuplicateEventException(
          'Duplicate purchase order status update blocked for eventId $eventId.',
        );
      }

      final updatedCount = await _db.purchaseOrderDao.updatePurchaseOrderStatus(
        id: poId,
        facilityId: existing.facilityId,
        status: nextStatus.name,
        nextVersion: existing.version + 1,
        updatedAt: now,
        syncStatus: SyncStatus.pendingUpdate.key,
      );
      if (updatedCount != 1) {
        throw const DomainValidationException([
          'Purchase order not found in your facility.',
        ]);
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
          action: 'UPDATE_PO_STATUS',
          entityType: 'PurchaseOrder',
          entityId: existing.id,
          entityRef: existing.poNumber,
          details:
              'Transitioned ${existing.poNumber} from ${currentStatus.label} to ${nextStatus.label}.',
        ),
      );

      final updated = await _db.purchaseOrderDao.getPurchaseOrderById(
        poId,
        facilityId: existing.facilityId,
      );
      return _mapPurchaseOrder(updated!);
    });
  }
}
