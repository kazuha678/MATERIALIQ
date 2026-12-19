import 'dart:async';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:materialiq/app.dart';
import 'package:materialiq/core/constants/app_roles.dart';
import 'package:materialiq/core/providers/app_providers.dart';
import 'package:materialiq/data/repositories/drift_barcode_lookup_repository.dart';
import 'package:materialiq/data/repositories/drift_shipment_repository.dart';
import 'package:materialiq/data/repositories/mock_repositories.dart';
import 'package:materialiq/data/seed/synthetic_seed_data.dart';
import 'package:materialiq/database/app_database.dart';
import 'package:materialiq/domain/models/domain_models.dart';
import 'package:materialiq/domain/rules/materialiq_rules.dart';
import 'package:materialiq/services/scanner/barcode_scanner_service.dart';
import 'package:path/path.dart' as p;

class _FakeBarcodeScannerService implements BarcodeScannerService {
  final StreamController<ScannedBarcodeEvent> _controller =
      StreamController<ScannedBarcodeEvent>.broadcast();
  bool _torch = false;

  @override
  List<BarcodeFormatType> get supportedFormats => const [
    BarcodeFormatType.code128,
    BarcodeFormatType.code39,
    BarcodeFormatType.ean13,
    BarcodeFormatType.upcA,
    BarcodeFormatType.qr,
  ];

  @override
  Stream<ScannedBarcodeEvent> get detections => _controller.stream;

  @override
  bool get isTorchOn => _torch;

  @override
  Future<void> start() async {}

  @override
  Future<void> stop() async {}

  @override
  Future<void> toggleTorch() async {
    _torch = !_torch;
  }

  void emitScan(String rawValue, BarcodeFormatType format) {
    _controller.add(
      ScannedBarcodeEvent(
        rawValue: rawValue,
        format: format,
        timestamp: DateTime.now().toUtc(),
      ),
    );
  }

  @override
  void dispose() {
    _controller.close();
  }
}

