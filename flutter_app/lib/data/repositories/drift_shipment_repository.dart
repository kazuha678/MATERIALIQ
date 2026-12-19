import 'dart:convert';

import 'package:drift/drift.dart';

import '../../core/constants/app_roles.dart';
import '../../core/errors/app_exception.dart';
import '../../core/utils/id_generator.dart';
import '../../database/app_database.dart';
import '../../domain/models/domain_models.dart';
import '../../domain/repositories/repositories.dart';
import '../../domain/rules/materialiq_rules.dart';
import '../../services/remote/erp_tat_gateways.dart';
import '../seed/stage3_seed_data.dart';
import 'drift_po_packing_repositories.dart';

ShipmentCheckpoint _mapCheckpoint(ShipmentCheckpointRow r) {
  return ShipmentCheckpoint(
    eventId: r.eventId,
    shipmentId: r.shipmentId,
    supplierId: r.supplierId,
    stage: ShipmentStage.fromKey(r.stage),
    occurredAt: r.occurredAt,
    actorName: r.actorName,
    note: r.note,
    isDelayEvent: r.isDelayEvent,
  );
}

Shipment _mapShipment(
  ShipmentRow r, {
  List<ShipmentCheckpoint> checkpoints = const [],
}) {
  return Shipment(
    id: r.id,
    shipmentRef: r.shipmentRef,
    poId: r.poId,
    poNumber: r.poNumber,
    supplierId: r.supplierId,
    facilityId: r.facilityId,
    destinationFacility: r.destinationFacility,
    stage: ShipmentStage.fromKey(r.stage),
    dispatchDate: r.dispatchDate,
    expectedDeliveryDate: r.expectedDeliveryDate,
    actualArrivalDate: r.actualArrivalDate,
    carrierName: r.carrierName,
    vehicleNumber: r.vehicleNumber,
    driverName: r.driverName,
    driverPhone: r.driverPhone,
    dockBay: r.dockBay,
    proofOfDeliveryRef: r.proofOfDeliveryRef,
    proofOfDeliveryNote: r.proofOfDeliveryNote,
    isDelayed: r.isDelayed,
    delayReason: r.delayReason,
    materialId: r.materialId,
    expectedQuantity: r.expectedQuantity,
    dispatchedQuantity: r.dispatchedQuantity,
    acceptedQuantity: r.acceptedQuantity,
    rejectedQuantity: r.rejectedQuantity,
    unit: r.unit,
    packageCount: r.packageCount,
    qrIdentifier: r.qrIdentifier,
    checkpoints: checkpoints,
    updatedAt: r.updatedAt,
    version: r.version,
    syncStatus: SyncStatus.fromKey(r.syncStatus),
  );
}

VehicleArrivalRecord _mapVehicleArrival(VehicleArrivalRow r) {
  return VehicleArrivalRecord(
    id: r.id,
    shipmentId: r.shipmentId,
    poId: r.poId,
    supplierId: r.supplierId,
    facilityId: r.facilityId,
    vehicleNumber: r.vehicleNumber,
    driverName: r.driverName,
    driverPhone: r.driverPhone,
    dockBay: r.dockBay,
    gateInAt: r.gateInAt,
    verificationStartedAt: r.verificationStartedAt,
    verificationCompletedAt: r.verificationCompletedAt,
    gateExitAt: r.gateExitAt,
    turnaroundMinutes: r.turnaroundMinutes,
    podRef: r.podRef,
    notes: r.notes,
    recordedBy: r.recordedBy,
    updatedAt: r.updatedAt,
    version: r.version,
    syncStatus: SyncStatus.fromKey(r.syncStatus),
  );
}

class DriftShipmentRepository implements ShipmentRepository {
  DriftShipmentRepository(this._db, {TatTelemetryGateway? tatGateway})
    : _tatGateway = tatGateway ?? MockTatTelemetryGateway();

  final AppDatabase _db;
  final TatTelemetryGateway _tatGateway;

  @override
  Future<void> seedIfEmpty() async {
    await DriftPurchaseOrderRepository(_db).seedIfEmpty();
    await _db.transaction(() async {
      final count = await _db.shipmentDao.countShipments();
      if (count > 0) return;

      await _db.shipmentDao.seedShipments(
        shipments: Stage3SeedData.shipmentCompanions(),
        checkpoints: Stage3SeedData.checkpointCompanions(),
        vehicleArrivals: Stage3SeedData.vehicleArrivalCompanions(),
      );
    });
  }

