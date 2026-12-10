import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';

import '../../core/constants/app_roles.dart';
import '../../core/errors/app_exception.dart';
import '../../database/app_database.dart';
import '../../domain/models/domain_models.dart';
import '../../domain/repositories/repositories.dart';
import '../../domain/rules/materialiq_rules.dart';
import '../seed/synthetic_seed_data.dart';

/// Simulated local session repository for Phase 1 review.
/// Replace with FirebaseAuthRepository when Firebase infrastructure is approved.
class MockAuthRepository implements AuthRepository {
  MockAuthRepository() {
    _current = SyntheticSeedData.demoUsers.first;
  }

  late UserProfile _current;
  final StreamController<UserProfile> _controller =
      StreamController<UserProfile>.broadcast();

  @override
  UserProfile get currentSession => _current;

  @override
  Stream<UserProfile> watchSession() async* {
    yield _current;
    yield* _controller.stream;
  }

  @override
  Future<UserProfile> switchDemoRole(
    UserRole role, {
    String? supplierId,
  }) async {
    final base = SyntheticSeedData.demoUsers.firstWhere(
      (u) => u.role == role,
      orElse: () => SyntheticSeedData.demoUsers.first,
    );

    if (role == UserRole.supplier) {
      final targetSupId = supplierId ?? base.supplierId ?? 'SUP-01';
      final sup = SyntheticSeedData.suppliers.firstWhere(
        (s) => s.id == targetSupId,
        orElse: () => SyntheticSeedData.suppliers.first,
      );
      _current = UserProfile(
        id: base.id,
        name: sup.contactName,
        role: UserRole.supplier,
        title: base.title,
        facilityId: 'SUP-FAC-${sup.id}',
        facilityName: sup.companyName,
        employeeCode: base.employeeCode,
        supplierId: sup.id,
      );
    } else {
      _current = base;
    }

    _controller.add(_current);
    return _current;
  }

  void dispose() {
    _controller.close();
  }
}

/// Drift-backed MasterDataRepository enforcing supplier isolation and RBAC
/// directly inside repository queries (not only in UI navigation).
class DriftMasterDataRepository implements MasterDataRepository {
  DriftMasterDataRepository(this._db);
  final AppDatabase _db;

  @override
  Future<void> seedIfEmpty() async {
    final count = await _db.masterDataDao.countSuppliers();
    if (count > 0) return;

    await _db.masterDataDao.seedStage1MasterData(
      users: SyntheticSeedData.userCompanions(),
      suppliers: SyntheticSeedData.supplierCompanions(),
      materials: SyntheticSeedData.materialCompanions(),
      locations: SyntheticSeedData.locationCompanions(),
      auditEvents: SyntheticSeedData.auditCompanions(),
    );
  }

  @override
  Stream<List<Supplier>> watchSuppliers(UserProfile actor) {
    final scopedSupplierId =
        actor.role == UserRole.supplier ? (actor.supplierId ?? '') : null;

    return _db.masterDataDao
        .watchSuppliers(scopedSupplierId: scopedSupplierId)
        .map(
          (rows) => rows
              .map(
                (r) => Supplier(
                  id: r.id,
                  code: r.code,
                  companyName: r.companyName,
                  contactName: r.contactName,
                  contactEmail: r.contactEmail,
                  contactPhone: r.contactPhone,
                  city: r.city,
                  state: r.state,
                  categories: List<String>.from(
                    jsonDecode(r.categoriesJson) as List<dynamic>,
                  ),
                  isActive: r.isActive,
                  onTimeRatePercent: r.onTimeRatePercent,
                  qualityAcceptancePercent: r.qualityAcceptancePercent,
                  totalDeliveries: r.totalDeliveries,
                  updatedAt: r.updatedAt,
                  version: r.version,
                  syncStatus: SyncStatus.fromKey(r.syncStatus),
                ),
              )
              .toList(),
        );
  }

  @override
  Stream<List<MaterialItem>> watchMaterials(UserProfile actor) {
    final scopedSupplierId =
        actor.role == UserRole.supplier ? (actor.supplierId ?? '') : null;

    return _db.masterDataDao
        .watchMaterials(scopedSupplierId: scopedSupplierId)
        .map(
          (rows) => rows
              .map(
                (r) => MaterialItem(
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
                ),
              )
              .toList(),
        );
  }

  @override
  Stream<List<WarehouseLocation>> watchStorageLocations(UserProfile actor) {
    // Suppliers must never access internal warehouse bin locations.
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canViewInternalWarehouse,
      'view internal warehouse storage locations',
    );

    return _db.masterDataDao.watchStorageLocations().map(
          (rows) => rows
              .map(
                (r) => WarehouseLocation(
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
                ),
              )
              .toList(),
        );
  }
}

/// Drift-backed AuditRepository enforcing internal-only visibility.
class DriftAuditRepository implements AuditRepository {
  DriftAuditRepository(this._db);
  final AppDatabase _db;

  @override
  Stream<List<AuditEvent>> watchAuditEvents(UserProfile actor) {
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canViewInternalAudit,
      'view internal audit trail',
    );

