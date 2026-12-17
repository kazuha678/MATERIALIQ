import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:materialiq/core/constants/app_roles.dart';
import 'package:materialiq/core/constants/storage_locations.dart';
import 'package:materialiq/core/errors/app_exception.dart';
import 'package:materialiq/data/repositories/drift_po_packing_repositories.dart';
import 'package:materialiq/data/repositories/mock_repositories.dart';
import 'package:materialiq/data/seed/synthetic_seed_data.dart';
import 'package:materialiq/database/app_database.dart';
import 'package:materialiq/domain/models/domain_models.dart';
import 'package:materialiq/domain/rules/materialiq_rules.dart';
import 'package:path/path.dart' as p;

void main() {
  late AppDatabase db;
  late DriftMasterDataRepository masterRepo;
  late DriftPackingStandardsRepository packingRepo;
  late DriftPurchaseOrderRepository poRepo;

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

  group('Phase 2.2: Purchase Orders & Packing Standards (Drift + RBAC)', () {
    setUp(() async {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      masterRepo = DriftMasterDataRepository(db);
      packingRepo = DriftPackingStandardsRepository(db);
      poRepo = DriftPurchaseOrderRepository(db);
      await masterRepo.seedIfEmpty();
      await poRepo.seedIfEmpty();
    });

    tearDown(() async {
      await db.close();
    });

    test(
      'seeds Stage 2 data and isolates POs, packing instructions, and acks by supplierId',
      () async {
        final admin = userFor(UserRole.administrator);
        final supplier1 = userFor(UserRole.supplier, supplierId: 'SUP-01');
        final supplier2 = userFor(UserRole.supplier, supplierId: 'SUP-02');

        final allInstructions =
            await packingRepo.watchPackingInstructions(admin).first;
        final allPos = await poRepo.watchPurchaseOrders(admin).first;
        final allAcks = await packingRepo.watchAcknowledgements(admin).first;

        expect(allInstructions.length, equals(4));
        expect(allPos.length, equals(3));
        expect(allAcks.length, equals(3));

        final sup1Pos = await poRepo.watchPurchaseOrders(supplier1).first;
        expect(sup1Pos.length, equals(2));
        expect(sup1Pos.every((po) => po.supplierId == 'SUP-01'), isTrue);

        final sup1Instructions =
            await packingRepo.watchPackingInstructions(supplier1).first;
        expect(sup1Instructions.map((i) => i.id).toSet(), equals({'PKG-01', 'PKG-03'}));

        final sup1Acks = await packingRepo.watchAcknowledgements(supplier1).first;
        expect(sup1Acks.length, equals(1));
        expect(sup1Acks.single.poId, equals('PO-2026-7734'));

        // Cross-supplier detail access blocked at repository level
        await expectLater(
          poRepo.getPurchaseOrderById(supplier1, 'PO-2026-7718'),
          throwsA(isA<SupplierScopeViolationException>()),
        );
        await expectLater(
          packingRepo.getPackingInstructionById(supplier1, 'PKG-02'),
          throwsA(isA<SupplierScopeViolationException>()),
        );

        // SUP-02 sees only PO-2026-7718
        final sup2Pos = await poRepo.watchPurchaseOrders(supplier2).first;
        expect(sup2Pos.length, equals(1));
        expect(sup2Pos.single.id, equals('PO-2026-7718'));
      },
    );

    test(
      'creates & updates packing instructions and purchase orders with validation, audit & outbox',
      () async {
        final procurement = userFor(UserRole.procurementOfficer);
        final warehouse = userFor(UserRole.warehouseOperator);
        final supplier1 = userFor(UserRole.supplier, supplierId: 'SUP-01');

        final newInstruction = PackingInstruction(
          id: 'PKG-05',
          code: 'SOP-PKG-PT-05',
          materialId: 'MAT-105',
          title: 'Exhaust Manifold VCI Cushion Crate Standard',
          revision: 'Rev 1.0',
          effectiveDate: DateTime.utc(2026, 12, 1),
          steps: const [
            'Insert flange plugs and wrap manifold in VCI sheet.',
            'Seat in molded pulp tray inside palletized crate.',
          ],
          requiredMaterials: const ['VCI Sheet', 'Molded Pulp Tray'],
          handlingPrecautions: const ['Avoid thermal shock or impact on flanges.'],
          stackingRestrictions: 'Max 3 crates high.',
          transportRequirements: 'Dry closed truck.',
          documentRef: 'DOC-STD-PT-2180-R1.0.pdf',
          photoCaption: 'Exhaust manifold crate arrangement.',
          updatedAt: DateTime.utc(2026, 12, 1),
        );

        // Unauthorized role blocked
        await expectLater(
          packingRepo.upsertPackingInstruction(
            actor: warehouse,
            eventId: 'EVT-UNAUTH-PKG',
            instruction: newInstruction,
          ),
          throwsA(isA<UnauthorizedRoleException>()),
        );

        // Procurement creates PKG-05
        final createdInstr = await packingRepo.upsertPackingInstruction(
          actor: procurement,
          eventId: 'EVT-PKG-CREATE-01',
          instruction: newInstruction,
        );
        expect(createdInstr.id, equals('PKG-05'));
        expect(createdInstr.version, equals(1));
        expect(createdInstr.syncStatus, equals(SyncStatus.pendingCreate));

        // Duplicate eventId blocked
        await expectLater(
          packingRepo.upsertPackingInstruction(
            actor: procurement,
            eventId: 'EVT-PKG-CREATE-01',
            instruction: newInstruction,
          ),
          throwsA(isA<DuplicateEventException>()),
        );

        // Create PO referencing SUP-03, MAT-105, PKG-05
        final newPo = PurchaseOrder(
          id: 'PO-2026-7745',
          poNumber: 'PO-AL-2026-7745',
          supplierId: 'SUP-03',
          facilityId: StorageLocations.defaultFacilityId,
          facilityName: StorageLocations.defaultFacilityName,
          materialId: 'MAT-105',
          orderedQuantity: 45,
          unit: 'PCS',
          requiredByDate: DateTime.utc(2026, 12, 12),
          issuedDate: DateTime.utc(2026, 12, 2),
          packingInstructionId: 'PKG-05',
          status: PurchaseOrderStatus.open,
          isUrgent: true,
          updatedAt: DateTime.utc(2026, 12, 2),
        );

        // Supplier cannot create PO
        await expectLater(
          poRepo.createPurchaseOrder(
            actor: supplier1,
            eventId: 'EVT-PO-SUP-BLOCK',
            purchaseOrder: newPo,
          ),
          throwsA(isA<UnauthorizedRoleException>()),
        );

        // Mismatched supplier & material blocked
        final mismatchedPo = PurchaseOrder(
          id: 'PO-BAD-MAT',
          poNumber: 'PO-AL-BAD-01',
          supplierId: 'SUP-01',
          facilityId: StorageLocations.defaultFacilityId,
          facilityName: StorageLocations.defaultFacilityName,
          materialId: 'MAT-105', // Belongs to SUP-03
          orderedQuantity: 10,
          unit: 'PCS',
          requiredByDate: DateTime.utc(2026, 12, 10),
          issuedDate: DateTime.utc(2026, 12, 2),
          packingInstructionId: 'PKG-05',
          status: PurchaseOrderStatus.open,
          isUrgent: false,
          updatedAt: DateTime.utc(2026, 12, 2),
        );
        await expectLater(
          poRepo.createPurchaseOrder(
            actor: procurement,
            eventId: 'EVT-PO-BAD-MAT',
            purchaseOrder: mismatchedPo,
          ),
          throwsA(isA<DomainValidationException>()),
        );

        final savedPo = await poRepo.createPurchaseOrder(
          actor: procurement,
          eventId: 'EVT-PO-CREATE-01',
          purchaseOrder: newPo,
        );
        expect(savedPo.status, equals(PurchaseOrderStatus.open));
        expect(savedPo.syncStatus, equals(SyncStatus.pendingCreate));

        // Verify outbox & audit trail entries recorded
        final queued = await db.syncOutboxDao.getQueuedOperations();
        expect(
          queued.map((e) => e.eventId),
          containsAll(['EVT-PKG-CREATE-01', 'EVT-PO-CREATE-01']),
        );

        final audits = await db.masterDataDao.watchAuditEvents().first;
        expect(
          audits.any(
            (a) => a.action == 'CREATE_PURCHASE_ORDER' && a.entityId == 'PO-2026-7745',
          ),
          isTrue,
        );
      },
    );

    test(
      'supplier packing acknowledgement updates PO status atomically and enforces uniqueness & transitions',
      () async {
        final supplier1 = userFor(UserRole.supplier, supplierId: 'SUP-01');
        final supplier2 = userFor(UserRole.supplier, supplierId: 'SUP-02');
        final admin = userFor(UserRole.administrator);

        // Foreign supplier cannot acknowledge SUP-01's PO
        await expectLater(
          packingRepo.acknowledgePackingInstruction(
            actor: supplier2,
            eventId: 'EVT-ACK-FOREIGN',
            poId: 'PO-2026-7730',
            instructionId: 'PKG-01',
          ),
          throwsA(isA<SupplierScopeViolationException>()),
        );

        // Employee cannot perform supplier acknowledgement
        await expectLater(
          packingRepo.acknowledgePackingInstruction(
            actor: admin,
            eventId: 'EVT-ACK-ADMIN',
            poId: 'PO-2026-7730',
            instructionId: 'PKG-01',
          ),
          throwsA(isA<UnauthorizedRoleException>()),
        );

        // Valid supplier acknowledgement transitions PO-2026-7730: open -> packingAcknowledged
        final ack = await packingRepo.acknowledgePackingInstruction(
          actor: supplier1,
          eventId: 'EVT-ACK-7730-01',
          poId: 'PO-2026-7730',
          instructionId: 'PKG-01',
          notes: '120-micron VCI film and ISPM-15 crates staged.',
        );
        expect(ack.poId, equals('PO-2026-7730'));
        expect(ack.revisionAcknowledged, equals('Rev 3.2'));

        final updatedPo = await poRepo.getPurchaseOrderById(supplier1, 'PO-2026-7730');
        expect(updatedPo, isNotNull);
        expect(updatedPo!.status, equals(PurchaseOrderStatus.packingAcknowledged));
        expect(updatedPo.version, equals(2));

        // Duplicate acknowledgement for same PO + instruction + revision blocked
        await expectLater(
          packingRepo.acknowledgePackingInstruction(
            actor: supplier1,
            eventId: 'EVT-ACK-7730-02',
            poId: 'PO-2026-7730',
            instructionId: 'PKG-01',
          ),
          throwsA(isA<DomainValidationException>()),
        );

        // Illegal PO status transition (packingAcknowledged -> fulfilled) blocked
        await expectLater(
          poRepo.updatePurchaseOrderStatus(
            actor: admin,
            eventId: 'EVT-PO-SKIP',
            poId: 'PO-2026-7730',
            nextStatus: PurchaseOrderStatus.fulfilled,
          ),
          throwsA(isA<InvalidStateTransitionException>()),
        );

        // Legal transition packingAcknowledged -> dispatched succeeds
        final dispatchedPo = await poRepo.updatePurchaseOrderStatus(
          actor: admin,
          eventId: 'EVT-PO-DISP',
          poId: 'PO-2026-7730',
          nextStatus: PurchaseOrderStatus.dispatched,
        );
        expect(dispatchedPo.status, equals(PurchaseOrderStatus.dispatched));
        expect(dispatchedPo.version, equals(3));
      },
    );

    test(
      'enforces SQLite foreign key, CHECK, and unique constraints at database layer',
      () async {
        // Negative / zero quantity rejected by CHECK (ordered_quantity > 0)
        await expectLater(
          db.purchaseOrderDao.insertPurchaseOrder(
            PurchaseOrdersTableCompanion.insert(
              id: 'PO-SQL-BAD-QTY',
              poNumber: 'PO-AL-SQL-01',
              supplierId: 'SUP-01',
              facilityId: StorageLocations.defaultFacilityId,
              facilityName: StorageLocations.defaultFacilityName,
              materialId: 'MAT-101',
              orderedQuantity: 0,
              unit: 'PCS',
              requiredByDate: DateTime.utc(2026, 12, 10),
              issuedDate: DateTime.utc(2026, 12, 1),
              packingInstructionId: 'PKG-01',
              updatedAt: DateTime.utc(2026, 12, 1),
            ),
          ),
          throwsA(isA<SqliteException>()),
        );

        // Unknown FK packing_instruction_id rejected by PRAGMA foreign_keys = ON
        await expectLater(
          db.purchaseOrderDao.insertPurchaseOrder(
            PurchaseOrdersTableCompanion.insert(
              id: 'PO-SQL-BAD-FK',
              poNumber: 'PO-AL-SQL-02',
              supplierId: 'SUP-01',
              facilityId: StorageLocations.defaultFacilityId,
              facilityName: StorageLocations.defaultFacilityName,
              materialId: 'MAT-101',
              orderedQuantity: 10,
              unit: 'PCS',
              requiredByDate: DateTime.utc(2026, 12, 10),
              issuedDate: DateTime.utc(2026, 12, 1),
              packingInstructionId: 'PKG-MISSING',
              updatedAt: DateTime.utc(2026, 12, 1),
            ),
          ),
          throwsA(isA<SqliteException>()),
        );

        // requiredByDate < issuedDate rejected by CHECK constraint
        await expectLater(
          db.purchaseOrderDao.insertPurchaseOrder(
            PurchaseOrdersTableCompanion.insert(
              id: 'PO-SQL-BAD-DATE',
              poNumber: 'PO-AL-SQL-03',
              supplierId: 'SUP-01',
              facilityId: StorageLocations.defaultFacilityId,
              facilityName: StorageLocations.defaultFacilityName,
              materialId: 'MAT-101',
              orderedQuantity: 10,
              unit: 'PCS',
              requiredByDate: DateTime.utc(2026, 11, 20),
              issuedDate: DateTime.utc(2026, 12, 1),
              packingInstructionId: 'PKG-01',
              updatedAt: DateTime.utc(2026, 12, 1),
            ),
          ),
          throwsA(isA<SqliteException>()),
        );

        // Duplicate (po_id, instruction_id, revision_acknowledged) rejected
        await expectLater(
          db.packingStandardsDao.insertAcknowledgement(
            PackingAcknowledgementsTableCompanion.insert(
              id: 'ACK-SQL-DUP',
              eventId: 'EVT-SQL-DUP',
              instructionId: 'PKG-03',
              poId: 'PO-2026-7734',
              supplierId: 'SUP-01',
              acknowledgedBy: 'Arvind Subramanian',
              acknowledgedAt: DateTime.utc(2026, 12, 1),
              revisionAcknowledged: 'Rev 1.8',
            ),
          ),
          throwsA(isA<SqliteException>()),
        );
      },
    );

    test(
      'domain validation helpers validate PO, packing instruction, and acknowledgement rules',
      () {
        final badPo = validatePurchaseOrderInput(
          poNumber: '',
          supplierId: '',
          facilityId: '',
          materialId: '',
          orderedQuantity: 0,
          unit: '',
          issuedDate: DateTime.utc(2026, 12, 5),
          requiredByDate: DateTime.utc(2026, 12, 1),
          packingInstructionId: '',
        );
        expect(badPo.valid, isFalse);
        expect(badPo.errors.length, equals(8));

        final badInstr = validatePackingInstructionInput(
          code: '',
          materialId: '',
          title: '',
          revision: '',
          steps: const [],
          requiredMaterials: const [],
          stackingRestrictions: '',
          transportRequirements: '',
        );
        expect(badInstr.valid, isFalse);
        expect(badInstr.errors.length, equals(8));

        expect(
          canTransitionPurchaseOrderStatus(
            PurchaseOrderStatus.open,
            PurchaseOrderStatus.packingAcknowledged,
          ),
          isTrue,
        );
        expect(
          canTransitionPurchaseOrderStatus(
            PurchaseOrderStatus.open,
            PurchaseOrderStatus.fulfilled,
          ),
          isFalse,
        );
      },
    );
  });

  group('Phase 2.2: Schema Migration v1 -> v2', () {
    test(
      'migrates existing Stage 1 SQLite database to v2 preserving Stage 1 data and creating Stage 2 tables & indexes',
      () async {
        final tempDir = Directory.systemTemp.createTempSync('materialiq_mig_');
        addTearDown(() {
          if (tempDir.existsSync()) {
            tempDir.deleteSync(recursive: true);
          }
        });
        final dbFile = File(p.join(tempDir.path, 'v1_to_v2.sqlite'));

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
                // Seed a Stage 1 supplier, bin, and material as pre-existing v1 data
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
                    '["Powertrain","Drivetrain"]', 1, 94.0, 97.4, 68, 1,
                    1764576000, 'synced'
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
                sqliteDb.execute('PRAGMA user_version = 1;');
              }
            },
          ),
        );

        try {
          // Trigger Drift migration (v1 -> current schemaVersion) and verify PRAGMA user_version
          final versionRow =
              await migratedDb.customSelect('PRAGMA user_version').getSingle();
          expect(
            versionRow.read<int>('user_version'),
            equals(migratedDb.schemaVersion),
          );

          // Existing Stage 1 v1 records are preserved
          final admin = userFor(UserRole.administrator);
          final migMasterRepo = DriftMasterDataRepository(migratedDb);
          final suppliers = await migMasterRepo.watchSuppliers(admin).first;
          final materials = await migMasterRepo.watchMaterials(admin).first;
          expect(suppliers.length, equals(1));
          expect(suppliers.single.id, equals('SUP-01'));
          expect(materials.length, equals(1));
          expect(materials.single.id, equals('MAT-101'));

          // Verify Stage 2 tables and indexes exist in sqlite_master
          final masterRows = await migratedDb
              .customSelect(
                "SELECT type, name FROM sqlite_master WHERE type IN ('table', 'index')",
              )
              .get();
          final names = masterRows.map((r) => r.read<String>('name')).toSet();
          expect(
            names,
            containsAll([
              'packing_instructions_table',
              'purchase_orders_table',
              'packing_acknowledgements_table',
              'idx_packing_instructions_material',
              'idx_purchase_orders_supplier',
              'idx_purchase_orders_material',
              'idx_purchase_orders_packing_instruction',
              'idx_purchase_orders_status',
              'idx_purchase_orders_facility',
              'idx_packing_acks_supplier',
              'idx_packing_acks_po',
              'idx_packing_acks_instruction',
            ]),
          );

          // Stage 2 packing instruction + PO + ack operations work on migrated DB
          final migPackingRepo = DriftPackingStandardsRepository(migratedDb);
          final migPoRepo = DriftPurchaseOrderRepository(migratedDb);
          final procurement = userFor(UserRole.procurementOfficer);
          final supplier1 = userFor(UserRole.supplier, supplierId: 'SUP-01');

          await migPackingRepo.upsertPackingInstruction(
            actor: procurement,
            eventId: 'EVT-MIG-PKG-01',
            instruction: PackingInstruction(
              id: 'PKG-01',
              code: 'SOP-PKG-PT-01',
              materialId: 'MAT-101',
              title: 'Forged Crankshaft VCI Standard',
              revision: 'Rev 3.2',
              effectiveDate: DateTime.utc(2026, 10, 15),
              steps: const ['Wrap in VCI film'],
              requiredMaterials: const ['VCI Film'],
              handlingPrecautions: const ['Keep dry'],
              stackingRestrictions: 'Max 2 high',
              transportRequirements: 'Covered truck',
              documentRef: 'DOC-1.pdf',
              photoCaption: 'Crate',
              updatedAt: DateTime.utc(2026, 12, 1),
            ),
          );

          await migPoRepo.createPurchaseOrder(
            actor: procurement,
            eventId: 'EVT-MIG-PO-01',
            purchaseOrder: PurchaseOrder(
              id: 'PO-MIG-01',
              poNumber: 'PO-AL-MIG-01',
              supplierId: 'SUP-01',
              facilityId: 'FAC-ENN-01',
              facilityName: StorageLocations.defaultFacilityName,
              materialId: 'MAT-101',
              orderedQuantity: 40,
              unit: 'PCS',
              requiredByDate: DateTime.utc(2026, 12, 15),
              issuedDate: DateTime.utc(2026, 12, 1),
              packingInstructionId: 'PKG-01',
              status: PurchaseOrderStatus.open,
              isUrgent: false,
              updatedAt: DateTime.utc(2026, 12, 1),
            ),
          );

          final ack = await migPackingRepo.acknowledgePackingInstruction(
            actor: supplier1,
            eventId: 'EVT-MIG-ACK-01',
            poId: 'PO-MIG-01',
            instructionId: 'PKG-01',
          );
          expect(ack.poId, equals('PO-MIG-01'));
        } finally {
          await migratedDb.close();
        }
      },
    );
  });
}