  Future<List<Shipment>> _attachCheckpoints(List<ShipmentRow> rows) async {
    final result = <Shipment>[];
    for (final row in rows) {
      final cps = await _db.shipmentDao.getCheckpointsForShipment(row.id);
      result.add(
        _mapShipment(row, checkpoints: cps.map(_mapCheckpoint).toList()),
      );
    }
    return result;
  }

  @override
  Stream<List<Shipment>> watchShipments(UserProfile actor) {
    final isSupplier = actor.role == UserRole.supplier;

    return _db.shipmentDao
        .watchShipments(
          scopedSupplierId: isSupplier ? (actor.supplierId ?? '') : null,
          facilityId: isSupplier ? null : actor.facilityId,
        )
        .asyncMap(_attachCheckpoints);
  }

  @override
  Stream<List<Shipment>> watchShipmentsForPo(UserProfile actor, String poId) {
    final isSupplier = actor.role == UserRole.supplier;

    return _db.shipmentDao
        .watchShipments(
          scopedSupplierId: isSupplier ? (actor.supplierId ?? '') : null,
          facilityId: isSupplier ? null : actor.facilityId,
          poId: poId,
        )
        .asyncMap(_attachCheckpoints);
  }

  @override
  Future<Shipment?> getShipmentById(
    UserProfile actor,
    String shipmentId,
  ) async {
    final isSupplier = actor.role == UserRole.supplier;
    final row = await _db.shipmentDao.getShipmentById(
      shipmentId,
      scopedSupplierId: isSupplier ? (actor.supplierId ?? '') : null,
      facilityId: isSupplier ? null : actor.facilityId,
    );
    if (row == null) {
      if (isSupplier) {
        final unscopedRow = await _db.shipmentDao.getShipmentById(shipmentId);
        if (unscopedRow != null) {
          RoleSecurityGuard.assertSupplierOwnership(actor, unscopedRow.supplierId);
        }
      }
      return null;
    }
    final cps = await _db.shipmentDao.getCheckpointsForShipment(row.id);
    return _mapShipment(row, checkpoints: cps.map(_mapCheckpoint).toList());
  }

  @override
  Future<Shipment?> lookupByQrCode(UserProfile actor, String qrCode) async {
    final isSupplier = actor.role == UserRole.supplier;
    final row = await _db.shipmentDao.getShipmentByQrCode(
      qrCode.trim(),
      scopedSupplierId: isSupplier ? (actor.supplierId ?? '') : null,
      facilityId: isSupplier ? null : actor.facilityId,
    );
    if (row == null) {
      if (isSupplier) {
        final unscopedRow = await _db.shipmentDao.getShipmentByQrCode(qrCode.trim());
        if (unscopedRow != null) {
          RoleSecurityGuard.assertSupplierOwnership(actor, unscopedRow.supplierId);
        }
      }
      return null;
    }
    final cps = await _db.shipmentDao.getCheckpointsForShipment(row.id);
    return _mapShipment(row, checkpoints: cps.map(_mapCheckpoint).toList());
  }

  @override
  Future<Shipment> createShipment({
    required UserProfile actor,
    required String eventId,
    required Shipment shipment,
  }) async {
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canSubmitSupplierDispatch || p.canManageSuppliers,
      'create shipment',
    );
    RoleSecurityGuard.assertSupplierOwnership(actor, shipment.supplierId);

