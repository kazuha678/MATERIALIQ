import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:materialiq/app.dart';
import 'package:materialiq/core/constants/app_roles.dart';
import 'package:materialiq/core/errors/app_exception.dart';
import 'package:materialiq/core/providers/app_providers.dart';
import 'package:materialiq/data/repositories/drift_inspection_repository.dart';
import 'package:materialiq/data/repositories/drift_shipment_repository.dart';
import 'package:materialiq/data/repositories/mock_repositories.dart';
import 'package:materialiq/data/seed/synthetic_seed_data.dart';
import 'package:materialiq/database/app_database.dart';
import 'package:materialiq/domain/models/domain_models.dart';
import 'package:materialiq/router/app_router.dart';
import 'package:materialiq/router/route_paths.dart';
import 'package:materialiq/services/demo/demo_inspection_generator.dart';

void main() {
  late AppDatabase db;
  late DemoInspectionGenerator generator;
  late DriftInspectionRepository inspectionRepo;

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

  group('Stage 5C.1: Demo Inspection Generator', () {
    setUp(() async {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      await DriftMasterDataRepository(db).seedIfEmpty();
      await DriftShipmentRepository(db).seedIfEmpty();
      inspectionRepo = DriftInspectionRepository(db);
      await inspectionRepo.seedIfEmpty();
      generator = DemoInspectionGenerator(db, isReleaseMode: false);
    });

    tearDown(() async {
      await db.close();
    });

    test(
      'enforces Administrator-only access and release-mode block',
      () async {
        final admin = userFor(UserRole.administrator);
        final unauthorized = [
          userFor(UserRole.warehouseOperator),
          userFor(UserRole.qualityInspector),
          userFor(UserRole.procurementOfficer),
          userFor(UserRole.supplier, supplierId: 'SUP-01'),
        ];

        for (final actor in unauthorized) {
          await expectLater(
            generator.generatePendingInspection(
              actor: actor,
              requestKey: 'REQ-${actor.role.name}',
              scenario: DemoInspectionScenario.accepted,
            ),
            throwsA(isA<UnauthorizedRoleException>()),
          );
        }

        final releaseGenerator =
            DemoInspectionGenerator(db, isReleaseMode: true);
        await expectLater(
          releaseGenerator.generatePendingInspection(
            actor: admin,
            requestKey: 'REQ-REL-1',
            scenario: DemoInspectionScenario.accepted,
          ),
          throwsA(isA<UnauthorizedRoleException>()),
        );
      },
    );

    test(
      'generates unique pending DEMO inspections for all 3 scenarios, prevents duplicates, and preserves INS-2026-0415',
      () async {
        final admin = userFor(UserRole.administrator);

        final acc = await generator.generatePendingInspection(
          actor: admin,
          requestKey: 'REQ-DEMO-ACC',
          scenario: DemoInspectionScenario.accepted,
        );
        expect(acc.decision, equals(InspectionDecision.pending));
        expect(acc.inspectionRef, startsWith('DEMO-INS-'));
        expect(acc.shipmentRef, startsWith('DEMO-SHP-'));
        expect(acc.acceptedQuantity, equals(40));
        expect(acc.rejectedQuantity, equals(0));
        expect(acc.packingStandardCompliant, isTrue);

        // Duplicate requestKey blocked
        await expectLater(
          generator.generatePendingInspection(
            actor: admin,
            requestKey: 'REQ-DEMO-ACC',
            scenario: DemoInspectionScenario.accepted,
          ),
          throwsA(isA<DuplicateEventException>()),
        );

        final rej = await generator.generatePendingInspection(
          actor: admin,
          requestKey: 'REQ-DEMO-REJ',
          scenario: DemoInspectionScenario.rejected,
        );
        expect(rej.decision, equals(InspectionDecision.pending));
        expect(rej.acceptedQuantity, equals(0));
        expect(rej.rejectedQuantity, equals(40));
        expect(rej.packingStandardCompliant, isFalse);
        expect(rej.id, isNot(equals(acc.id)));

        final part = await generator.generatePendingInspection(
          actor: admin,
          requestKey: 'REQ-DEMO-PART',
          scenario: DemoInspectionScenario.partiallyAccepted,
        );
        expect(part.decision, equals(InspectionDecision.pending));
        expect(part.acceptedQuantity, equals(32));
        expect(part.rejectedQuantity, equals(8));
        expect(
          part.acceptedQuantity + part.rejectedQuantity,
          equals(part.receivedQuantity),
        );

        // Seeded INS-2026-0415 preserved untouched
        final seeded =
            await inspectionRepo.getInspectionById(admin, 'INS-2026-0415');
        expect(seeded, isNotNull);
        expect(seeded!.decision, equals(InspectionDecision.pending));

        // Submitting partially accepted demo inspection creates quarantine with UNASSIGNED_QUARANTINE
        final qc = userFor(UserRole.qualityInspector);
        await inspectionRepo.submitInspection(
          actor: qc,
          eventId: 'EVT-SUB-DEMO-PART',
          inspectionId: part.id,
          receivedQuantity: 40,
          acceptedQuantity: 32,
          rejectedQuantity: 8,
          packagingCondition: PackagingCondition.minorWear,
          physicalDamageObserved: false,
          specificationCompliant: true,
          decision: InspectionDecision.partiallyAccepted,
          rejectionReason: '8 units with crushed corner dunnage.',
          checklist: part.checklist
              .map(
                (c) => InspectionChecklistItem(
                  id: c.id,
                  label: c.label,
                  mandatory: c.mandatory,
                  status: ChecklistStatus.pass,
                ),
              )
              .toList(),
          packingStandardCompliant: false,
          packingAbnormalities: part.packingAbnormalities,
        );

        final quarantines =
            await inspectionRepo.watchQuarantineRecords(qc).first;
        final demoQrn =
            quarantines.firstWhere((q) => q.inspectionId == part.id);
        expect(demoQrn.quantity, equals(8));
        expect(demoQrn.quarantineZoneCode, equals('UNASSIGNED_QUARANTINE'));
        expect(demoQrn.dispositionStatus, equals('Recommended'));
      },
    );

    testWidgets(
      'SettingsScreen shows Demo Inspection Generator only to Administrator',
      timeout: const Timeout(Duration(seconds: 20)),
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 1600);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        final container = ProviderContainer(
          overrides: [appDatabaseProvider.overrideWithValue(db)],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: const MaterialiqApp(),
          ),
        );
        await tester.pump();
        await tester.tap(find.text('Enter Operations Workspace'));
        for (var i = 0; i < 5; i++) {
          await tester.pump(const Duration(milliseconds: 25));
        }

        // Navigate to Settings
        container.read(appRouterProvider).go(RoutePaths.settings);
        for (var i = 0; i < 5; i++) {
          await tester.pump(const Duration(milliseconds: 25));
        }

        expect(find.text('Generate Test Inspection'), findsOneWidget);

        // Switch to Quality Inspector -> generator hidden
        await tester.runAsync(
          () => container
              .read(sessionControllerProvider.notifier)
              .switchRole(UserRole.qualityInspector),
        );
        for (var i = 0; i < 5; i++) {
          await tester.pump(const Duration(milliseconds: 25));
        }
        expect(find.text('Generate Test Inspection'), findsNothing);

        await tester.pumpWidget(const SizedBox.shrink());
        for (var i = 0; i < 5; i++) {
          await tester.pump(const Duration(milliseconds: 25));
        }
      },
    );
  });
}
