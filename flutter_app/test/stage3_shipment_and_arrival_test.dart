import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:materialiq/core/constants/app_roles.dart';
import 'package:materialiq/core/constants/storage_locations.dart';
import 'package:materialiq/core/errors/app_exception.dart';
import 'package:materialiq/data/repositories/drift_po_packing_repositories.dart';
import 'package:materialiq/data/repositories/drift_shipment_repository.dart';
import 'package:materialiq/data/repositories/mock_repositories.dart';
import 'package:materialiq/data/seed/synthetic_seed_data.dart';
import 'package:materialiq/database/app_database.dart';
import 'package:materialiq/domain/models/domain_models.dart';
import 'package:materialiq/domain/rules/materialiq_rules.dart';
import 'package:materialiq/services/remote/erp_tat_gateways.dart';
import 'package:path/path.dart' as p;

class _SpyTatGateway implements TatTelemetryGateway {
  final List<({String shipmentId, int turnaroundMinutes})> published = [];

  @override
  bool get isLiveTatConnected => false;

  @override
  Future<TatPublishOutcome> publishVehicleTat({
    required String shipmentId,
    required String vehicleNumber,
    required DateTime gateInAt,
    required DateTime gateExitAt,
    required int turnaroundMinutes,
  }) async {
    published.add((
      shipmentId: shipmentId,
      turnaroundMinutes: turnaroundMinutes,
    ));
    return TatPublishOutcome.recordedOfflineMock;
  }
}
void main() {
  late AppDatabase db;
  late DriftMasterDataRepository masterRepo;
  late DriftShipmentRepository shipmentRepo;
  late _SpyTatGateway spyTatGateway;

  UserProfile userFor(
    UserRole role, {
    String? supplierId,
    String? facilityId,
    String? facilityName,
  }) {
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
    if (facilityId != null) {
      return UserProfile(
        id: base.id,
        name: base.name,
        role: base.role,
        title: base.title,
        facilityId: facilityId,
        facilityName: facilityName ?? base.facilityName,
        employeeCode: base.employeeCode,
        supplierId: base.supplierId,
      );
    }
    return base;
  }

  Shipment makeShipment({
    required String id,
    required String shipmentRef,
    required String qrIdentifier,
    required int dispatchedQuantity,
    String poId = 'PO-2026-7734',
    String poNumber = 'PO-AL-2026-7734',
    String supplierId = 'SUP-01',
    String materialId = 'MAT-103',
    String facilityId = 'FAC-HSR-02',
    String destinationFacility = 'Hosur Chassis Plant (Plant 2)',
  }) {
    final dispatch = DateTime.utc(2026, 12, 2, 8, 0);
    return Shipment(
      id: id,
      shipmentRef: shipmentRef,
      poId: poId,
      poNumber: poNumber,
      supplierId: supplierId,
      facilityId: facilityId,
      destinationFacility: destinationFacility,
      stage: ShipmentStage.dispatched,
      dispatchDate: dispatch,
      expectedDeliveryDate: DateTime.utc(2026, 12, 4, 14, 0),
      carrierName: 'Southern Freight Carriers',
      vehicleNumber: 'TN-22-CQ-4812',
      driverName: 'Murugan S.',
      driverPhone: '+91 98400 11223',
      materialId: materialId,
      expectedQuantity: dispatchedQuantity,
      dispatchedQuantity: dispatchedQuantity,
      acceptedQuantity: 0,
      rejectedQuantity: 0,
      unit: 'PCS',
      packageCount: 3,
      qrIdentifier: qrIdentifier,
      updatedAt: dispatch,
    );
  }

  group('Phase 2.3: Shipments, Dock Arrival & Vehicle TAT (Drift + RBAC)', () {
    setUp(() async {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      masterRepo = DriftMasterDataRepository(db);
      spyTatGateway = _SpyTatGateway();
      shipmentRepo = DriftShipmentRepository(db, tatGateway: spyTatGateway);
      await masterRepo.seedIfEmpty();
      await shipmentRepo.seedIfEmpty();
    });

    tearDown(() async {
      await db.close();
    });

    test(
      'supports multiple partial shipments against one PO and blocks over-dispatch & duplicates',
      () async {
        final supplier1 = userFor(UserRole.supplier, supplierId: 'SUP-01');
        final admin = userFor(
          UserRole.administrator,
          facilityId: 'FAC-HSR-02',
          facilityName: 'Hosur Chassis Plant (Plant 2)',
        );

        // PO-2026-7734 has orderedQuantity = 60 and status = packingAcknowledged
        final part1 = await shipmentRepo.createShipment(
          actor: supplier1,
          eventId: 'EVT-SHP-PART-1',
          shipment: makeShipment(
            id: 'SHP-7734-A',
            shipmentRef: 'SHP-2026-0901',
            qrIdentifier: 'QR-SHP-0901-MAT103',
            dispatchedQuantity: 30,
          ),
        );
        expect(part1.poId, equals('PO-2026-7734'));
        expect(part1.checkpoints.length, equals(1));

        // PO transitioned from packingAcknowledged -> dispatched
        final poRepo = DriftPurchaseOrderRepository(db);
        final updatedPo = await poRepo.getPurchaseOrderById(
          supplier1,
          'PO-2026-7734',
        );
        expect(updatedPo!.status, equals(PurchaseOrderStatus.dispatched));

        // Second partial shipment (30 PCS) against the same PO succeeds
        final part2 = await shipmentRepo.createShipment(
          actor: supplier1,
          eventId: 'EVT-SHP-PART-2',
          shipment: makeShipment(
            id: 'SHP-7734-B',
            shipmentRef: 'SHP-2026-0902',
            qrIdentifier: 'QR-SHP-0902-MAT103',
            dispatchedQuantity: 30,
          ),
        );
        expect(part2.id, equals('SHP-7734-B'));

        final poShipments =
            await shipmentRepo.watchShipmentsForPo(admin, 'PO-2026-7734').first;
        expect(poShipments.length, equals(2));

        // Third shipment pushing cumulative > 60 * 1.1 (66) is blocked
        await expectLater(
          shipmentRepo.createShipment(
            actor: supplier1,
            eventId: 'EVT-SHP-OVER',
            shipment: makeShipment(
              id: 'SHP-7734-C',
              shipmentRef: 'SHP-2026-0903',
              qrIdentifier: 'QR-SHP-0903-MAT103',
              dispatchedQuantity: 10,
            ),
          ),
          throwsA(isA<DomainValidationException>()),
        );

        // Duplicate shipmentRef blocked
        await expectLater(
          shipmentRepo.createShipment(
            actor: supplier1,
            eventId: 'EVT-SHP-DUP-REF',
            shipment: makeShipment(
              id: 'SHP-DUP-1',
              shipmentRef: 'SHP-2026-0901',
              qrIdentifier: 'QR-SHP-UNIQ-99',
              dispatchedQuantity: 5,
            ),
          ),
          throwsA(isA<DomainValidationException>()),
        );

        // Duplicate QR identifier blocked
        await expectLater(
          shipmentRepo.createShipment(
            actor: supplier1,
            eventId: 'EVT-SHP-DUP-QR',
            shipment: makeShipment(
              id: 'SHP-DUP-2',
              shipmentRef: 'SHP-2026-0999',
              qrIdentifier: 'QR-SHP-0901-MAT103',
              dispatchedQuantity: 5,
            ),
          ),
          throwsA(isA<DomainValidationException>()),
        );

        // Duplicate eventId blocked
        await expectLater(
          shipmentRepo.createShipment(
            actor: supplier1,
            eventId: 'EVT-SHP-PART-1',
            shipment: makeShipment(
              id: 'SHP-DUP-EVT',
              shipmentRef: 'SHP-2026-0998',
              qrIdentifier: 'QR-SHP-0998-MAT103',
              dispatchedQuantity: 1,
            ),
          ),
          throwsA(isA<DuplicateEventException>()),
        );
      },
    );

    test(
      'records dock arrival, checkpoint history, delay events, and computes vehicle TAT',
      () async {
        final warehouseOp = userFor(UserRole.warehouseOperator);
        final qcInspector = userFor(UserRole.qualityInspector);
        final procurement = userFor(UserRole.procurementOfficer);

        // Report delay on inTransit SHP-01
        final delayed = await shipmentRepo.reportShipmentDelay(
          actor: procurement,
          eventId: 'EVT-DELAY-01',
          shipmentId: 'SHP-01',
          reason: 'Toll plaza traffic near Krishnagiri.',
          newExpectedDeliveryDate: DateTime.utc(2026, 12, 2, 10, 0),
        );
        expect(delayed.isDelayed, isTrue);
        expect(delayed.checkpoints.any((c) => c.isDelayEvent), isTrue);

        // Log dock arrival for SHP-01
        final gateIn = DateTime.utc(2026, 12, 1, 9, 0);
        await shipmentRepo.recordDockArrival(
          actor: warehouseOp,
          eventId: 'EVT-ARR-01',
          shipmentId: 'SHP-01',
          dockBay: 'Dock 03',
          podNote: '10 caged pallets unloaded intact.',
          arrivalTime: gateIn,
        );

        final arrivedShipment = await shipmentRepo.getShipmentById(
          warehouseOp,
          'SHP-01',
        );
        expect(arrivedShipment!.stage, equals(ShipmentStage.arrived));
        expect(arrivedShipment.dockBay, equals('Dock 03'));
        expect(arrivedShipment.proofOfDeliveryRef, startsWith('POD-'));

        // Duplicate dock arrival on same shipment blocked
        await expectLater(
          shipmentRepo.recordDockArrival(
            actor: warehouseOp,
            eventId: 'EVT-ARR-01-DUP',
            shipmentId: 'SHP-01',
            dockBay: 'Dock 04',
            podNote: 'Replay',
            arrivalTime: gateIn,
          ),
          throwsA(isA<DomainValidationException>()),
        );

        // Advance stage arrived -> inspectionPending
        final qcReady = await shipmentRepo.advanceShipmentStage(
          actor: warehouseOp,
          eventId: 'EVT-ADV-QC-01',
          shipmentId: 'SHP-01',
          nextStage: ShipmentStage.inspectionPending,
          note: 'Moved to Incoming QC Bay 1.',
        );
        expect(qcReady.stage, equals(ShipmentStage.inspectionPending));
        expect(
          qcReady.checkpoints.last.stage,
          equals(ShipmentStage.inspectionPending),
        );

        // Update vehicle TAT timestamps: verification start -> complete -> gate exit
        final start = DateTime.utc(2026, 12, 1, 9, 15);
        final complete = DateTime.utc(2026, 12, 1, 10, 0);
        final exit = DateTime.utc(2026, 12, 1, 10, 45);

        final tatUpdated = await shipmentRepo.updateVehicleTatTimestamps(
          actor: qcInspector,
          eventId: 'EVT-TAT-01',
          shipmentId: 'SHP-01',
          verificationStartedAt: start,
          verificationCompletedAt: complete,
          gateExitAt: exit,
          notes: 'Verification and unloading completed.',
        );
        expect(tatUpdated.turnaroundMinutes, equals(105));
        expect(spyTatGateway.published.length, equals(1));
        expect(spyTatGateway.published.single.turnaroundMinutes, equals(105));

        // Audit & SyncOutbox entries recorded
        final queued = await db.syncOutboxDao.getQueuedOperations();
        expect(
          queued.map((e) => e.eventId),
          containsAll([
            'EVT-DELAY-01',
            'EVT-ARR-01',
            'EVT-ADV-QC-01',
            'EVT-TAT-01',
          ]),
        );
      },
    );

    test(
      'rejects inconsistent timestamps at domain and SQLite CHECK constraint levels',
      () async {
        final warehouseOp = userFor(UserRole.warehouseOperator);
        final gateIn = DateTime.utc(2026, 12, 1, 10, 0);

        await shipmentRepo.recordDockArrival(
          actor: warehouseOp,
          eventId: 'EVT-ARR-TS-01',
          shipmentId: 'SHP-01',
          dockBay: 'Dock 01',
          podNote: 'Gate in logged',
          arrivalTime: gateIn,
        );

        // Verification start before gate-in blocked
        await expectLater(
          shipmentRepo.updateVehicleTatTimestamps(
            actor: warehouseOp,
            eventId: 'EVT-TAT-BAD-1',
            shipmentId: 'SHP-01',
            verificationStartedAt: DateTime.utc(2026, 12, 1, 9, 30),
          ),
          throwsA(isA<DomainValidationException>()),
        );

        // Gate exit without verification completion blocked
        await expectLater(
          shipmentRepo.updateVehicleTatTimestamps(
            actor: warehouseOp,
            eventId: 'EVT-TAT-BAD-2',
            shipmentId: 'SHP-01',
            gateExitAt: DateTime.utc(2026, 12, 1, 11, 0),
          ),
          throwsA(isA<DomainValidationException>()),
        );

        // Pure TAT calculation helper rejects gateExit < gateIn
        expect(
          () => calculateVehicleTatMinutes(
            gateInAt: gateIn,
            gateExitAt: DateTime.utc(2026, 12, 1, 9, 0),
          ),
          throwsA(isA<DomainValidationException>()),
        );

        // SQLite CHECK constraint blocks gate_exit_at without verification_completed_at
        await expectLater(
          db.shipmentDao.insertVehicleArrival(
            VehicleArrivalsTableCompanion.insert(
              id: 'ARR-SQL-BAD',
              shipmentId: 'SHP-01',
              poId: 'PO-2026-7721',
              supplierId: 'SUP-04',
              facilityId: StorageLocations.defaultFacilityId,
              vehicleNumber: 'TN-01-AA-1111',
              driverName: 'Test',
              driverPhone: '+91 99999 00000',
              dockBay: 'Dock 01',
              gateInAt: gateIn,
              podRef: 'POD-BAD',
              recordedBy: 'Tester',
              updatedAt: gateIn,
            ),
          ),
          throwsA(isA<SqliteException>()),
        );
      },
    );

    test(
      'enforces supplier isolation and role permissions across shipments and arrivals',
      () async {
        final supplier1 = userFor(UserRole.supplier, supplierId: 'SUP-01');
        final supplier4 = userFor(UserRole.supplier, supplierId: 'SUP-04');
        final qcInspector = userFor(UserRole.qualityInspector);
        final procurement = userFor(UserRole.procurementOfficer);

        // SUP-04 sees only SHP-01; SUP-01 sees 0 seeded shipments
        final sup4Shipments =
            await shipmentRepo.watchShipments(supplier4).first;
        expect(sup4Shipments.length, equals(1));
        expect(sup4Shipments.single.id, equals('SHP-01'));

        final sup1Shipments =
            await shipmentRepo.watchShipments(supplier1).first;
        expect(sup1Shipments, isEmpty);

        // SUP-01 blocked from reading SUP-04's shipment by ID or QR
        await expectLater(
          shipmentRepo.getShipmentById(supplier1, 'SHP-01'),
          throwsA(isA<SupplierScopeViolationException>()),
        );
        await expectLater(
          shipmentRepo.lookupByQrCode(supplier1, 'QR-SHP-0898-MAT104'),
          throwsA(isA<SupplierScopeViolationException>()),
        );

        // SUP-01 blocked from viewing SUP-02's vehicle arrival
        final sup1Arrivals =
            await shipmentRepo.watchVehicleArrivals(supplier1).first;
        expect(sup1Arrivals, isEmpty);

        // QC Inspector & Procurement & Supplier cannot record dock arrival
        for (final unauthorized in [qcInspector, procurement, supplier4]) {
          await expectLater(
            shipmentRepo.recordDockArrival(
              actor: unauthorized,
              eventId: 'EVT-UNAUTH-${unauthorized.role.name}',
              shipmentId: 'SHP-01',
              dockBay: 'Dock 01',
              podNote: 'Blocked',
            ),
            throwsA(isA<UnauthorizedRoleException>()),
          );
        }

        // Supplier cannot update internal vehicle TAT timestamps
        await expectLater(
          shipmentRepo.updateVehicleTatTimestamps(
            actor: supplier4,
            eventId: 'EVT-TAT-SUP-BLOCK',
            shipmentId: 'SHP-02',
            verificationCompletedAt: DateTime.utc(2026, 12, 1, 9, 30),
          ),
          throwsA(isA<UnauthorizedRoleException>()),
        );
      },
    );

    test(
      'DAO updateShipment and updateVehicleArrival enforce expectedVersion optimistic concurrency',
      () async {
        final warehouseOp = userFor(UserRole.warehouseOperator);
        final shipment = await shipmentRepo.getShipmentById(warehouseOp, 'SHP-01');
        expect(shipment, isNotNull);
        final initialShipmentVersion = shipment!.version;

        // Current-version shipment update succeeds
        final shipUpdated = await db.shipmentDao.updateShipment(
          shipment.id,
          facilityId: shipment.facilityId,
          expectedVersion: initialShipmentVersion,
          companion: ShipmentsTableCompanion(
            stage: Value(ShipmentStage.arrived.name),
            version: Value(initialShipmentVersion + 1),
            updatedAt: Value(DateTime.utc(2026, 12, 1, 10, 0)),
          ),
        );
        expect(shipUpdated, equals(1));

        // Stale-version shipment update affects 0 rows
        final staleShipUpdated = await db.shipmentDao.updateShipment(
          shipment.id,
          facilityId: shipment.facilityId,
          expectedVersion: initialShipmentVersion,
          companion: ShipmentsTableCompanion(
            stage: Value(ShipmentStage.rejected.name),
            version: Value(initialShipmentVersion + 1),
            updatedAt: Value(DateTime.utc(2026, 12, 1, 10, 5)),
          ),
        );
        expect(staleShipUpdated, equals(0));

        final afterShip =
            await shipmentRepo.getShipmentById(warehouseOp, 'SHP-01');
        expect(afterShip!.version, equals(initialShipmentVersion + 1));
        expect(afterShip.stage, equals(ShipmentStage.arrived));

        // Vehicle arrival optimistic concurrency on seeded ARR-02 (SHP-02)
        final arrival = await shipmentRepo.getVehicleArrivalByShipmentId(
          warehouseOp,
          'SHP-02',
        );
        expect(arrival, isNotNull);
        final initialArrivalVersion = arrival!.version;

        final arrUpdated = await db.shipmentDao.updateVehicleArrival(
          arrival.id,
          facilityId: arrival.facilityId,
          expectedVersion: initialArrivalVersion,
          companion: VehicleArrivalsTableCompanion(
            notes: const Value('Updated TAT notes'),
            version: Value(initialArrivalVersion + 1),
            updatedAt: Value(DateTime.utc(2026, 12, 1, 10, 10)),
          ),
        );
        expect(arrUpdated, equals(1));

        final staleArrUpdated = await db.shipmentDao.updateVehicleArrival(
          arrival.id,
          facilityId: arrival.facilityId,
          expectedVersion: initialArrivalVersion,
          companion: VehicleArrivalsTableCompanion(
            notes: const Value('Stale overwrite'),
            version: Value(initialArrivalVersion + 1),
            updatedAt: Value(DateTime.utc(2026, 12, 1, 10, 15)),
          ),
        );
        expect(staleArrUpdated, equals(0));

        final afterArr = await shipmentRepo.getVehicleArrivalByShipmentId(
          warehouseOp,
          'SHP-02',
        );
        expect(afterArr!.version, equals(initialArrivalVersion + 1));
        expect(afterArr.notes, equals('Updated TAT notes'));
      },
    );

    test(
      'failed TAT update rolls back and does not publish telemetry',
      () async {
        final admin = userFor(UserRole.administrator);
        const eventId = 'EVT-TAT-FAIL-TELEMETRY';
        final auditCountBefore =
    (await db.select(db.auditEventsTable).get()).length;

        await db.customStatement('''
          CREATE TEMP TRIGGER block_vehicle_arrival_update
          BEFORE UPDATE ON vehicle_arrivals_table
          BEGIN
            SELECT RAISE(IGNORE);
          END;
        ''');

        try {
          await expectLater(
            shipmentRepo.updateVehicleTatTimestamps(
              actor: admin,
              eventId: eventId,
              shipmentId: 'SHP-02',
              verificationStartedAt: DateTime.utc(2026, 12, 1, 10, 0),
            ),
            throwsA(isA<InvalidStateTransitionException>()),
          );
        } finally {
          await db.customStatement(
            'DROP TRIGGER IF EXISTS block_vehicle_arrival_update;',
          );
        }

        expect(spyTatGateway.published, isEmpty);

        final queued = await db.syncOutboxDao.getQueuedOperations();
        expect(queued.map((e) => e.eventId), isNot(contains(eventId)));

               final audits = await db.select(db.auditEventsTable).get();
        expect(audits.length, equals(auditCountBefore));
      },
    );
  });

  group('Phase 2.3: Schema Migration v2 -> v3', () {
    test(
      'migrates existing v2 database to v3 preserving Stage 1 & 2 data and creating Stage 3 tables & indexes',
      () async {
        final tempDir = Directory.systemTemp.createTempSync('materialiq_v3_');
        addTearDown(() {
          if (tempDir.existsSync()) {
            tempDir.deleteSync(recursive: true);
          }
        });
        final dbFile = File(p.join(tempDir.path, 'v2_to_v3.sqlite'));

        final migratedDb = AppDatabase.forTesting(
          NativeDatabase(
            dbFile,
            setup: (rawDb) {
              final sqliteDb = rawDb as dynamic;
              if (sqliteDb.userVersion == 0) {
                sqliteDb.execute('''
                  CREATE TABLE users_table (
                    id TEXT NOT NULL PRIMARY KEY,
                    employee_code TEXT NOT NULL UNIQUE,
                    name TEXT NOT NULL,
                    role TEXT NOT NULL,
                    title TEXT NOT NULL,
                    facility_id TEXT NOT NULL,
                    facility_name TEXT NOT NULL,
                    supplier_id TEXT NULL,
                    is_active INTEGER NOT NULL DEFAULT 1,
                    updated_at INTEGER NOT NULL
                  );
                ''');
                sqliteDb.execute('''
                  CREATE TABLE suppliers_table (
                    id TEXT NOT NULL PRIMARY KEY,
                    code TEXT NOT NULL UNIQUE,
                    company_name TEXT NOT NULL,
                    contact_name TEXT NOT NULL,
                    contact_email TEXT NOT NULL,
                    contact_phone TEXT NOT NULL,
                    city TEXT NOT NULL,
                    state TEXT NOT NULL,
                    categories_json TEXT NOT NULL,
                    is_active INTEGER NOT NULL DEFAULT 1,
                    on_time_rate_percent REAL NOT NULL,
                    quality_acceptance_percent REAL NOT NULL,
                    total_deliveries INTEGER NOT NULL,
                    version INTEGER NOT NULL DEFAULT 1,
                    updated_at INTEGER NOT NULL,
                    sync_status TEXT NOT NULL DEFAULT 'synced',
                    last_synced_at INTEGER NULL
                  );
                ''');
                sqliteDb.execute('''
                  CREATE TABLE warehouse_locations_table (
                    id TEXT NOT NULL PRIMARY KEY,
                    facility_id TEXT NOT NULL,
                    code TEXT NOT NULL UNIQUE,
                    zone_type TEXT NOT NULL,
                    is_active INTEGER NOT NULL DEFAULT 1,
                    capacity_units INTEGER NULL,
                    updated_at INTEGER NOT NULL,
                    sync_status TEXT NOT NULL DEFAULT 'synced'
                  );
                ''');
                sqliteDb.execute('''
                  CREATE TABLE materials_table (
                    id TEXT NOT NULL PRIMARY KEY,
                    material_code TEXT NOT NULL UNIQUE,
                    name TEXT NOT NULL,
                    category TEXT NOT NULL,
                    description TEXT NOT NULL,
                    specifications TEXT NOT NULL,
                    unit_of_measurement TEXT NOT NULL,
                    supplier_id TEXT NOT NULL REFERENCES suppliers_table (id),
                    expected_quantity INTEGER NOT NULL,
                    qr_identifier TEXT NOT NULL UNIQUE,
                    packing_instruction_id TEXT NOT NULL,
                    default_location_id TEXT NOT NULL REFERENCES warehouse_locations_table (id),
                    facility_id TEXT NOT NULL,
                    version INTEGER NOT NULL DEFAULT 1,
                    updated_at INTEGER NOT NULL,
                    sync_status TEXT NOT NULL DEFAULT 'synced',
                    last_synced_at INTEGER NULL
                  );
                ''');
                sqliteDb.execute('''
                  CREATE TABLE sync_outbox_table (
                    event_id TEXT NOT NULL PRIMARY KEY,
                    aggregate_type TEXT NOT NULL,
                    aggregate_id TEXT NOT NULL,
                    operation_type TEXT NOT NULL,
                    payload_json TEXT NOT NULL,
                    base_version INTEGER NOT NULL DEFAULT 1,
                    status TEXT NOT NULL DEFAULT 'queued',
                    retry_count INTEGER NOT NULL DEFAULT 0,
                    next_attempt_at INTEGER NULL,
                    last_error TEXT NULL,
                    created_at INTEGER NOT NULL
                  );
                ''');
                sqliteDb.execute('''
                  CREATE TABLE audit_events_table (
                    id TEXT NOT NULL PRIMARY KEY,
                    event_id TEXT NOT NULL UNIQUE,
                    occurred_at INTEGER NOT NULL,
                    actor_uid TEXT NOT NULL,
                    actor_name TEXT NOT NULL,
                    actor_role TEXT NOT NULL,
                    facility_id TEXT NOT NULL,
                    supplier_id TEXT NULL,
                    action TEXT NOT NULL,
                    entity_type TEXT NOT NULL,
                    entity_id TEXT NOT NULL,
                    entity_ref TEXT NOT NULL,
                    details TEXT NOT NULL,
                    sync_status TEXT NOT NULL DEFAULT 'pending_create'
                  );
                ''');
                sqliteDb.execute('''
                  CREATE TABLE packing_instructions_table (
                    id TEXT NOT NULL PRIMARY KEY,
                    code TEXT NOT NULL UNIQUE,
                    material_id TEXT NOT NULL REFERENCES materials_table (id),
                    title TEXT NOT NULL,
                    revision TEXT NOT NULL,
                    effective_date INTEGER NOT NULL,
                    steps_json TEXT NOT NULL,
                    required_materials_json TEXT NOT NULL,
                    handling_precautions_json TEXT NOT NULL,
                    stacking_restrictions TEXT NOT NULL,
                    transport_requirements TEXT NOT NULL,
                    document_ref TEXT NOT NULL,
                    photo_caption TEXT NOT NULL,
                    is_active INTEGER NOT NULL DEFAULT 1,
                    version INTEGER NOT NULL DEFAULT 1,
                    updated_at INTEGER NOT NULL,
                    sync_status TEXT NOT NULL DEFAULT 'synced'
                  );
                ''');
                sqliteDb.execute('''
                  CREATE TABLE purchase_orders_table (
                    id TEXT NOT NULL PRIMARY KEY,
                    po_number TEXT NOT NULL UNIQUE,
                    supplier_id TEXT NOT NULL REFERENCES suppliers_table (id),
                    facility_id TEXT NOT NULL,
                    facility_name TEXT NOT NULL,
                    material_id TEXT NOT NULL REFERENCES materials_table (id),
                    ordered_quantity INTEGER NOT NULL,
                    unit TEXT NOT NULL,
                    required_by_date INTEGER NOT NULL,
                    issued_date INTEGER NOT NULL,
                    packing_instruction_id TEXT NOT NULL REFERENCES packing_instructions_table (id),
                    status TEXT NOT NULL DEFAULT 'open',
                    is_urgent INTEGER NOT NULL DEFAULT 0,
                    version INTEGER NOT NULL DEFAULT 1,
                    updated_at INTEGER NOT NULL,
                    sync_status TEXT NOT NULL DEFAULT 'synced'
                  );
                ''');
                sqliteDb.execute('''
                  CREATE TABLE packing_acknowledgements_table (
                    id TEXT NOT NULL PRIMARY KEY,
                    event_id TEXT NOT NULL UNIQUE,
                    instruction_id TEXT NOT NULL REFERENCES packing_instructions_table (id),
                    po_id TEXT NOT NULL REFERENCES purchase_orders_table (id),
                    supplier_id TEXT NOT NULL REFERENCES suppliers_table (id),
                    acknowledged_by TEXT NOT NULL,
                    acknowledged_at INTEGER NOT NULL,
                    revision_acknowledged TEXT NOT NULL,
                    notes TEXT NOT NULL DEFAULT '',
                    sync_status TEXT NOT NULL DEFAULT 'pending_create',
                    UNIQUE (po_id, instruction_id, revision_acknowledged)
                  );
                ''');

                // Insert pre-existing v2 data
                sqliteDb.execute('''
                  INSERT INTO suppliers_table (
                    id, code, company_name, contact_name, contact_email,
                    contact_phone, city, state, categories_json, is_active,
                    on_time_rate_percent, quality_acceptance_percent,
                    total_deliveries, version, updated_at, sync_status
                  ) VALUES (
                    'SUP-01', 'VND-KPF-101', 'Kaveri Precision Forgings Pvt Ltd',
                    'Arvind Subramanian', 'dispatch.demo@kaveriforgings.example',
                    '+91 98401 44120', 'Hosur', 'Tamil Nadu',
                    '["Powertrain"]', 1, 94.0, 97.4, 68, 1, 1764576000, 'synced'
                  );
                ''');
                sqliteDb.execute('''
                  INSERT INTO warehouse_locations_table (
                    id, facility_id, code, zone_type, is_active, capacity_units,
                    updated_at, sync_status
                  ) VALUES (
                    'LOC-A1-02', 'FAC-ENN-01', 'BAY-A1 / RACK-04 / BIN-02',
                    'storage', 1, 120, 1761955200, 'synced'
                  );
                ''');
                sqliteDb.execute('''
                  INSERT INTO materials_table (
                    id, material_code, name, category, description,
                    specifications, unit_of_measurement, supplier_id,
                    expected_quantity, qr_identifier, packing_instruction_id,
                    default_location_id, facility_id, version, updated_at, sync_status
                  ) VALUES (
                    'MAT-101', 'AL-PT-4402', '6-Cylinder Forged Steel Crankshaft',
                    'Powertrain', 'Forged crankshaft', '42CrMo4', 'PCS',
                    'SUP-01', 40, 'QR-MAT-ALPT4402-2026', 'PKG-01',
                    'LOC-A1-02', 'FAC-ENN-01', 1, 1764321300, 'synced'
                  );
                ''');
                sqliteDb.execute('''
                  INSERT INTO packing_instructions_table (
                    id, code, material_id, title, revision, effective_date,
                    steps_json, required_materials_json, handling_precautions_json,
                    stacking_restrictions, transport_requirements, document_ref,
                    photo_caption, is_active, version, updated_at, sync_status
                  ) VALUES (
                    'PKG-01', 'SOP-PKG-PT-01', 'MAT-101', 'Crankshaft VCI',
                    'Rev 3.2', 1760486400, '["Wrap"]', '["VCI"]', '["Dry"]',
                    'Max 2', 'Covered', 'DOC-1', 'Crate', 1, 1, 1760486400, 'synced'
                  );
                ''');
                sqliteDb.execute('''
                  INSERT INTO purchase_orders_table (
                    id, po_number, supplier_id, facility_id, facility_name,
                    material_id, ordered_quantity, unit, required_by_date,
                    issued_date, packing_instruction_id, status, is_urgent,
                    version, updated_at, sync_status
                  ) VALUES (
                    'PO-MIG-V2', 'PO-AL-MIG-V2', 'SUP-01', 'FAC-ENN-01',
                    'Ennore Receiving Hub (Plant 1)', 'MAT-101', 40, 'PCS',
                    1765756800, 1764547200, 'PKG-01', 'packingAcknowledged',
                    0, 1, 1764547200, 'synced'
                  );
                ''');
                sqliteDb.execute('PRAGMA user_version = 2;');
              }
            },
          ),
        );

        try {
          final versionRow =
              await migratedDb.customSelect('PRAGMA user_version').getSingle();
          expect(
            versionRow.read<int>('user_version'),
            equals(migratedDb.schemaVersion),
          );

          // Existing v2 PO preserved
          final admin = userFor(UserRole.administrator);
          final migPoRepo = DriftPurchaseOrderRepository(migratedDb);
          final pos = await migPoRepo.watchPurchaseOrders(admin).first;
          expect(pos.length, equals(1));
          expect(pos.single.id, equals('PO-MIG-V2'));

          // Verify Stage 3 tables & indexes exist
          final masterRows =
              await migratedDb
                  .customSelect(
                    "SELECT type, name FROM sqlite_master WHERE type IN ('table', 'index')",
                  )
                  .get();
          final names = masterRows.map((r) => r.read<String>('name')).toSet();
          expect(
            names,
            containsAll([
              'shipments_table',
              'shipment_checkpoints_table',
              'vehicle_arrivals_table',
              'idx_shipments_po',
              'idx_shipments_supplier',
              'idx_shipments_material',
              'idx_shipments_stage',
              'idx_shipments_facility',
              'idx_shipment_checkpoints_shipment',
              'idx_shipment_checkpoints_supplier',
              'idx_vehicle_arrivals_shipment',
              'idx_vehicle_arrivals_po',
              'idx_vehicle_arrivals_supplier',
              'idx_vehicle_arrivals_vehicle',
            ]),
          );

          // Stage 3 operations work on migrated v3 database
          final migShipRepo = DriftShipmentRepository(migratedDb);
          final supplier1 = userFor(UserRole.supplier, supplierId: 'SUP-01');
          final warehouseOp = userFor(UserRole.warehouseOperator);

          final created = await migShipRepo.createShipment(
            actor: supplier1,
            eventId: 'EVT-MIG3-SHP',
            shipment: makeShipment(
              id: 'SHP-MIG-01',
              shipmentRef: 'SHP-2026-MIG-01',
              qrIdentifier: 'QR-SHP-MIG-01',
              dispatchedQuantity: 40,
              poId: 'PO-MIG-V2',
              poNumber: 'PO-AL-MIG-V2',
              materialId: 'MAT-101',
              facilityId: 'FAC-ENN-01',
              destinationFacility: 'Ennore Receiving Hub (Plant 1)',
            ),
          );
          expect(created.id, equals('SHP-MIG-01'));

          await migShipRepo.recordDockArrival(
            actor: warehouseOp,
            eventId: 'EVT-MIG3-ARR',
            shipmentId: 'SHP-MIG-01',
            dockBay: 'Dock 01',
            podNote: 'Arrived on migrated DB',
            arrivalTime: DateTime.utc(2026, 12, 3, 9, 0),
          );
          final arrival = await migShipRepo.getVehicleArrivalByShipmentId(
            warehouseOp,
            'SHP-MIG-01',
          );
          expect(arrival, isNotNull);
          expect(arrival!.dockBay, equals('Dock 01'));
        } finally {
          await migratedDb.close();
        }
      },
    );
  });
}