    return _db.masterDataDao.watchAuditEvents().map(
          (rows) => rows
              .map(
                (r) => AuditEvent(
                  id: r.id,
                  eventId: r.eventId,
                  occurredAt: r.occurredAt,
                  actorUid: r.actorUid,
                  actorName: r.actorName,
                  actorRole: UserRole.fromKey(r.actorRole),
                  facilityId: r.facilityId,
                  supplierId: r.supplierId,
                  action: r.action,
                  entityType: r.entityType,
                  entityId: r.entityId,
                  entityRef: r.entityRef,
                  details: r.details,
                  syncStatus: SyncStatus.fromKey(r.syncStatus),
                ),
              )
              .toList(),
        );
  }

  @override
  Future<void> recordAuditEvent(AuditEvent event) async {
    await _db.masterDataDao.insertAuditEvent(
      AuditEventsTableCompanion.insert(
        id: event.id,
        eventId: event.eventId,
        occurredAt: event.occurredAt,
        actorUid: event.actorUid,
        actorName: event.actorName,
        actorRole: event.actorRole.storageKey,
        facilityId: event.facilityId,
        supplierId: Value(event.supplierId),
        action: event.action,
        entityType: event.entityType,
        entityId: event.entityId,
        entityRef: event.entityRef,
        details: event.details,
        syncStatus: Value(event.syncStatus.key),
      ),
    );
  }
}

/// Placeholder WarehouseRepository illustrating repository-level RBAC and
/// segregation guarantees before Stage 3/4 Drift inventory tables are added.
class MockWarehouseRepository implements WarehouseRepository {
  MockWarehouseRepository(this._ledgerGuard);

  final StockMovementLedgerGuard _ledgerGuard;
  final List<InventoryLot> _lots = [];
  final List<QuarantineRecord> _quarantined = [];
  final List<StockMovement> _movements = [];

  @override
  Stream<List<InventoryLot>> watchInventoryLots(UserProfile actor) {
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canViewInternalWarehouse,
      'view internal warehouse inventory',
    );
    return Stream.value(List.unmodifiable(_lots));
  }

  @override
  Stream<List<QuarantineRecord>> watchQuarantineRecords(UserProfile actor) {
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canViewInternalQuarantine,
      'view internal quarantine records',
    );
    return Stream.value(List.unmodifiable(_quarantined));
  }

  @override
  Stream<List<StockMovement>> watchStockMovements(UserProfile actor) {
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canViewInternalWarehouse,
      'view internal stock movement ledger',
    );
    return Stream.value(List.unmodifiable(_movements));
  }

  void seedTestInventory({
    List<InventoryLot> lots = const [],
    List<QuarantineRecord> quarantined = const [],
  }) {
    _lots
      ..clear()
      ..addAll(lots);
    _quarantined
      ..clear()
      ..addAll(quarantined);
  }

  @override
  Future<void> assignWarehousePutaway({
    required UserProfile actor,
    required String eventId,
    required String lotId,
    required String targetLocationId,
    required String operatorNote,
  }) async {
    RoleSecurityGuard.assertPermission(
      actor,
      (p) => p.canAssignPutaway,
      'assign warehouse putaway',
    );

    final lotIdx = _lots.indexWhere((l) => l.id == lotId);
    if (lotIdx < 0) {
      throw const DomainValidationException(['Inventory lot not found.']);
    }
    final lot = _lots[lotIdx];

    final targetLoc = SyntheticSeedData.warehouseLocations.firstWhere(
      (loc) => loc.id == targetLocationId,
      orElse: () => throw const DomainValidationException([
        'Target warehouse location does not exist.',
      ]),
    );

    final check = validateWarehousePutaway(
      lot: lot,
      targetLocation: targetLoc,
      facilityId: actor.facilityId,
    );
    if (!check.valid) {
      throw DomainValidationException(check.errors);
    }

    final movement = StockMovement(
      eventId: eventId,
      materialId: lot.materialId,
      shipmentId: lot.shipmentId,
      shipmentRef: lot.shipmentRef,
      facilityId: lot.facilityId,
      fromLocationCode: lot.locationCode,
      toLocationCode: targetLoc.code,
      quantityDelta: lot.quantity,
      unit: lot.unit,
      movementType: MovementType.putaway,
      performedBy: actor.name,
      occurredAt: DateTime.now().toUtc(),
      note: operatorNote.trim().isEmpty
          ? 'Putaway into ${targetLoc.code}'
          : operatorNote.trim(),
      lotId: lot.id,
    );

    // Prevent duplicate append-only ledger entry before mutating lot state.
    _ledgerGuard.recordOrThrow(movement);
    _movements.insert(0, movement);

    _lots[lotIdx] = InventoryLot(
      id: lot.id,
      materialId: lot.materialId,
      shipmentId: lot.shipmentId,
      shipmentRef: lot.shipmentRef,
      facilityId: lot.facilityId,
      locationId: targetLoc.id,
      locationCode: targetLoc.code,
      quantity: lot.quantity,
      unit: lot.unit,
      status: InventoryLotStatus.available,
      discrepancyNote: lot.discrepancyNote,
      updatedAt: DateTime.now().toUtc(),
      version: lot.version + 1,
    );
  }
}
