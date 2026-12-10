import 'dart:convert';

import 'package:drift/drift.dart';

import '../../core/constants/app_roles.dart';
import '../../core/errors/app_exception.dart';
import '../../core/utils/id_generator.dart';
import '../../database/app_database.dart';
import '../../domain/models/domain_models.dart';
import '../../domain/repositories/repositories.dart';
import '../../domain/rules/materialiq_rules.dart';
import 'drift_po_packing_repositories.dart';
import 'drift_shipment_repository.dart';

ScanHistoryEntry _mapScanHistory(ScanHistoryRow r) {
  return ScanHistoryEntry(
    id: r.id,
    eventId: r.eventId,
    rawValue: r.rawValue,
    format: BarcodeFormatType.fromKey(r.format),
    source: ScanSource.fromKey(r.source),
    outcome: ScanLookupOutcome.fromKey(r.outcome),
    matchedEntityType: r.matchedEntityType,
    matchedEntityId: r.matchedEntityId,
    matchedEntityRef: r.matchedEntityRef,
    actorUid: r.actorUid,
    actorName: r.actorName,
    facilityId: r.facilityId,
    supplierId: r.supplierId,
    scannedAt: r.scannedAt,
    notes: r.notes,
  );
}

class DriftBarcodeLookupRepository implements BarcodeLookupRepository {
  DriftBarcodeLookupRepository(
    this._db, {
    ScanDeduplicator? deduplicator,
  }) : _deduplicator = deduplicator ?? ScanDeduplicator();

  final AppDatabase _db;
  final ScanDeduplicator _deduplicator;

  @override
  Stream<List<ScanHistoryEntry>> watchRecentScans(
    UserProfile actor, {
    int limit = 25,
  }) {
    final scopedSupplierId =
        actor.role == UserRole.supplier ? (actor.supplierId ?? '') : null;

    return _db.scanHistoryDao
        .watchRecentScans(limit: limit, scopedSupplierId: scopedSupplierId)
        .map((rows) => rows.map(_mapScanHistory).toList());
  }