    return _db.transaction(() async {
      final isSupplier = actor.role == UserRole.supplier;
      final poRow = await _db.purchaseOrderDao.getPurchaseOrderById(
        shipment.poId,
        scopedSupplierId: isSupplier ? actor.supplierId ?? '' : null,
        facilityId: isSupplier ? null : actor.facilityId,
      );
      if (poRow == null) {
        throw const DomainValidationException([
          'Referenced purchase order does not exist.',
        ]);
      }
      RoleSecurityGuard.assertSupplierOwnership(actor, poRow.supplierId);

      if (shipment.supplierId != poRow.supplierId) {
        throw const DomainValidationException([
          'Shipment supplierId does not match the purchase order supplier.',
        ]);
      }
      if (shipment.materialId != poRow.materialId) {
        throw const DomainValidationException([
          'Shipment materialId does not match the purchase order material.',
        ]);
      }

      final dupRef = await _db.shipmentDao.getShipmentByRef(
        shipment.shipmentRef.trim(),
      );
      if (dupRef != null) {
        throw DomainValidationException([
          'Duplicate shipment reference ${shipment.shipmentRef.trim()} is not allowed.',
        ]);
      }
      final dupQr = await _db.shipmentDao.getShipmentByQrCode(
        shipment.qrIdentifier.trim(),
      );
      if (dupQr != null) {
        throw DomainValidationException([
          'Duplicate QR identifier ${shipment.qrIdentifier.trim()} is already assigned.',
        ]);
      }

      final existingForPo = await _db.shipmentDao.getShipmentsForPo(poRow.id);
      final alreadyDispatched = existingForPo
          .where((s) => s.stage != ShipmentStage.rejected.name)
          .fold<int>(0, (sum, s) => sum + s.dispatchedQuantity);

      final poDomain = PurchaseOrder(
        id: poRow.id,
        poNumber: poRow.poNumber,
        supplierId: poRow.supplierId,
        facilityId: poRow.facilityId,
        facilityName: poRow.facilityName,
        materialId: poRow.materialId,
        orderedQuantity: poRow.orderedQuantity,
        unit: poRow.unit,
        requiredByDate: poRow.requiredByDate,
        issuedDate: poRow.issuedDate,
        packingInstructionId: poRow.packingInstructionId,
        status: PurchaseOrderStatus.fromKey(poRow.status),
        isUrgent: poRow.isUrgent,
        updatedAt: poRow.updatedAt,
        version: poRow.version,
      );

      final check = validateCreateShipmentForPo(
        purchaseOrder: poDomain,
        dispatchedQuantity: shipment.dispatchedQuantity,
        alreadyDispatchedForPo: alreadyDispatched,
        packageCount: shipment.packageCount,
        carrierName: shipment.carrierName,
        vehicleNumber: shipment.vehicleNumber,
        driverName: shipment.driverName,
        driverPhone: shipment.driverPhone,
        dispatchDate: shipment.dispatchDate,
        expectedDeliveryDate: shipment.expectedDeliveryDate,
        qrIdentifier: shipment.qrIdentifier,
      );
      if (!check.valid) {
        throw DomainValidationException(check.errors);
      }

      final now = DateTime.now().toUtc();
      final enqueued = await _db.syncOutboxDao.enqueueOperation(
        SyncOutboxTableCompanion.insert(
          eventId: eventId,
          aggregateType: 'shipment',
          aggregateId: shipment.id,
          operationType: 'create_shipment',
          payloadJson: jsonEncode({
            'id': shipment.id,
            'shipmentRef': shipment.shipmentRef.trim(),
            'poId': poRow.id,
            'supplierId': shipment.supplierId,
            'dispatchedQuantity': shipment.dispatchedQuantity,
            'vehicleNumber': shipment.vehicleNumber.trim(),
          }),
          createdAt: now,
        ),
      );
      if (!enqueued) {
        throw DuplicateEventException(
          'Duplicate shipment creation blocked for eventId $eventId.',
        );
      }

      await _db.shipmentDao.insertShipment(
        ShipmentsTableCompanion.insert(
          id: shipment.id,
          shipmentRef: shipment.shipmentRef.trim(),
          poId: poRow.id,
          poNumber: poRow.poNumber,
          supplierId: shipment.supplierId,
          facilityId: shipment.facilityId,
          destinationFacility: shipment.destinationFacility,
          stage: Value(shipment.stage.name),
          dispatchDate: shipment.dispatchDate,
          expectedDeliveryDate: shipment.expectedDeliveryDate,
          carrierName: shipment.carrierName.trim(),
          vehicleNumber: shipment.vehicleNumber.trim(),
          driverName: shipment.driverName.trim(),
          driverPhone: shipment.driverPhone.trim(),
          materialId: shipment.materialId,
          expectedQuantity: shipment.expectedQuantity,
          dispatchedQuantity: shipment.dispatchedQuantity,
          unit: shipment.unit,
          packageCount: shipment.packageCount,
          qrIdentifier: shipment.qrIdentifier.trim(),
          version: const Value(1),
          updatedAt: now,
          syncStatus: Value(SyncStatus.pendingCreate.key),
        ),
      );

      await _db.shipmentDao.insertCheckpoint(
        ShipmentCheckpointsTableCompanion.insert(
          eventId: '${eventId}_CHK',
          shipmentId: shipment.id,
          supplierId: shipment.supplierId,
          stage: shipment.stage.name,
          occurredAt: now,
          actorName: actor.name,
          note:
              'Dispatched ${shipment.dispatchedQuantity} ${shipment.unit} against ${poRow.poNumber}.',
        ),
      );

      if (poDomain.status == PurchaseOrderStatus.packingAcknowledged) {
        assertValidPoStatusTransition(
          poDomain.status,
          PurchaseOrderStatus.dispatched,
        );
        final updatedCount = await _db.purchaseOrderDao
            .updatePurchaseOrderStatus(
              id: poRow.id,
              facilityId: poRow.facilityId,
              status: PurchaseOrderStatus.dispatched.name,
              nextVersion: poRow.version + 1,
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
          facilityId: shipment.facilityId,
          supplierId: Value(shipment.supplierId),
          action: 'CREATE_SHIPMENT',
          entityType: 'Shipment',
          entityId: shipment.id,
          entityRef: shipment.shipmentRef.trim(),
          details:
              'Created shipment ${shipment.shipmentRef.trim()} for ${poRow.poNumber} (${shipment.dispatchedQuantity} ${shipment.unit}).',
        ),
      );

      final saved = await _db.shipmentDao.getShipmentById(
        shipment.id,
        facilityId: shipment.facilityId,
      );
      final cps = await _db.shipmentDao.getCheckpointsForShipment(shipment.id);
      return _mapShipment(
        saved!,
        checkpoints: cps.map(_mapCheckpoint).toList(),
      );
    });
  }

  @override
  Future<Shipment> advanceShipmentStage({
    required UserProfile actor,
    required String eventId,
    required String shipmentId,
    required ShipmentStage nextStage,
    required String note,
  }) async {
    RoleSecurityGuard.assertPermission(
      actor,
      (p) =>
          p.canRecordArrival ||
          p.canSubmitInspection ||
          p.canSubmitSupplierDispatch ||
          p.canManageSuppliers,
      'advance shipment stage',
    );

    return _db.transaction(() async {
      final isSupplier = actor.role == UserRole.supplier;
      final row = await _db.shipmentDao.getShipmentById(
        shipmentId,
        scopedSupplierId: isSupplier ? actor.supplierId ?? '' : null,
        facilityId: isSupplier ? null : actor.facilityId,
      );
      if (row == null) {
        throw const DomainValidationException([
          'Shipment not found in your facility.',
        ]);
      }

      final currentStage = ShipmentStage.fromKey(row.stage);
      assertValidStageTransition(currentStage, nextStage);

      final now = DateTime.now().toUtc();
      final enqueued = await _db.syncOutboxDao.enqueueOperation(
        SyncOutboxTableCompanion.insert(
          eventId: eventId,
          aggregateType: 'shipment',
          aggregateId: shipmentId,
          operationType: 'advance_shipment_stage',
          payloadJson: jsonEncode({
            'shipmentId': shipmentId,
            'fromStage': currentStage.name,
            'toStage': nextStage.name,
            'note': note.trim(),
          }),
          baseVersion: Value(row.version),
          createdAt: now,
        ),
      );
      if (!enqueued) {
        throw DuplicateEventException(
          'Duplicate stage transition blocked for eventId $eventId.',
        );
      }

      final updatedCount = await _db.shipmentDao.updateShipment(
        shipmentId,
        facilityId: row.facilityId,
        expectedVersion: row.version,
        companion: ShipmentsTableCompanion(
          stage: Value(nextStage.name),
          version: Value(row.version + 1),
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
          eventId: '${eventId}_CHK',
          shipmentId: shipmentId,
          supplierId: row.supplierId,
          stage: nextStage.name,
          occurredAt: now,
          actorName: actor.name,
          note:
              note.trim().isEmpty
                  ? 'Stage updated to ${nextStage.label}'
                  : note.trim(),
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
          action: 'ADVANCE_SHIPMENT_STAGE',
          entityType: 'Shipment',
          entityId: row.id,
          entityRef: row.shipmentRef,
          details:
              'Transitioned ${row.shipmentRef} from ${currentStage.label} to ${nextStage.label}.',
        ),
      );

      final updated = await _db.shipmentDao.getShipmentById(
        shipmentId,
        facilityId: row.facilityId,
      );
      final cps = await _db.shipmentDao.getCheckpointsForShipment(shipmentId);
      return _mapShipment(
        updated!,
        checkpoints: cps.map(_mapCheckpoint).toList(),
      );
    });
  }

  @override
  Future<Shipment> recordShipmentCheckpoint({
    required UserProfile actor,
    required String eventId,
    required String shipmentId,
    required String note,
  }) async {
    RoleSecurityGuard.assertPermission(
      actor,
      (p) =>
          p.canRecordArrival ||
          p.canSubmitInspection ||
          p.canSubmitSupplierDispatch ||
          p.canManageSuppliers,
      'record shipment checkpoint',
    );

    if (note.trim().isEmpty) {
      throw const DomainValidationException(['Checkpoint note is required.']);
    }

    return _db.transaction(() async {
      final isSupplier = actor.role == UserRole.supplier;
      final row = await _db.shipmentDao.getShipmentById(
        shipmentId,
        scopedSupplierId: isSupplier ? actor.supplierId ?? '' : null,
        facilityId: isSupplier ? null : actor.facilityId,
      );
      if (row == null) {
        throw const DomainValidationException([
          'Shipment not found in your facility.',
        ]);
      }

      final currentStage = ShipmentStage.fromKey(row.stage);
      if (currentStage == ShipmentStage.closed) {
        throw const DomainValidationException([
          'Cannot record a checkpoint on a closed shipment.',
        ]);
      }

      final now = DateTime.now().toUtc();
      final enqueued = await _db.syncOutboxDao.enqueueOperation(
        SyncOutboxTableCompanion.insert(
          eventId: eventId,
          aggregateType: 'shipment',
          aggregateId: shipmentId,
          operationType: 'record_shipment_checkpoint',
          payloadJson: jsonEncode({
            'shipmentId': shipmentId,
            'stage': currentStage.name,
            'note': note.trim(),
            'occurredAt': now.toIso8601String(),
          }),
          baseVersion: Value(row.version),
          createdAt: now,
        ),
      );
      if (!enqueued) {
        throw DuplicateEventException(
          'Duplicate checkpoint blocked for eventId $eventId.',
        );
      }

      final updatedCount = await _db.shipmentDao.updateShipment(
        shipmentId,
        facilityId: row.facilityId,
        expectedVersion: row.version,
        companion: ShipmentsTableCompanion(
          version: Value(row.version + 1),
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
          eventId: '${eventId}_CHK',
          shipmentId: shipmentId,
          supplierId: row.supplierId,
          stage: currentStage.name,
          occurredAt: now,
          actorName: actor.name,
          note: note.trim(),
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
          action: 'RECORD_SHIPMENT_CHECKPOINT',
          entityType: 'Shipment',
          entityId: row.id,
          entityRef: row.shipmentRef,
          details: 'Recorded checkpoint for ${row.shipmentRef}: ${note.trim()}',
        ),
      );

      final updated = await _db.shipmentDao.getShipmentById(
        shipmentId,
        facilityId: row.facilityId,
      );
      final cps = await _db.shipmentDao.getCheckpointsForShipment(shipmentId);
      return _mapShipment(
        updated!,
        checkpoints: cps.map(_mapCheckpoint).toList(),
      );
    });
  }

  @override
  Future<Shipment> reportShipmentDelay({
    required UserProfile actor,
    required String eventId,
    required String shipmentId,
    required String reason,
    required DateTime newExpectedDeliveryDate,
  }) async {
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canReportDelay,
      'report shipment delay',
    );

    if (reason.trim().isEmpty) {
      throw const DomainValidationException(['Delay reason is required.']);
    }

    return _db.transaction(() async {
      final isSupplier = actor.role == UserRole.supplier;
      final row = await _db.shipmentDao.getShipmentById(
        shipmentId,
        scopedSupplierId: isSupplier ? actor.supplierId ?? '' : null,
        facilityId: isSupplier ? null : actor.facilityId,
      );
      if (row == null) {
        throw const DomainValidationException([
          'Shipment not found in your facility.',
        ]);
      }

      if (newExpectedDeliveryDate.isBefore(row.dispatchDate)) {
        throw const DomainValidationException([
          'Revised ETA cannot be earlier than dispatch date.',
        ]);
      }

      final now = DateTime.now().toUtc();
      final enqueued = await _db.syncOutboxDao.enqueueOperation(
        SyncOutboxTableCompanion.insert(
          eventId: eventId,
          aggregateType: 'shipment',
          aggregateId: shipmentId,
          operationType: 'report_shipment_delay',
          payloadJson: jsonEncode({
            'shipmentId': shipmentId,
            'reason': reason.trim(),
            'newExpectedDeliveryDate':
                newExpectedDeliveryDate.toIso8601String(),
          }),
          baseVersion: Value(row.version),
          createdAt: now,
        ),
      );
      if (!enqueued) {
        throw DuplicateEventException(
          'Duplicate delay report blocked for eventId $eventId.',
        );
      }

      final updatedCount = await _db.shipmentDao.updateShipment(
        shipmentId,
        facilityId: row.facilityId,
        expectedVersion: row.version,
        companion: ShipmentsTableCompanion(
          isDelayed: const Value(true),
          delayReason: Value(reason.trim()),
          expectedDeliveryDate: Value(newExpectedDeliveryDate),
          version: Value(row.version + 1),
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
          eventId: '${eventId}_CHK_DELAY',
          shipmentId: shipmentId,
          supplierId: row.supplierId,
          stage: row.stage,
          occurredAt: now,
          actorName: actor.name,
          note: reason.trim(),
          isDelayEvent: const Value(true),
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
          action: 'REPORT_SHIPMENT_DELAY',
          entityType: 'Shipment',
          entityId: row.id,
          entityRef: row.shipmentRef,
          details: 'Delay reported on ${row.shipmentRef}: ${reason.trim()}',
        ),
      );

      final updated = await _db.shipmentDao.getShipmentById(
        shipmentId,
        facilityId: row.facilityId,
      );
      final cps = await _db.shipmentDao.getCheckpointsForShipment(shipmentId);
      return _mapShipment(
        updated!,
        checkpoints: cps.map(_mapCheckpoint).toList(),
      );
    });
  }

  @override
  Future<void> recordDockArrival({
    required UserProfile actor,
    required String eventId,
    required String shipmentId,
    required String dockBay,
    required String podNote,
    DateTime? arrivalTime,
  }) async {
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canRecordArrival,
      'record dock arrival',
    );

    await _db.transaction(() async {
      final row = await _db.shipmentDao.getShipmentById(
        shipmentId,
        facilityId: actor.facilityId,
      );
      if (row == null) {
        throw const DomainValidationException([
          'Shipment not found in your facility.',
        ]);
      }

      final currentStage = ShipmentStage.fromKey(row.stage);
      final effectiveArrival = (arrivalTime ?? DateTime.now()).toUtc();
      final check = validateDockArrivalInput(
        dockBay: dockBay,
        currentStage: currentStage,
        dispatchDate: row.dispatchDate,
        arrivalTime: effectiveArrival,
      );
      if (!check.valid) {
        throw DomainValidationException(check.errors);
      }

      assertValidStageTransition(currentStage, ShipmentStage.arrived);

      final existingArrival = await _db.shipmentDao
          .getVehicleArrivalByShipmentId(
            shipmentId,
            facilityId: row.facilityId,
          );
      if (existingArrival != null) {
        throw DomainValidationException([
          'Dock arrival has already been recorded for shipment ${row.shipmentRef}.',
        ]);
      }

      final enqueued = await _db.syncOutboxDao.enqueueOperation(
        SyncOutboxTableCompanion.insert(
          eventId: eventId,
          aggregateType: 'vehicle_arrival',
          aggregateId: shipmentId,
          operationType: 'record_dock_arrival',
          payloadJson: jsonEncode({
            'shipmentId': shipmentId,
            'dockBay': dockBay.trim(),
            'podNote': podNote.trim(),
            'gateInAt': effectiveArrival.toIso8601String(),
          }),
          baseVersion: Value(row.version),
          createdAt: effectiveArrival,
        ),
      );
      if (!enqueued) {
        throw DuplicateEventException(
          'Duplicate dock arrival blocked for eventId $eventId.',
        );
      }

      final podRef = IdGenerator.prefixedId('POD');
      final arrivalId = IdGenerator.prefixedId('ARR');
      final now = DateTime.now().toUtc();

      final updatedCount = await _db.shipmentDao.updateShipment(
        shipmentId,
        facilityId: row.facilityId,
        expectedVersion: row.version,
        companion: ShipmentsTableCompanion(
          stage: Value(ShipmentStage.arrived.name),
          actualArrivalDate: Value(effectiveArrival),
          dockBay: Value(dockBay.trim()),
          proofOfDeliveryRef: Value(podRef),
          proofOfDeliveryNote: Value(podNote.trim()),
          version: Value(row.version + 1),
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
          eventId: '${eventId}_CHK_ARR',
          shipmentId: shipmentId,
          supplierId: row.supplierId,
          stage: ShipmentStage.arrived.name,
          occurredAt: effectiveArrival,
          actorName: actor.name,
          note: 'Arrived at ${dockBay.trim()} ($podRef).',
        ),
      );

      await _db.shipmentDao.insertVehicleArrival(
        VehicleArrivalsTableCompanion.insert(
          id: arrivalId,
          shipmentId: shipmentId,
          poId: row.poId,
          supplierId: row.supplierId,
          facilityId: row.facilityId,
          vehicleNumber: row.vehicleNumber,
          driverName: row.driverName,
          driverPhone: row.driverPhone,
          dockBay: dockBay.trim(),
          gateInAt: effectiveArrival,
          podRef: podRef,
          notes: Value(podNote.trim()),
          recordedBy: actor.name,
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
          facilityId: row.facilityId,
          supplierId: Value(row.supplierId),
          action: 'RECORD_ARRIVAL',
          entityType: 'Shipment',
          entityId: row.id,
          entityRef: row.shipmentRef,
          details:
              'Logged dock arrival for ${row.shipmentRef} at ${dockBay.trim()} ($podRef).',
        ),
      );
    });
  }

  @override
  @override
  Stream<List<VehicleArrivalRecord>> watchVehicleArrivals(UserProfile actor) {
    final isSupplier = actor.role == UserRole.supplier;

    return _db.shipmentDao
        .watchVehicleArrivals(
          scopedSupplierId: isSupplier ? (actor.supplierId ?? '') : null,
          facilityId: isSupplier ? null : actor.facilityId,
        )
        .map((rows) => rows.map(_mapVehicleArrival).toList());
  }

  @override
  Future<VehicleArrivalRecord?> getVehicleArrivalByShipmentId(
    UserProfile actor,
    String shipmentId,
  ) async {
    final isSupplier = actor.role == UserRole.supplier;
    final row = await _db.shipmentDao.getVehicleArrivalByShipmentId(
      shipmentId,
      facilityId: isSupplier ? null : actor.facilityId,
    );
    if (row == null) return null;

    if (isSupplier) {
      RoleSecurityGuard.assertSupplierOwnership(actor, row.supplierId);
    }

    return _mapVehicleArrival(row);
  }

  @override
  Future<VehicleArrivalRecord> updateVehicleTatTimestamps({
    required UserProfile actor,
    required String eventId,
    required String shipmentId,
    DateTime? verificationStartedAt,
    DateTime? verificationCompletedAt,
    DateTime? gateExitAt,
    String? notes,
  }) async {
    RoleSecurityGuard.assertEmployee(actor, 'update vehicle TAT timestamps');

    final hasVerificationStart = verificationStartedAt != null;
    final hasVerificationCompletion = verificationCompletedAt != null;
    final hasGateExit = gateExitAt != null;

    if (!hasVerificationStart && !hasVerificationCompletion && !hasGateExit) {
      throw const DomainValidationException([
        'At least one TAT timestamp must be provided.',
      ]);
    }

    final updatedRecord = await _db.transaction(() async {
      final existing = await _db.shipmentDao.getVehicleArrivalByShipmentId(
        shipmentId,
        facilityId: actor.facilityId,
      );
      if (existing == null) {
        throw const DomainValidationException([
          'Vehicle arrival record not found in your facility.',
        ]);
      }

      final nextStart =
          verificationStartedAt?.toUtc() ?? existing.verificationStartedAt;
      final nextCompleted =
          verificationCompletedAt?.toUtc() ?? existing.verificationCompletedAt;
      final nextExit = gateExitAt?.toUtc() ?? existing.gateExitAt;

      final check = validateVehicleArrivalTimestamps(
        gateInAt: existing.gateInAt,
        verificationStartedAt: nextStart,
        verificationCompletedAt: nextCompleted,
        gateExitAt: nextExit,
      );
      if (!check.valid) {
        throw DomainValidationException(check.errors);
      }
      if (hasVerificationStart) {
        RoleSecurityGuard.assertPermission(
          actor,
          (p) => p.canSubmitInspection,
          'record verification start',
        );
      }

      if (hasVerificationCompletion) {
        RoleSecurityGuard.assertPermission(
          actor,
          (p) => p.canSubmitInspection,
          'record verification completion',
        );
      }

      if (hasGateExit) {
        RoleSecurityGuard.assertPermission(
          actor,
          (p) => p.canRecordArrival || p.canSubmitInspection,
          'record vehicle gate-out',
        );
      }

      final tatMinutes =
          nextExit != null
              ? calculateVehicleTatMinutes(
                gateInAt: existing.gateInAt,
                gateExitAt: nextExit,
              )
              : existing.turnaroundMinutes;

      final now = DateTime.now().toUtc();
      final enqueued = await _db.syncOutboxDao.enqueueOperation(
        SyncOutboxTableCompanion.insert(
          eventId: eventId,
          aggregateType: 'vehicle_arrival',
          aggregateId: existing.id,
          operationType: 'update_vehicle_tat',
          payloadJson: jsonEncode({
            'shipmentId': shipmentId,
            'verificationStartedAt': nextStart?.toIso8601String(),
            'verificationCompletedAt': nextCompleted?.toIso8601String(),
            'gateExitAt': nextExit?.toIso8601String(),
            'turnaroundMinutes': tatMinutes,
          }),
          baseVersion: Value(existing.version),
          createdAt: now,
        ),
      );
      if (!enqueued) {
        throw DuplicateEventException(
          'Duplicate TAT timestamp update blocked for eventId $eventId.',
        );
      }

      final updatedCount = await _db.shipmentDao.updateVehicleArrival(
        existing.id,
        facilityId: actor.facilityId,
        expectedVersion: existing.version,
        companion: VehicleArrivalsTableCompanion(
          verificationStartedAt: Value(nextStart),
          verificationCompletedAt: Value(nextCompleted),
          gateExitAt: Value(nextExit),
          turnaroundMinutes: Value(tatMinutes),
          notes: Value(notes?.trim() ?? existing.notes),
          version: Value(existing.version + 1),
          updatedAt: Value(now),
          syncStatus: Value(SyncStatus.pendingUpdate.key),
        ),
      );
      if (updatedCount != 1) {
        throw const InvalidStateTransitionException(
          'Vehicle arrival record was modified concurrently; please refresh and retry.',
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
          action: 'UPDATE_VEHICLE_TAT',
          entityType: 'VehicleArrival',
          entityId: existing.id,
          entityRef: existing.vehicleNumber,
          details:
              tatMinutes != null
                  ? 'Updated TAT for ${existing.vehicleNumber}: $tatMinutes mins.'
                  : 'Updated verification timestamps for ${existing.vehicleNumber}.',
        ),
      );

      final updated = await _db.shipmentDao.getVehicleArrivalByShipmentId(
        shipmentId,
        facilityId: actor.facilityId,
      );
      if (updated == null) {
        throw const DomainValidationException([
          'Updated vehicle arrival record not found in your facility.',
        ]);
      }
      return _mapVehicleArrival(updated);
    });

    if (updatedRecord.gateExitAt != null &&
        updatedRecord.turnaroundMinutes != null) {
      await _tatGateway.publishVehicleTat(
        shipmentId: updatedRecord.shipmentId,
        vehicleNumber: updatedRecord.vehicleNumber,
        gateInAt: updatedRecord.gateInAt,
        gateExitAt: updatedRecord.gateExitAt!,
        turnaroundMinutes: updatedRecord.turnaroundMinutes!,
      );
    }

    return updatedRecord;
  }
}
