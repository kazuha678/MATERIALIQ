import 'package:drift/drift.dart';

import '../../core/errors/app_exception.dart';
import '../../database/app_database.dart';
import '../../domain/models/domain_models.dart';
import '../../domain/repositories/repositories.dart';
import '../../domain/rules/materialiq_rules.dart';

InventoryLot _mapInventoryLot(InventoryLotRow r) {
  return InventoryLot(
    id: r.id,
    materialId: r.materialId,
    shipmentId: r.shipmentId,
    shipmentRef: r.shipmentRef,
    facilityId: r.facilityId,
    locationId: r.locationId,
    locationCode: r.locationCode,
    quantity: r.quantity,
    unit: r.unit,
    status: InventoryLotStatus.values.firstWhere(
      (s) => s.name == r.status,
      orElse: () => InventoryLotStatus.pendingPutaway,
    ),
    updatedAt: r.updatedAt,
    discrepancyNote: r.discrepancyNote,
    version: r.version,
  );
}

QuarantineRecord _mapWarehouseQuarantine(QuarantineRecordRow r) {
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

StockMovement _mapStockMovement(StockMovementRow r) {
  return StockMovement(
    eventId: r.eventId,
    materialId: r.materialId,
    shipmentId: r.shipmentId,
    shipmentRef: r.shipmentRef,
    facilityId: r.facilityId,
    fromLocationCode: r.fromLocationCode,
    toLocationCode: r.toLocationCode,
    quantityDelta: r.quantityDelta,
    unit: r.unit,
    movementType: MovementType.values.firstWhere(
      (m) => m.name == r.movementType,
      orElse: () => MovementType.adjustment,
    ),
    performedBy: r.performedBy,
    occurredAt: r.occurredAt,
    note: r.note,
    lotId: r.lotId,
    quarantineId: r.quarantineId,
  );
}

WarehouseLocation _mapWarehouseLocation(WarehouseLocationRow r) {
  return WarehouseLocation(
    id: r.id,
    facilityId: r.facilityId,
    code: r.code,
    zoneType: WarehouseZoneType.values.firstWhere(
      (z) => z.name == r.zoneType,
      orElse: () => WarehouseZoneType.storage,
    ),
    isActive: r.isActive,
    capacityUnits: r.capacityUnits,
    updatedAt: r.updatedAt,
    syncStatus: SyncStatus.fromKey(r.syncStatus),
  );
}

class DriftWarehouseRepository implements WarehouseRepository {
  DriftWarehouseRepository(this._db);

  final AppDatabase _db;

  void _assertActiveEmployee(UserProfile actor) {
    if (!actor.isActive) {
      throw const UnauthorizedRoleException(
        'Inactive users cannot access warehouse operations.',
      );
    }
  }

  @override
  Stream<List<InventoryLot>> watchInventoryLots(UserProfile actor) {
    _assertActiveEmployee(actor);
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canViewInternalWarehouse,
      'view warehouse inventory',
    );

    return _db.warehouseDao
        .watchInventoryLots(facilityId: actor.facilityId)
        .map((rows) => rows.map(_mapInventoryLot).toList());
  }

  @override
  Stream<List<QuarantineRecord>> watchQuarantineRecords(UserProfile actor) {
    _assertActiveEmployee(actor);
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canViewInternalQuarantine,
      'view quarantine records',
    );

    return _db.warehouseDao
        .watchQuarantineRecords(facilityId: actor.facilityId)
        .map((rows) => rows.map(_mapWarehouseQuarantine).toList());
  }

  @override
  Stream<List<StockMovement>> watchStockMovements(UserProfile actor) {
    _assertActiveEmployee(actor);
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canViewInternalWarehouse,
      'view stock movement history',
    );

    return _db.warehouseDao
        .watchStockMovements(facilityId: actor.facilityId)
        .map((rows) => rows.map(_mapStockMovement).toList());
  }

  Stream<List<WarehouseLocation>> watchWarehouseLocations(UserProfile actor) {
    _assertActiveEmployee(actor);
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canViewInternalWarehouse,
      'view warehouse locations',
    );

    return _db.warehouseDao
        .watchWarehouseLocations(facilityId: actor.facilityId)
        .map((rows) => rows.map(_mapWarehouseLocation).toList());
  }

  @override
  Future<void> assignWarehousePutaway({
    required UserProfile actor,
    required String eventId,
    required String lotId,
    required String targetLocationId,
    required String operatorNote,
  }) async {
    _assertActiveEmployee(actor);
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canAssignPutaway,
      'assign warehouse putaway',
    );

    final normalizedEventId = eventId.trim();
    final normalizedNote = operatorNote.trim();

    if (normalizedEventId.isEmpty) {
      throw const DomainValidationException([
        'A unique putaway event ID is required.',
      ]);
    }

    if (normalizedNote.isEmpty) {
      throw const DomainValidationException([
        'An operator note is required for putaway.',
      ]);
    }

    await _db.transaction(() async {
      final dao = _db.warehouseDao;

      final existingMovement = await dao.getStockMovementByEventId(
        normalizedEventId,
      );

      if (existingMovement != null) {
        throw DuplicateEventException(
          'Putaway event $normalizedEventId has already been recorded.',
        );
      }

      final lotRow = await dao.getInventoryLotById(
        lotId,
        facilityId: actor.facilityId,
      );

      if (lotRow == null) {
        throw const DomainValidationException(['Inventory lot was not found.']);
      }

      if (lotRow.facilityId != actor.facilityId) {
        throw const SupplierScopeViolationException(
          'This inventory lot belongs to another facility.',
        );
      }

      final sourceInspection = await _db.inspectionDao.getInspectionById(
        lotRow.inspectionId,
      );

      if (sourceInspection == null ||
          sourceInspection.shipmentId != lotRow.shipmentId ||
          sourceInspection.shipmentRef != lotRow.shipmentRef ||
          sourceInspection.materialId != lotRow.materialId ||
          sourceInspection.facilityId != lotRow.facilityId) {
        throw const DomainValidationException([
          'Inventory lot source inspection is missing or inconsistent.',
        ]);
      }

      final sourceShipment = await _db.shipmentDao.getShipmentById(
        lotRow.shipmentId,
        facilityId: lotRow.facilityId,
      );

      if (sourceShipment == null ||
          sourceShipment.shipmentRef != lotRow.shipmentRef ||
          sourceShipment.materialId != lotRow.materialId ||
          sourceShipment.facilityId != lotRow.facilityId ||
          sourceShipment.supplierId != sourceInspection.supplierId) {
        throw const DomainValidationException([
          'Inventory lot source shipment is missing or inconsistent.',
        ]);
      }

      final locationRow = await dao.getWarehouseLocationById(
        targetLocationId,
        facilityId: actor.facilityId,
      );

      if (locationRow == null) {
        throw const DomainValidationException([
          'Target warehouse location was not found.',
        ]);
      }

      if (locationRow.facilityId != actor.facilityId) {
        throw const SupplierScopeViolationException(
          'Target warehouse location belongs to another facility.',
        );
      }

      final lot = _mapInventoryLot(lotRow);
      final targetLocation = _mapWarehouseLocation(locationRow);

      final validation = validateWarehousePutaway(
        lot: lot,
        targetLocation: targetLocation,
        facilityId: actor.facilityId,
      );

      if (!validation.valid) {
        throw DomainValidationException(validation.errors);
      }

      // Validate remaining capacity in the destination bin.
      final occupiedQuantity = await dao.getOccupiedQuantityAtLocation(
        locationId: targetLocation.id,
        facilityId: actor.facilityId,
      );

      final capacity = targetLocation.capacityUnits;

      if (capacity != null && occupiedQuantity + lot.quantity > capacity) {
        throw DomainValidationException([
          'Insufficient capacity in ${targetLocation.code}. '
              'Available: ${capacity - occupiedQuantity} units; '
              'required: ${lot.quantity} units.',
        ]);
      }

      final now = DateTime.now().toUtc();
      await dao.insertStockMovement(
        StockMovementsTableCompanion.insert(
          eventId: normalizedEventId,
          materialId: lot.materialId,
          shipmentId: lot.shipmentId,
          shipmentRef: lot.shipmentRef,
          facilityId: lot.facilityId,
          fromLocationCode: lot.locationCode,
          toLocationCode: targetLocation.code,
          quantityDelta: lot.quantity,
          unit: lot.unit,
          movementType: MovementType.putaway.name,
          performedBy: actor.name,
          occurredAt: now,
          note: normalizedNote,
          lotId: Value(lot.id),
        ),
      );

      final updatedRows = await dao.updateInventoryLotIfVersion(
        id: lot.id,
        facilityId: actor.facilityId,
        expectedVersion: lot.version,
        entry: InventoryLotsTableCompanion(
          locationId: Value(targetLocation.id),
          locationCode: Value(targetLocation.code),
          status: Value(InventoryLotStatus.available.name),
          updatedAt: Value(now),
          version: Value(lot.version + 1),
          syncStatus: const Value('pending_update'),
        ),
      );

      if (updatedRows != 1) {
        throw const InvalidStateTransitionException(
          'Inventory lot could not be updated. Putaway was cancelled.',
        );
      }
    });
  }
}
