import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:materialiq/app.dart';
import 'package:materialiq/core/constants/app_roles.dart';
import 'package:materialiq/core/providers/app_providers.dart';
import 'package:materialiq/data/repositories/drift_shipment_repository.dart';
import 'package:materialiq/data/repositories/mock_repositories.dart';
import 'package:materialiq/data/seed/synthetic_seed_data.dart';
import 'package:materialiq/database/app_database.dart';
import 'package:materialiq/domain/models/domain_models.dart';

void main() {
  Future<void> pumpFrames(WidgetTester tester, {int count = 8}) async {
    for (var i = 0; i < count; i++) {
      await tester.pump(const Duration(milliseconds: 25));
    }
  }

  Finder fieldWithLabel(String label) {
    return find.byWidgetPredicate(
      (widget) => widget is TextField && widget.decoration?.labelText == label,
    );
  }

  testWidgets(
    'renders the shipment dashboard, opens details, and records dock arrival persistently',
    timeout: const Timeout(Duration(seconds: 30)),
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(800, 4000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      late AppDatabase db;
      late DriftShipmentRepository repo;
      await tester.runAsync(() async {
        db = AppDatabase.forTesting(NativeDatabase.memory());
        await DriftMasterDataRepository(db).seedIfEmpty();
        repo = DriftShipmentRepository(db);
        await repo.seedIfEmpty();
      });

      try {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [appDatabaseProvider.overrideWithValue(db)],
            child: const MaterialiqApp(),
          ),
        );
        await tester.pump();

        await tester.tap(find.text('Enter Operations Workspace'));
        await pumpFrames(tester);

        await tester.tap(find.text('Shipments'));
        await pumpFrames(tester);

        expect(find.text('Shipments & Dock Arrival'), findsOneWidget);
        expect(find.text('SHP-2026-0898'), findsOneWidget);
        expect(find.text('SHP-2026-0894'), findsOneWidget);
        expect(find.textContaining('Expected 120'), findsOneWidget);
        expect(find.textContaining('ETA'), findsWidgets);

        await tester.tap(find.text('SHP-2026-0898'));
        await pumpFrames(tester);

        expect(find.text('SHIPMENT INFORMATION'), findsOneWidget);
        expect(find.text('VEHICLE & TRANSPORT'), findsOneWidget);
        expect(find.text('DOCK, ARRIVAL & DEPARTURE'), findsOneWidget);
        expect(find.text('CHECKPOINT HISTORY'), findsOneWidget);
        expect(find.text('Record Dock Arrival'), findsOneWidget);
        expect(find.textContaining('Salem Toll Plaza'), findsOneWidget);

        await tester.tap(find.text('Record Dock Arrival'));
        await pumpFrames(tester);

        expect(find.byType(TextField), findsNWidgets(3));
        await tester.enterText(fieldWithLabel('Dock bay *'), 'Dock 05');
        await tester.enterText(
          fieldWithLabel('POD / unloading note'),
          'Ten caged pallets unloaded intact.',
        );
        await tester.tap(find.text('Record Arrival'));
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 150)),
        );
        await pumpFrames(tester);

        final admin = SyntheticSeedData.demoUsers.firstWhere(
          (u) => u.role == UserRole.administrator,
        );
        await tester.runAsync(() async {
          final shipment = await repo.getShipmentById(admin, 'SHP-01');
          expect(shipment, isNotNull);
          expect(shipment!.stage, ShipmentStage.arrived);
          expect(shipment.dockBay, 'Dock 05');
          expect(shipment.actualArrivalDate, isNotNull);

          final arrival = await repo.getVehicleArrivalByShipmentId(
            admin,
            'SHP-01',
          );
          expect(arrival, isNotNull);
          expect(arrival!.dockBay, 'Dock 05');
          expect(arrival.notes, 'Ten caged pallets unloaded intact.');
        });

        await tester.tap(find.text('Back to Shipments'));
        await pumpFrames(tester);

        expect(find.text('SHP-2026-0898'), findsWidgets);
        expect(find.text('Arrived'), findsWidgets);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        await pumpFrames(tester);
        await tester.runAsync(() => db.close());
      }
    },
  );
}
