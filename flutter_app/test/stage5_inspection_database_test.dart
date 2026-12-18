import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:materialiq/core/constants/storage_locations.dart';
import 'package:materialiq/data/repositories/drift_shipment_repository.dart';
import 'package:materialiq/data/repositories/mock_repositories.dart';
import 'package:materialiq/data/seed/stage5_seed_data.dart';
import 'package:materialiq/database/app_database.dart';
import 'package:path/path.dart' as p;

void main() {
  group('Phase 2.5 Stage 5A: Inspection & Quarantine Database Foundation', () {
    late AppDatabase db;

    setUp(() async {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      await DriftMasterDataRepository(db).seedIfEmpty();
      await DriftShipmentRepository(db).seedIfEmpty();
      await db.inspectionDao.seedInspectionData(
        inspections: Stage5SeedData.inspectionCompanions(),
        evidence: Stage5SeedData.evidenceCompanions(),
        quarantine: Stage5SeedData.quarantineCompanions(),
      );
    });

    tearDown(() async {
      await db.close();
    });

    test(
      'seeds inspection & evidence records and preserves packing snapshot immutability',
      () async {
        final inspections = await db.inspectionDao.watchInspections().first;
        expect(inspections.length, equals(1));
        final seeded = inspections.single;
        expect(seeded.id, equals('INS-2026-0415'));
        expect(seeded.decision, equals('pending'));

        final evidence = await db.inspectionDao.getEvidenceForInspection(
          'INS-2026-0415',
        );
        expect(evidence.length, equals(1));
        expect(evidence.single.mimeType, equals('image/jpeg'));

        // Updating PackingInstructionsTable later must NOT mutate historical snapshot
        await db.packingStandardsDao.upsertPackingInstruction(
          PackingInstructionsTableCompanion.insert(
            id: 'PKG-02',
            code: 'SOP-PKG-DT-02',
            materialId: 'MAT-102',
            title: 'Updated Axle Standard',
            revision: 'Rev 3.0',
            effectiveDate: DateTime.utc(2026, 12, 5),
            stepsJson: jsonEncode(['New step']),
            requiredMaterialsJson: jsonEncode(['New tray']),
            handlingPrecautionsJson: jsonEncode(['New precaution']),
            stackingRestrictions: 'Max 2',
            transportRequirements: 'Closed',
            documentRef: 'DOC-NEW',
            photoCaption: 'Updated',
            updatedAt: DateTime.utc(2026, 12, 5),
          ),
        );

        final afterUpdate = await db.inspectionDao.getInspectionById(
          'INS-2026-0415',
        );
        final snapshot =
            jsonDecode(afterUpdate!.packingSnapshotJson)
                as Map<String, dynamic>;
        expect(snapshot['revision'], equals('Rev 2.4'));
      },
    );

    test('deleting an inspection cascades to its evidence metadata', () async {
      await db.inspectionDao.insertInspection(
        InspectionRecordsTableCompanion.insert(
          id: 'INS-CASCADE-TEST',
          inspectionRef: 'INS-CASCADE-TEST',
          shipmentId: 'SHP-01',
          shipmentRef: 'SHP-2026-0898',
          materialId: 'MAT-104',
          supplierId: 'SUP-04',
          facilityId: StorageLocations.defaultFacilityId,
          packingInstructionId: 'PKG-04',
          packingSnapshotJson: '{}',
          expectedQuantity: 120,
          receivedQuantity: 10,
          acceptedQuantity: 10,
          rejectedQuantity: 0,
          inspectorName: 'Cascade Test',
          checklistJson: '[]',
          createdAt: DateTime.utc(2026, 12, 10),
        ),
      );

      await db.inspectionDao.insertEvidence(
        InspectionEvidenceTableCompanion.insert(
          id: 'EVD-CASCADE-TEST',
          inspectionId: 'INS-CASCADE-TEST',
          localFilePath: '/test/cascade-evidence.jpg',
          mimeType: 'image/jpeg',
          capturedBy: 'Cascade Test',
          capturedAt: DateTime.utc(2026, 12, 10),
        ),
      );

      expect(
        (await db.inspectionDao.getEvidenceForInspection(
          'INS-CASCADE-TEST',
        )).length,
        equals(1),
      );

      await db.customStatement(
        "DELETE FROM inspection_records_table WHERE id = 'INS-CASCADE-TEST'",
      );

      expect(
        await db.inspectionDao.getEvidenceForInspection('INS-CASCADE-TEST'),
        isEmpty,
      );
    });
    test(
      'enforces foreign keys, non-negative quantities, reconciliation, and positive quarantine qty',
      () async {
        // Negative received quantity rejected by CHECK
        await expectLater(
          db.inspectionDao.insertInspection(
            InspectionRecordsTableCompanion.insert(
              id: 'INS-BAD-NEG',
              inspectionRef: 'INS-BAD-NEG',
              shipmentId: 'SHP-01',
              shipmentRef: 'SHP-2026-0898',
              materialId: 'MAT-104',
              supplierId: 'SUP-04',
              facilityId: StorageLocations.defaultFacilityId,
              packingInstructionId: 'PKG-04',
              packingSnapshotJson: '{}',
              expectedQuantity: 120,
              receivedQuantity: -1,
              acceptedQuantity: -1,
              rejectedQuantity: 0,
              inspectorName: 'Ananya Deshmukh',
              checklistJson: '[]',
              createdAt: DateTime.utc(2026, 12, 1),
            ),
          ),
          throwsA(isA<SqliteException>()),
        );

        // accepted + rejected != received rejected by CHECK
        await expectLater(
          db.inspectionDao.insertInspection(
            InspectionRecordsTableCompanion.insert(
              id: 'INS-BAD-SUM',
              inspectionRef: 'INS-BAD-SUM',
              shipmentId: 'SHP-01',
              shipmentRef: 'SHP-2026-0898',
              materialId: 'MAT-104',
              supplierId: 'SUP-04',
              facilityId: StorageLocations.defaultFacilityId,
              packingInstructionId: 'PKG-04',
              packingSnapshotJson: '{}',
              expectedQuantity: 120,
              receivedQuantity: 120,
              acceptedQuantity: 100,
              rejectedQuantity: 10,
              inspectorName: 'Ananya Deshmukh',
              checklistJson: '[]',
              createdAt: DateTime.utc(2026, 12, 1),
            ),
          ),
          throwsA(isA<SqliteException>()),
        );

        // Unknown shipmentId rejected by FK
        await expectLater(
          db.inspectionDao.insertInspection(
            InspectionRecordsTableCompanion.insert(
              id: 'INS-BAD-FK',
              inspectionRef: 'INS-BAD-FK',
              shipmentId: 'SHP-MISSING',
              shipmentRef: 'SHP-MISSING',
              materialId: 'MAT-104',
              supplierId: 'SUP-04',
              facilityId: StorageLocations.defaultFacilityId,
              packingInstructionId: 'PKG-04',
              packingSnapshotJson: '{}',
              expectedQuantity: 120,
              receivedQuantity: 120,
              acceptedQuantity: 120,
              rejectedQuantity: 0,
              inspectorName: 'Ananya Deshmukh',
              checklistJson: '[]',
              createdAt: DateTime.utc(2026, 12, 1),
            ),
          ),
          throwsA(isA<SqliteException>()),
        );

        // Quarantine quantity <= 0 rejected by CHECK
        await expectLater(
          db.inspectionDao.insertQuarantineRecord(
            QuarantineRecordsTableCompanion.insert(
              id: 'QRN-BAD-QTY',
              materialId: 'MAT-102',
              shipmentId: 'SHP-02',
              shipmentRef: 'SHP-2026-0894',
              inspectionId: 'INS-2026-0415',
              supplierId: 'SUP-02',
              facilityId: StorageLocations.defaultFacilityId,
              quarantineZoneCode: StorageLocations.quarantineZoneQ1,
              quantity: 0,
              unit: 'PCS',
              reason: 'Zero qty',
              createdAt: DateTime.utc(2026, 12, 1),
            ),
          ),
          throwsA(isA<SqliteException>()),
        );

        // Valid quarantine record with Recommended disposition succeeds
        await db.inspectionDao.insertQuarantineRecord(
          QuarantineRecordsTableCompanion.insert(
            id: 'QRN-01',
            materialId: 'MAT-102',
            shipmentId: 'SHP-02',
            shipmentRef: 'SHP-2026-0894',
            inspectionId: 'INS-2026-0415',
            supplierId: 'SUP-02',
            facilityId: StorageLocations.defaultFacilityId,
            quarantineZoneCode: StorageLocations.quarantineZoneQ1,
            quantity: 2,
            unit: 'PCS',
            reason: 'Surface corrosion observed on 2 housings.',
            dispositionStatus: const Value('Recommended'),
            createdAt: DateTime.utc(2026, 12, 1),
          ),
        );

        final qRows = await db.inspectionDao.watchQuarantineRecords().first;
        expect(qRows.length, equals(1));
        expect(qRows.single.dispositionStatus, equals('Recommended'));
      },
    );
  });

  group('Phase 2.5 Stage 5A: Schema Migration v4 -> v5', () {
    test(
      'migrates existing v4 database to v5 preserving v4 data and creating inspection & quarantine tables',
      () async {
        final tempDir = Directory.systemTemp.createTempSync('materialiq_v5_');
        addTearDown(() {
          if (tempDir.existsSync()) {
            tempDir.deleteSync(recursive: true);
          }
        });
        final dbFile = File(p.join(tempDir.path, 'v4_to_v5.sqlite'));

        final migratedDb = AppDatabase.forTesting(
          NativeDatabase(
            dbFile,
            setup: (rawDb) {
              final sqliteDb = rawDb as dynamic;
              if (sqliteDb.userVersion == 0) {
                sqliteDb.execute(
                  'CREATE TABLE users_table (id TEXT PRIMARY KEY);',
                );
                sqliteDb.execute(
                  'CREATE TABLE suppliers_table (id TEXT PRIMARY KEY);',
                );
                sqliteDb.execute(
                  'CREATE TABLE warehouse_locations_table (id TEXT PRIMARY KEY);',
                );
                sqliteDb.execute(
                  'CREATE TABLE materials_table (id TEXT PRIMARY KEY);',
                );
                sqliteDb.execute(
                  'CREATE TABLE sync_outbox_table (event_id TEXT PRIMARY KEY);',
                );
                sqliteDb.execute(
                  'CREATE TABLE audit_events_table (id TEXT PRIMARY KEY);',
                );
                sqliteDb.execute(
                  'CREATE TABLE packing_instructions_table (id TEXT PRIMARY KEY);',
                );
                sqliteDb.execute(
                  'CREATE TABLE purchase_orders_table (id TEXT PRIMARY KEY);',
                );
                sqliteDb.execute(
                  'CREATE TABLE packing_acknowledgements_table (id TEXT PRIMARY KEY);',
                );
                sqliteDb.execute(
                  'CREATE TABLE shipments_table (id TEXT PRIMARY KEY);',
                );
                sqliteDb.execute(
                  'CREATE TABLE shipment_checkpoints_table (event_id TEXT PRIMARY KEY);',
                );
                sqliteDb.execute(
                  'CREATE TABLE vehicle_arrivals_table (id TEXT PRIMARY KEY);',
                );
                sqliteDb.execute(
                  'CREATE TABLE scan_history_table (id TEXT PRIMARY KEY, raw_value TEXT NOT NULL);',
                );
                sqliteDb.execute(
                  "INSERT INTO scan_history_table (id, raw_value) VALUES ('SCN-V4-01', 'AL-PT-4402');",
                );
                sqliteDb.execute('PRAGMA user_version = 4;');
              }
            },
          ),
        );

        try {
          final versionRow =
              await migratedDb.customSelect('PRAGMA user_version').getSingle();
          expect(versionRow.read<int>('user_version'), equals(11));

          // Existing v4 scan_history_table row preserved
          final v4Rows =
              await migratedDb
                  .customSelect('SELECT id, raw_value FROM scan_history_table')
                  .get();
          expect(v4Rows.length, equals(1));
          expect(v4Rows.single.read<String>('raw_value'), equals('AL-PT-4402'));

          // Verify Stage 5 tables & indexes exist
          final masterRows =
              await migratedDb
                  .customSelect(
                    "SELECT name FROM sqlite_master WHERE type IN ('table', 'index')",
                  )
                  .get();
          final names = masterRows.map((r) => r.read<String>('name')).toSet();
          expect(
            names,
            containsAll([
              'inspection_records_table',
              'inspection_evidence_table',
              'quarantine_records_table',
              'idx_inspections_shipment',
              'idx_inspections_supplier',
              'idx_inspections_decision',
              'idx_inspection_evidence_inspection',
              'idx_quarantine_shipment',
              'idx_quarantine_supplier',
              'idx_quarantine_status',
            ]),
          );
        } finally {
          await migratedDb.close();
        }
      },
    );
  });
  test('v5 to v6 migration keeps demo inspection events local-only', () async {
    final tempDir = Directory.systemTemp.createTempSync('materialiq_v5_v6_');
    addTearDown(() {
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    });

    final dbFile = File(p.join(tempDir.path, 'v5_to_v6.sqlite'));

    final db = AppDatabase.forTesting(
      NativeDatabase(
        dbFile,
        setup: (rawDb) {
          final sqliteDb = rawDb as dynamic;
          if (sqliteDb.userVersion == 0) {
            sqliteDb.execute('''
              CREATE TABLE sync_outbox_table (
                event_id TEXT PRIMARY KEY NOT NULL,
                aggregate_type TEXT NOT NULL,
                aggregate_id TEXT NOT NULL,
                operation_type TEXT NOT NULL,
                payload_json TEXT NOT NULL,
                base_version INTEGER NOT NULL DEFAULT 1,
                status TEXT NOT NULL DEFAULT 'queued',
                retry_count INTEGER NOT NULL DEFAULT 0,
                next_attempt_at INTEGER,
                last_error TEXT,
                created_at INTEGER NOT NULL
              );
            ''');

            sqliteDb.execute('''
              INSERT INTO sync_outbox_table (
                event_id, aggregate_type, aggregate_id,
                operation_type, payload_json, created_at
              ) VALUES (
                'EVT-DEMO-MIGRATION',
                'inspection',
                'INSP-01',
                'generate_demo_inspection',
                '{}',
                1797163200000
              );
            ''');

            sqliteDb.execute('PRAGMA user_version = 5;');
          }
        },
      ),
    );

    try {
      final delivery =
          await db.customSelect('''
        SELECT destination, status
        FROM outbox_deliveries_table
        WHERE event_id = 'EVT-DEMO-MIGRATION'
      ''').getSingle();

      final parent =
          await db.customSelect('''
        SELECT status
        FROM sync_outbox_table
        WHERE event_id = 'EVT-DEMO-MIGRATION'
      ''').getSingle();

      expect(delivery.read<String>('destination'), equals('local_only'));
      expect(delivery.read<String>('status'), equals('skipped'));
      expect(parent.read<String>('status'), equals('local_only'));
    } finally {
      await db.close();
    }
  });
}
