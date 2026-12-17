import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:materialiq/core/constants/app_roles.dart';
import 'package:materialiq/core/providers/app_providers.dart';
import 'package:materialiq/data/repositories/drift_inspection_repository.dart';
import 'package:materialiq/data/repositories/mock_repositories.dart';
import 'package:materialiq/data/seed/synthetic_seed_data.dart';
import 'package:materialiq/database/app_database.dart';
import 'package:materialiq/domain/models/domain_models.dart';
import 'package:materialiq/features/notifications/presentation/notifications_dashboard_screen.dart';
import 'package:materialiq/router/app_router.dart';
import 'package:materialiq/router/route_paths.dart';

void main() {
  Future<void> pumpFrames(WidgetTester tester, {int count = 5}) async {
    for (var i = 0; i < count; i++) {
      await tester.pump(const Duration(milliseconds: 25));
    }
  }

  group('Stage 8: Notifications dashboard', () {
    testWidgets(
      'administrator sees notification overview and empty delivery history',
      timeout: const Timeout(Duration(seconds: 25)),
      (tester) async {
        late AppDatabase db;
        await tester.runAsync(() async {
          db = AppDatabase.forTesting(NativeDatabase.memory());
        });

        try {
          tester.view.physicalSize = const Size(430, 1200);
          tester.view.devicePixelRatio = 1;
          await tester.pumpWidget(
            ProviderScope(
              overrides: [
                appDatabaseProvider.overrideWithValue(db),
              ],
              child: const MaterialApp(
                home: NotificationsDashboardScreen(),
              ),
            ),
          );

          await pumpFrames(tester, count: 8);

          expect(find.text('Notifications & Alerts'), findsOneWidget);
          expect(find.text('Email delivery overview'), findsOneWidget);
          await tester.scrollUntilVisible(
            find.text('Delivery history'),
            300,
            scrollable: find.byType(Scrollable).first,
          );
          expect(find.text('Delivery history'), findsOneWidget);
          expect(find.text('Live email gateway not connected'), findsOneWidget);
          expect(find.text('No delivery records found.'), findsOneWidget);
          expect(
            find.textContaining('no real email is sent'),
            findsOneWidget,
          );
        } finally {
          await tester.pumpWidget(const SizedBox.shrink());
          await pumpFrames(tester);
          await tester.runAsync(() => db.close());
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        }
      },
    );

    test(
      'supplier is redirected away from internal notifications',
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
          evaluateRouteRedirect(supplier, RoutePaths.notifications),
          equals(RoutePaths.supplierHome),
        );
      },
    );

    testWidgets(
      'queued inspection notification appears under Queued and not Delivered',
      timeout: const Timeout(Duration(seconds: 40)),
      (tester) async {
        late AppDatabase db;

        await tester.runAsync(() async {
          db = AppDatabase.forTesting(NativeDatabase.memory());
          await DriftMasterDataRepository(db).seedIfEmpty();

          final repository = DriftInspectionRepository(db);
          await repository.seedIfEmpty();

          final qc = SyntheticSeedData.demoUsers.firstWhere(
            (user) => user.role == UserRole.qualityInspector,
          );

          final seeded = await repository.getInspectionById(
            qc,
            'INS-2026-0415',
          );

          if (seeded == null) {
            throw StateError('Seed inspection was not created.');
          }

          final checklist = seeded.checklist
              .map(
                (item) => InspectionChecklistItem(
                  id: item.id,
                  label: item.label,
                  mandatory: item.mandatory,
                  status: ChecklistStatus.pass,
                ),
              )
              .toList();

          await repository.submitInspection(
            actor: qc,
            eventId: 'STAGE8-TEST-PARTIAL-01',
            inspectionId: seeded.id,
            receivedQuantity: 18,
            acceptedQuantity: 15,
            rejectedQuantity: 3,
            packagingCondition: PackagingCondition.minorWear,
            physicalDamageObserved: true,
            physicalDamageReason:
    'Three units damaged during transit; the remaining 15 are usable.',
            specificationCompliant: true,
            decision: InspectionDecision.partiallyAccepted,
            rejectionReason: 'Three units damaged during transit.',
            checklist: checklist,
            packingStandardCompliant: false,
            packingAbnormalities: 'Packaging abnormality for test.',
          );
        });

        try {
          tester.view.physicalSize = const Size(430, 1200);
          tester.view.devicePixelRatio = 1;

          await tester.pumpWidget(
            ProviderScope(
              overrides: [
                appDatabaseProvider.overrideWithValue(db),
              ],
              child: const MaterialApp(
                home: NotificationsDashboardScreen(),
              ),
            ),
          );

          await pumpFrames(tester, count: 10);

          expect(find.text('INS-2026-0415'), findsOneWidget);

          final queuedFilter = find.widgetWithText(FilterChip, 'Queued');
          await tester.ensureVisible(queuedFilter);
          await tester.tap(queuedFilter);
          await pumpFrames(tester);

          expect(find.text('INS-2026-0415'), findsOneWidget);
          expect(find.text('1 records'), findsOneWidget);

          final deliveredFilter = find.widgetWithText(
            FilterChip,
            'Delivered',
          );
          await tester.ensureVisible(deliveredFilter);
          await tester.tap(deliveredFilter);
          await pumpFrames(tester);

          expect(find.text('No delivery records found.'), findsOneWidget);
          expect(find.text('INS-2026-0415'), findsNothing);
        } finally {
          await tester.pumpWidget(const SizedBox.shrink());
          await pumpFrames(tester);
          await tester.runAsync(() => db.close());
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        }
      },
    );
  });
}