  @override
  Future<BarcodeLookupResult> lookupAndRecordScan({
    required UserProfile actor,
    required String eventId,
    required String rawValue,
    required BarcodeFormatType format,
    required ScanSource source,
    bool bypassDuplicateCheck = false,
  }) async {
    final now = DateTime.now().toUtc();
    final normalized = normalizeBarcodeInput(rawValue);

    final formatCheck = validateBarcodeFormat(
      rawValue: normalized,
      format: format,
    );
    if (!formatCheck.valid) {
      final msg = formatCheck.errors.join(' ');
      await _recordScanAndAudit(
        actor: actor,
        eventId: eventId,
        rawValue: rawValue,
        format: format,
        source: source,
        outcome: ScanLookupOutcome.invalid,
        scannedAt: now,
        notes: msg,
      );
      return BarcodeLookupResult(
        outcome: ScanLookupOutcome.invalid,
        rawValue: rawValue,
        normalizedValue: normalized,
        format: format,
        source: source,
        message: msg,
        scannedAt: now,
      );
    }

    if (!bypassDuplicateCheck &&
        _deduplicator.isDuplicate(normalized, format, now)) {
      const msg = 'Duplicate scan ignored within cooldown window.';
      await _recordScanAndAudit(
        actor: actor,
        eventId: eventId,
        rawValue: normalized,
        format: format,
        source: source,
        outcome: ScanLookupOutcome.duplicateIgnored,
        scannedAt: now,
        notes: msg,
      );
      return BarcodeLookupResult(
        outcome: ScanLookupOutcome.duplicateIgnored,
        rawValue: rawValue,
        normalizedValue: normalized,
        format: format,
        source: source,
        message: msg,
        scannedAt: now,
      );
    }

    final shipmentMatches =
        await _db.scanHistoryDao.findShipmentsByIdentifier(normalized);
    if (shipmentMatches.length > 1) {
      final msg =
          'Ambiguous barcode "$normalized": matched ${shipmentMatches.length} shipments.';
      await _recordScanAndAudit(
        actor: actor,
        eventId: eventId,
        rawValue: normalized,
        format: format,
        source: source,
        outcome: ScanLookupOutcome.ambiguous,
        scannedAt: now,
        notes: msg,
      );
      return BarcodeLookupResult(
        outcome: ScanLookupOutcome.ambiguous,
        rawValue: rawValue,
        normalizedValue: normalized,
        format: format,
        source: source,
        message: msg,
        scannedAt: now,
      );
    }

    if (shipmentMatches.length == 1) {
      final shipRow = shipmentMatches.single;
      if (actor.role == UserRole.supplier) {
        try {
          RoleSecurityGuard.assertSupplierOwnership(actor, shipRow.supplierId);
        } on SupplierScopeViolationException catch (e) {
          await _recordScanAndAudit(
            actor: actor,
            eventId: eventId,
            rawValue: normalized,
            format: format,
            source: source,
            outcome: ScanLookupOutcome.unauthorized,
            scannedAt: now,
            notes: e.message,
          );
          return BarcodeLookupResult(
            outcome: ScanLookupOutcome.unauthorized,
            rawValue: rawValue,
            normalizedValue: normalized,
            format: format,
            source: source,
            message: e.message,
            scannedAt: now,
          );
        }
      }

      return _hydrateShipmentMatch(
        actor: actor,
        eventId: eventId,
        rawValue: rawValue,
        normalized: normalized,
        format: format,
        source: source,
        shipRow: shipRow,
        scannedAt: now,
      );
    }

    final materialMatches =
        await _db.scanHistoryDao.findMaterialsByIdentifier(normalized);
    if (materialMatches.length > 1) {
      final msg =
          'Ambiguous barcode "$normalized": matched ${materialMatches.length} materials.';
      await _recordScanAndAudit(
        actor: actor,
        eventId: eventId,
        rawValue: normalized,
        format: format,
        source: source,
        outcome: ScanLookupOutcome.ambiguous,
        scannedAt: now,
        notes: msg,
      );
      return BarcodeLookupResult(
        outcome: ScanLookupOutcome.ambiguous,
        rawValue: rawValue,
        normalizedValue: normalized,
        format: format,
        source: source,
        message: msg,
        scannedAt: now,
      );
    }

    if (materialMatches.length == 1) {
      final matRow = materialMatches.single;
      if (actor.role == UserRole.supplier) {
        try {
          RoleSecurityGuard.assertSupplierOwnership(actor, matRow.supplierId);
        } on SupplierScopeViolationException catch (e) {
          await _recordScanAndAudit(
            actor: actor,
            eventId: eventId,
            rawValue: normalized,
            format: format,
            source: source,
            outcome: ScanLookupOutcome.unauthorized,
            scannedAt: now,
            notes: e.message,
          );
          return BarcodeLookupResult(
            outcome: ScanLookupOutcome.unauthorized,
            rawValue: rawValue,
            normalizedValue: normalized,
            format: format,
            source: source,
            message: e.message,
            scannedAt: now,
          );
        }
      }

      return _hydrateMaterialMatch(
        actor: actor,
        eventId: eventId,
        rawValue: rawValue,
        normalized: normalized,
        format: format,
        source: source,
        matRow: matRow,
        scannedAt: now,
      );
    }

    final notFoundMsg =
        'No shipment or material matched "$normalized" in local Drift database.';
    await _recordScanAndAudit(
      actor: actor,
      eventId: eventId,
      rawValue: normalized,
      format: format,
      source: source,
      outcome: ScanLookupOutcome.unknown,
      scannedAt: now,
      notes: notFoundMsg,
    );
    return BarcodeLookupResult(
      outcome: ScanLookupOutcome.unknown,
      rawValue: rawValue,
      normalizedValue: normalized,
      format: format,
      source: source,
      message: notFoundMsg,
      scannedAt: now,
    );
  }

