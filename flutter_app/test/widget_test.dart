import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:materialiq/app.dart';
import 'package:materialiq/core/providers/app_providers.dart';
import 'package:materialiq/data/repositories/mock_repositories.dart';
import 'package:materialiq/database/app_database.dart';

void main() {
  testWidgets(
    'MATERIALIQ boots offline with Drift seed data and enters operations hub',
    timeout: const Timeout(Duration(seconds: 20)),
    (WidgetTester tester) async {
      late AppDatabase db;
      await tester.runAsync(() async {
        db = AppDatabase.forTesting(NativeDatabase.memory());
        final masterDataRepo = DriftMasterDataRepository(db);
        await masterDataRepo.seedIfEmpty();
      });

      try {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              appDatabaseProvider.overrideWithValue(db),
            ],
            child: const MaterialiqApp(),
          ),
        );
        await tester.pump();

        expect(find.text('MATERIALIQ'), findsOneWidget);
        expect(find.text('Enter Operations Workspace'), findsOneWidget);

        await tester.tap(find.text('Enter Operations Workspace'));
        for (var i = 0; i < 5; i++) {
          await tester.pump(const Duration(milliseconds: 20));
        }

        expect(find.text('Plant Material Operations Hub'), findsOneWidget);
        expect(find.text('Suppliers in Drift'), findsOneWidget);
        expect(find.text('Master Materials'), findsOneWidget);
        expect(find.text('5'), findsAtLeastNWidgets(2));
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        for (var i = 0; i < 5; i++) {
          await tester.pump(const Duration(milliseconds: 50));
        }
        await tester.runAsync(() => db.close());
      }
    },
  );
}