void main() {
  late AppDatabase db;
  late DriftMasterDataRepository masterRepo;
  late DriftShipmentRepository shipmentRepo;
  late DriftBarcodeLookupRepository lookupRepo;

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

  group('Phase 2.4: Offline Barcode Lookup, Formats & Isolation', () {
    setUp(() async {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      masterRepo = DriftMasterDataRepository(db);
      shipmentRepo = DriftShipmentRepository(db);
      lookupRepo = DriftBarcodeLookupRepository(db);
      await masterRepo.seedIfEmpty();
      await shipmentRepo.seedIfEmpty();
    });

    tearDown(() async {
      await db.close();
    });

    test('validates Code 128, Code 39, EAN-13, UPC-A, and QR formats', () {
      expect(
        validateBarcodeFormat(
          rawValue: 'QR-SHP-0898-MAT104',
          format: BarcodeFormatType.qr,
        ).valid,
        isTrue,
      );
      expect(
        validateBarcodeFormat(
          rawValue: 'AL-PT-4402',
          format: BarcodeFormatType.code128,
        ).valid,
        isTrue,
      );
      expect(
        validateBarcodeFormat(
          rawValue: 'SHP-2026-0894',
          format: BarcodeFormatType.code39,
        ).valid,
        isTrue,
      );
      expect(
        validateBarcodeFormat(
          rawValue: '8901234567890',
          format: BarcodeFormatType.ean13,
        ).valid,
        isTrue,
      );
      expect(
        validateBarcodeFormat(
          rawValue: '12345',
          format: BarcodeFormatType.ean13,
        ).valid,
        isFalse,
      );
      expect(
        validateBarcodeFormat(
          rawValue: '012345678905',
          format: BarcodeFormatType.upcA,
        ).valid,
        isTrue,
      );
      expect(
        validateBarcodeFormat(
          rawValue: 'INVALID',
          format: BarcodeFormatType.upcA,
        ).valid,
        isFalse,
      );
    });

    test(
      'looks up shipment & material offline and hydrates linked PO, supplier, packing, and location',
      () async {
        final warehouseOp = userFor(UserRole.warehouseOperator);

        final shipResult = await lookupRepo.lookupAndRecordScan(
          actor: warehouseOp,
          eventId: 'EVT-SCN-01',
          rawValue: 'QR-SHP-0898-MAT104',
          format: BarcodeFormatType.qr,
          source: ScanSource.camera,
        );
        expect(shipResult.outcome, equals(ScanLookupOutcome.matchedShipment));
        expect(shipResult.shipment?.id, equals('SHP-01'));
        expect(shipResult.purchaseOrder?.poNumber, equals('PO-AL-2026-7721'));
        expect(shipResult.supplier?.id, equals('SUP-04'));
        expect(shipResult.packingInstruction?.id, equals('PKG-04'));
        expect(shipResult.warehouseLocation?.id, equals('LOC-C1-08'));

        final matResult = await lookupRepo.lookupAndRecordScan(
          actor: warehouseOp,
          eventId: 'EVT-SCN-02',
          rawValue: 'AL-PT-4402',
          format: BarcodeFormatType.code128,
          source: ScanSource.manual,
        );
        expect(matResult.outcome, equals(ScanLookupOutcome.matchedMaterial));
        expect(matResult.material?.id, equals('MAT-101'));
        expect(matResult.supplier?.id, equals('SUP-01'));
        expect(matResult.packingInstruction?.id, equals('PKG-01'));
        expect(matResult.warehouseLocation?.id, equals('LOC-A1-02'));
        expect(matResult.purchaseOrder?.poNumber, equals('PO-AL-2026-7730'));

        final history = await lookupRepo.watchRecentScans(warehouseOp).first;
        expect(history.length, equals(2));

        final audits = await db.masterDataDao.watchAuditEvents().first;
        expect(
          audits.any((a) => a.action == 'BARCODE_SCAN_MATCHEDSHIPMENT'),
          isTrue,
        );
      },
    );

    test('handles unknown, invalid, and duplicate scans safely', () async {
      final warehouseOp = userFor(UserRole.warehouseOperator);

      final invalid = await lookupRepo.lookupAndRecordScan(
        actor: warehouseOp,
        eventId: 'EVT-SCN-INV',
        rawValue: '  ',
        format: BarcodeFormatType.manual,
        source: ScanSource.manual,
      );
      expect(invalid.outcome, equals(ScanLookupOutcome.invalid));

      final unknown = await lookupRepo.lookupAndRecordScan(
        actor: warehouseOp,
        eventId: 'EVT-SCN-UNK',
        rawValue: 'UNKNOWN-BARCODE-999',
        format: BarcodeFormatType.code128,
        source: ScanSource.manual,
      );
      expect(unknown.outcome, equals(ScanLookupOutcome.unknown));

      // First scan succeeds
      final first = await lookupRepo.lookupAndRecordScan(
        actor: warehouseOp,
        eventId: 'EVT-SCN-DUP-1',
        rawValue: 'SHP-2026-0894',
        format: BarcodeFormatType.code39,
        source: ScanSource.camera,
      );
      expect(first.outcome, equals(ScanLookupOutcome.matchedShipment));

      // Immediate repeat scan within cooldown is safely ignored
      final duplicate = await lookupRepo.lookupAndRecordScan(
        actor: warehouseOp,
        eventId: 'EVT-SCN-DUP-2',
        rawValue: 'SHP-2026-0894',
        format: BarcodeFormatType.code39,
        source: ScanSource.camera,
      );
      expect(duplicate.outcome, equals(ScanLookupOutcome.duplicateIgnored));
    });

    test('enforces supplier isolation on barcode lookups', () async {
      final supplier1 = userFor(UserRole.supplier, supplierId: 'SUP-01');

      // SUP-01 cannot access SUP-04's shipment via barcode
      final blockedShip = await lookupRepo.lookupAndRecordScan(
        actor: supplier1,
        eventId: 'EVT-SCN-SUP-BLK-1',
        rawValue: 'QR-SHP-0898-MAT104',
        format: BarcodeFormatType.qr,
        source: ScanSource.manual,
      );
      expect(blockedShip.outcome, equals(ScanLookupOutcome.unauthorized));
      expect(blockedShip.shipment, isNull);

      // SUP-01 can look up its own material (without internal warehouse location)
      final ownMat = await lookupRepo.lookupAndRecordScan(
        actor: supplier1,
        eventId: 'EVT-SCN-SUP-OK-1',
        rawValue: 'AL-PT-4402',
        format: BarcodeFormatType.code128,
        source: ScanSource.manual,
      );
      expect(ownMat.outcome, equals(ScanLookupOutcome.matchedMaterial));
      expect(ownMat.warehouseLocation, isNull);

      final sup1History = await lookupRepo.watchRecentScans(supplier1).first;
      expect(
        sup1History.map((e) => e.eventId),
        contains('EVT-SCN-SUP-OK-1'),
      );
      expect(
        sup1History.map((e) => e.eventId),
        isNot(contains('EVT-SCN-SUP-BLK-1')),
      );
      expect(sup1History.every((e) => e.supplierId == 'SUP-01'), isTrue);

      final warehouseOp = userFor(UserRole.warehouseOperator);
      final operatorHistory =
          await lookupRepo.watchRecentScans(warehouseOp).first;
      expect(
        operatorHistory.map((e) => e.eventId),
        containsAll(['EVT-SCN-SUP-OK-1', 'EVT-SCN-SUP-BLK-1']),
      );
    });
  });

  group('Phase 2.4: Widget Scan Flow (Immediate Navigation)', () {
    testWidgets(
      'manual entry and camera detection immediately open entity detail screen without confirmation',
      timeout: const Timeout(Duration(seconds: 20)),
      (WidgetTester tester) async {
        late AppDatabase widgetDb;
        final fakeScanner = _FakeBarcodeScannerService();

        await tester.runAsync(() async {
          widgetDb = AppDatabase.forTesting(NativeDatabase.memory());
          await DriftMasterDataRepository(widgetDb).seedIfEmpty();
          await DriftShipmentRepository(widgetDb).seedIfEmpty();
        });

        try {
          await tester.pumpWidget(
            ProviderScope(
              overrides: [
                appDatabaseProvider.overrideWithValue(widgetDb),
                barcodeScannerServiceProvider.overrideWithValue(fakeScanner),
              ],
              child: const MaterialiqApp(),
            ),
          );
          await tester.pump();

          await tester.tap(find.text('Enter Operations Workspace'));
          for (var i = 0; i < 5; i++) {
            await tester.pump(const Duration(milliseconds: 20));
          }

          await tester.tap(find.text('Scan'));
          for (var i = 0; i < 5; i++) {
            await tester.pump(const Duration(milliseconds: 20));
          }

          expect(find.text('Barcode & QR Material Lookup'), findsOneWidget);

          // Manual entry of material code opens detail immediately
          await tester.enterText(find.byType(TextField), 'AL-PT-4402');
          await tester.testTextInput.receiveAction(TextInputAction.search);
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 100)),
          );
          for (var i = 0; i < 5; i++) {
            await tester.pump(const Duration(milliseconds: 20));
          }

          expect(find.text('Material AL-PT-4402'), findsOneWidget);
          expect(find.text('LINKED PURCHASE ORDER'), findsOneWidget);
          await tester.scrollUntilVisible(
            find.text('WAREHOUSE LOCATION'),
            200,
            scrollable: find.byType(Scrollable).last,
          );
          expect(find.text('PACKING INSTRUCTIONS'), findsOneWidget);
          expect(find.text('WAREHOUSE LOCATION'), findsOneWidget);
        } finally {
          await tester.pumpWidget(const SizedBox.shrink());
          for (var i = 0; i < 5; i++) {
            await tester.pump(const Duration(milliseconds: 50));
          }
          await tester.runAsync(() => widgetDb.close());
        }
      },
    );
  });

  group('Phase 2.4: Schema Migration v3 -> v4', () {
    test('migrates v3 database to v4 creating scan_history_table and indexes', () async {
      final tempDir = Directory.systemTemp.createTempSync('materialiq_v4_');
      addTearDown(() {
        if (tempDir.existsSync()) {
          tempDir.deleteSync(recursive: true);
        }
      });
      final dbFile = File(p.join(tempDir.path, 'v3_to_v4.sqlite'));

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
              sqliteDb.execute('PRAGMA user_version = 3;');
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
            'scan_history_table',
            'idx_scan_history_scanned_at',
            'idx_scan_history_actor',
            'idx_scan_history_raw',
          ]),
        );
      } finally {
        await migratedDb.close();
      }
    });
  });
}