  Future<BarcodeLookupResult> _hydrateShipmentMatch({
    required UserProfile actor,
    required String eventId,
    required String rawValue,
    required String normalized,
    required BarcodeFormatType format,
    required ScanSource source,
    required ShipmentRow shipRow,
    required DateTime scannedAt,
  }) async {
    final shipRepo = DriftShipmentRepository(_db);
    final poRepo = DriftPurchaseOrderRepository(_db);
    final packingRepo = DriftPackingStandardsRepository(_db);

    final shipment = await shipRepo.getShipmentById(actor, shipRow.id);
    final po = await poRepo.getPurchaseOrderById(actor, shipRow.poId);
    final matRow =
        await _db.purchaseOrderDao.getMaterialById(shipRow.materialId);
    final supRow =
        await _db.scanHistoryDao.getSupplierById(shipRow.supplierId);
    final packing = po != null
        ? await packingRepo.getPackingInstructionById(
            actor,
            po.packingInstructionId,
          )
        : (matRow != null
            ? await packingRepo.getPackingInstructionById(
                actor,
                matRow.packingInstructionId,
              )
            : null);

    WarehouseLocation? location;
    if (getRolePermissions(actor.role).canViewInternalWarehouse &&
        matRow != null) {
      final locRow =
          await _db.scanHistoryDao.getLocationById(matRow.defaultLocationId);
      if (locRow != null) {
        location = _mapLocation(locRow);
      }
    }

    final msg = 'Matched shipment ${shipRow.shipmentRef}.';
    await _recordScanAndAudit(
      actor: actor,
      eventId: eventId,
      rawValue: normalized,
      format: format,
      source: source,
      outcome: ScanLookupOutcome.matchedShipment,
      matchedEntityType: 'Shipment',
      matchedEntityId: shipRow.id,
      matchedEntityRef: shipRow.shipmentRef,
      supplierId: shipRow.supplierId,
      scannedAt: scannedAt,
      notes: msg,
      enqueueOutbox: true,
    );

    return BarcodeLookupResult(
      outcome: ScanLookupOutcome.matchedShipment,
      rawValue: rawValue,
      normalizedValue: normalized,
      format: format,
      source: source,
      message: msg,
      scannedAt: scannedAt,
      shipment: shipment,
      material: matRow != null ? _mapMaterial(matRow) : null,
      purchaseOrder: po,
      supplier: supRow != null ? _mapSupplier(supRow) : null,
      packingInstruction: packing,
      warehouseLocation: location,
    );
  }

  Future<BarcodeLookupResult> _hydrateMaterialMatch({
    required UserProfile actor,
    required String eventId,
    required String rawValue,
    required String normalized,
    required BarcodeFormatType format,
    required ScanSource source,
    required MaterialRow matRow,
    required DateTime scannedAt,
  }) async {
    final packingRepo = DriftPackingStandardsRepository(_db);
    final supRow = await _db.scanHistoryDao.getSupplierById(matRow.supplierId);
    final packing = await packingRepo.getPackingInstructionById(
      actor,
      matRow.packingInstructionId,
    );

    WarehouseLocation? location;
    if (getRolePermissions(actor.role).canViewInternalWarehouse) {
      final locRow =
          await _db.scanHistoryDao.getLocationById(matRow.defaultLocationId);
      if (locRow != null) {
        location = _mapLocation(locRow);
      }
    }

    final allPos = await DriftPurchaseOrderRepository(_db)
        .watchPurchaseOrders(actor)
        .first;
    final linkedPo =
        allPos.where((p) => p.materialId == matRow.id).firstOrNull;

    final msg = 'Matched material ${matRow.materialCode} (${matRow.name}).';
    await _recordScanAndAudit(
      actor: actor,
      eventId: eventId,
      rawValue: normalized,
      format: format,
      source: source,
      outcome: ScanLookupOutcome.matchedMaterial,
      matchedEntityType: 'Material',
      matchedEntityId: matRow.id,
      matchedEntityRef: matRow.materialCode,
      supplierId: matRow.supplierId,
      scannedAt: scannedAt,
      notes: msg,
      enqueueOutbox: true,
    );

    return BarcodeLookupResult(
      outcome: ScanLookupOutcome.matchedMaterial,
      rawValue: rawValue,
      normalizedValue: normalized,
      format: format,
      source: source,
      message: msg,
      scannedAt: scannedAt,
      material: _mapMaterial(matRow),
      purchaseOrder: linkedPo,
      supplier: supRow != null ? _mapSupplier(supRow) : null,
      packingInstruction: packing,
      warehouseLocation: location,
    );
  }

