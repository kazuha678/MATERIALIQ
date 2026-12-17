import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:materialiq/app.dart';
import 'package:materialiq/core/constants/app_roles.dart';
import 'package:materialiq/core/providers/app_providers.dart';
import 'package:materialiq/data/repositories/drift_inspection_repository.dart';
import 'package:materialiq/data/repositories/drift_shipment_repository.dart';
import 'package:materialiq/data/repositories/mock_repositories.dart';
import 'package:materialiq/database/app_database.dart';
import 'package:materialiq/domain/models/domain_models.dart';
import 'package:materialiq/router/app_router.dart';
import 'package:materialiq/router/route_paths.dart';
import 'package:materialiq/services/evidence/local_evidence_picker.dart';

void main() {
  Future<AppDatabase> openAndSeed() async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    await DriftMasterDataRepository(db).seedIfEmpty();
    await DriftShipmentRepository(db).seedIfEmpty();
    await DriftInspectionRepository(db).seedIfEmpty();
    return db;
  }

  Future<void> pumpFrames(WidgetTester tester, {int count = 5}) async {
    for (var i = 0; i < count; i++) {
      await tester.pump(const Duration(milliseconds: 25));
    }
  }

  group('Phase 2.5 Stage 5C: QC Queue & Inspection UI', () {
    testWidgets(
      'renders QC queue, opens inspection detail, validates & submits inspection',
      timeout: const Timeout(Duration(seconds: 25)),
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 2000);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        late AppDatabase db;
        await tester.runAsync(() async => db = await openAndSeed());

        try {
          final container = ProviderContainer(
            overrides: [
              appDatabaseProvider.overrideWithValue(db),
              localEvidencePickerProvider.overrideWithValue(
                ManualMetadataEvidencePicker(),
              ),
            ],
          );
          addTearDown(container.dispose);

          await tester.runAsync(
            () => container
                .read(sessionControllerProvider.notifier)
                .switchRole(UserRole.qualityInspector),
          );

          await tester.pumpWidget(
            UncontrolledProviderScope(
              container: container,
              child: const MaterialiqApp(),
            ),
          );
          await tester.pump();

          await tester.tap(find.text('Enter Operations Workspace'));
          await pumpFrames(tester);

          // Navigate to QC Queue
          await tester.tap(find.text('Inspections'));
          await pumpFrames(tester);

          expect(find.text('Incoming Quality Inspection'), findsOneWidget);
          expect(find.text('INS-2026-0415 · SHP-2026-0894'), findsOneWidget);

          // Open inspection detail
          await tester.tap(find.text('INS-2026-0415 · SHP-2026-0894'));
          await pumpFrames(tester);

          expect(find.text('INS-2026-0415'), findsOneWidget);
          expect(
            find.textContaining('EXPECTED PACKING STANDARD'),
            findsOneWidget,
          );
          expect(find.text('Submit Inspection'), findsOneWidget);
          // Verify physical damage switch is visible and interactive.
final damageSwitchFinder = find.widgetWithText(
  SwitchListTile,
  'Physical damage observed',
);

expect(damageSwitchFinder, findsOneWidget);

final initialDamageSwitch = tester.widget<SwitchListTile>(
  damageSwitchFinder,
);

expect(initialDamageSwitch.onChanged, isNotNull);

await tester.ensureVisible(damageSwitchFinder);
await tester.tap(damageSwitchFinder);
await tester.pump();

expect(
  tester.widget<SwitchListTile>(damageSwitchFinder).value,
  !initialDamageSwitch.value,
);
          // Attach evidence and verify immediate UI refresh.
          await tester.ensureVisible(find.text('Add Evidence'));
          await pumpFrames(tester);
          await tester.tap(find.text('Add Evidence'));
          await pumpFrames(tester);

          await tester.enterText(
            find.widgetWithText(TextField, 'Local File Path / Filename'),
            '/local/evidence/qc-dock02.jpg',
          );
          await tester.enterText(
            find.widgetWithText(TextField, 'Caption'),
            'Packaging condition at Dock 02',
          );

          tester.testTextInput.hide();
          await tester.pump();
          await tester.tap(find.text('Attach'));
          await pumpFrames(tester, count: 10);

          expect(find.textContaining('qc-dock02.jpg'), findsOneWidget);
          expect(
            find.textContaining('Packaging condition at Dock 02'),
            findsOneWidget,
          );
          expect(find.text('Evidence attached successfully.'), findsOneWidget);

          await tester.tap(find.text('Submit Inspection'));
          await pumpFrames(tester);

          expect(
            find.textContaining('Complete all mandatory checklist checks'),
            findsOneWidget,
          );
        } finally {
          await tester.pumpWidget(const SizedBox.shrink());
          await pumpFrames(tester);
          await tester.runAsync(() => db.close());
        }
      },
    );

    testWidgets(
      'enforces role-specific read/write visibility and scanner-to-inspection navigation',
      timeout: const Timeout(Duration(seconds: 25)),
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 2000);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        late AppDatabase db;
        await tester.runAsync(() async => db = await openAndSeed());

        try {
          final container = ProviderContainer(
            overrides: [appDatabaseProvider.overrideWithValue(db)],
          );
          addTearDown(container.dispose);

          // Switch to Warehouse Operator (read-only on QC)
          await tester.runAsync(
            () => container
                .read(sessionControllerProvider.notifier)
                .switchRole(UserRole.warehouseOperator),
          );

          await tester.pumpWidget(
            UncontrolledProviderScope(
              container: container,
              child: const MaterialiqApp(),
            ),
          );
          await tester.pump();
          await tester.tap(find.text('Enter Operations Workspace'));
          await pumpFrames(tester);

          // Scan SHP-2026-0894 (inspectionPending) as Warehouse Operator -> no Open QC button
          await tester.tap(find.text('Scan'));
          await pumpFrames(tester);
          await tester.enterText(find.byType(TextField), 'SHP-2026-0894');
          await tester.testTextInput.receiveAction(TextInputAction.search);
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 100)),
          );
          await pumpFrames(tester);

          expect(find.text('Shipment SHP-2026-0894'), findsOneWidget);
          expect(find.text('Open QC Inspection'), findsNothing);

          // Switch to Quality Inspector -> Open QC Inspection button appears and opens detail
          await tester.runAsync(
            () => container
                .read(sessionControllerProvider.notifier)
                .switchRole(UserRole.qualityInspector),
          );
          await pumpFrames(tester);

          await tester.tap(find.text('Scan'));
          await pumpFrames(tester);
          await tester.enterText(
            find.byType(TextField).first,
            'QR-SHP-0894-MAT102',
          );
          await tester.testTextInput.receiveAction(TextInputAction.search);
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 100)),
          );
          await pumpFrames(tester);

          expect(find.text('Open QC Inspection'), findsOneWidget);
          await tester.tap(find.text('Open QC Inspection'));
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 100)),
          );
          await pumpFrames(tester);

          expect(find.text('INS-2026-0415'), findsOneWidget);
          expect(find.text('Submit Inspection'), findsOneWidget);
        } finally {
          await tester.pumpWidget(const SizedBox.shrink());
          await pumpFrames(tester);
          await tester.runAsync(() => db.close());
        }
      },
    );

    test(
      'blocks supplier role from /inspections and /inspections/:id routes',
      () {
        const supplier = UserProfile(
          id: 'USR-005',
          name: 'Supplier User',
          role: UserRole.supplier,
          title: 'Dispatch',
          facilityId: 'SUP-FAC-01',
          facilityName: 'Supplier',
          employeeCode: 'SUP-01',
          supplierId: 'SUP-01',
        );
        expect(
          evaluateRouteRedirect(supplier, RoutePaths.inspections),
          equals(RoutePaths.supplierHome),
        );
        expect(
          evaluateRouteRedirect(
            supplier,
            RoutePaths.inspectionDetail('INS-2026-0415'),
          ),
          equals(RoutePaths.supplierHome),
        );
      },
    );
  });
}