  Future<void> _recordScanAndAudit({
    required UserProfile actor,
    required String eventId,
    required String rawValue,
    required BarcodeFormatType format,
    required ScanSource source,
    required ScanLookupOutcome outcome,
    required DateTime scannedAt,
    String? matchedEntityType,
    String? matchedEntityId,
    String? matchedEntityRef,
    String? supplierId,
    String notes = '',
    bool enqueueOutbox = false,
  }) async {
    await _db.transaction(() async {
      await _db.scanHistoryDao.insertScanHistory(
        ScanHistoryTableCompanion.insert(
          id: IdGenerator.prefixedId('SCN'),
          eventId: eventId,
          rawValue: rawValue,
          format: format.name,
          source: source.name,
          outcome: outcome.name,
          matchedEntityType: Value(matchedEntityType),
          matchedEntityId: Value(matchedEntityId),
          matchedEntityRef: Value(matchedEntityRef),
          actorUid: actor.id,
          actorName: actor.name,
          facilityId: actor.facilityId,
          supplierId: Value(supplierId),
          scannedAt: scannedAt,
          notes: Value(notes),
        ),
      );

      await _db.masterDataDao.insertAuditEvent(
        AuditEventsTableCompanion.insert(
          id: IdGenerator.prefixedId('AUD'),
          eventId: IdGenerator.newEventId(),
          occurredAt: scannedAt,
          actorUid: actor.id,
          actorName: actor.name,
          actorRole: actor.role.storageKey,
          facilityId: actor.facilityId,
          supplierId: Value(supplierId),
          action: 'BARCODE_SCAN_${outcome.name.toUpperCase()}',
          entityType: matchedEntityType ?? 'BarcodeScan',
          entityId: matchedEntityId ?? rawValue,
          entityRef: matchedEntityRef ?? rawValue,
          details: notes,
        ),
      );

      if (enqueueOutbox) {
        await _db.syncOutboxDao.enqueueOperation(
          SyncOutboxTableCompanion.insert(
            eventId: eventId,
            aggregateType: 'scan_history',
            aggregateId: matchedEntityId ?? rawValue,
            operationType: 'record_barcode_scan',
            payloadJson: jsonEncode({
              'rawValue': rawValue,
              'format': format.name,
              'source': source.name,
              'outcome': outcome.name,
              'matchedEntityType': matchedEntityType,
              'matchedEntityId': matchedEntityId,
            }),
            createdAt: scannedAt,
          ),
        );
      }
    });
  }

  MaterialItem _mapMaterial(MaterialRow r) {
    return MaterialItem(
      id: r.id,
      materialCode: r.materialCode,
      name: r.name,
      category: r.category,
      description: r.description,
      specifications: r.specifications,
      unitOfMeasurement: r.unitOfMeasurement,
      supplierId: r.supplierId,
      expectedQuantity: r.expectedQuantity,
      qrIdentifier: r.qrIdentifier,
      packingInstructionId: r.packingInstructionId,
      defaultLocationId: r.defaultLocationId,
      facilityId: r.facilityId,
      updatedAt: r.updatedAt,
      version: r.version,
      syncStatus: SyncStatus.fromKey(r.syncStatus),
    );
  }

  Supplier _mapSupplier(SupplierRow r) {
    return Supplier(
      id: r.id,
      code: r.code,
      companyName: r.companyName,
      contactName: r.contactName,
      contactEmail: r.contactEmail,
      contactPhone: r.contactPhone,
      city: r.city,
      state: r.state,
      categories:
          List<String>.from(jsonDecode(r.categoriesJson) as List<dynamic>),
      isActive: r.isActive,
      onTimeRatePercent: r.onTimeRatePercent,
      qualityAcceptancePercent: r.qualityAcceptancePercent,
      totalDeliveries: r.totalDeliveries,
      updatedAt: r.updatedAt,
      version: r.version,
      syncStatus: SyncStatus.fromKey(r.syncStatus),
    );
  }

  WarehouseLocation _mapLocation(WarehouseLocationRow r) {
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
}
