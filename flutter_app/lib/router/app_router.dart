import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/constants/app_roles.dart';
import '../core/providers/app_providers.dart';
import '../core/widgets/app_shell.dart';
import '../domain/models/domain_models.dart';
import '../features/auth/presentation/splash_screen.dart';
import '../features/common/presentation/phase1_foundation_screen.dart';
import '../features/inspections/presentation/inspection_execution_screen.dart';
import '../features/inspections/presentation/inspections_queue_screen.dart';
import '../features/scan/presentation/barcode_scan_screen.dart';
import '../features/scan/presentation/scan_entity_detail_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/shipments/presentation/shipment_detail_screen.dart';
import '../features/shipments/presentation/shipments_dashboard_screen.dart';
import 'route_paths.dart';

/// Pure redirect evaluation so router RBAC boundaries are independently unit-tested.
String? evaluateRouteRedirect(UserProfile user, String location) {
  if (location == RoutePaths.splash) {
    return null;
  }

  final isSupplierRoute = RoutePaths.isSupplierPath(location);

  if (user.role == UserRole.supplier) {
    return isSupplierRoute ? null : RoutePaths.supplierHome;
  }

  if (isSupplierRoute) {
    return RoutePaths.employeeHome;
  }

  final moduleId = RoutePaths.employeeModuleForPath(location);
  if (moduleId == null) {
    return RoutePaths.employeeHome;
  }

  final perms = getRolePermissions(user.role);
  if (!perms.isModuleAllowed(moduleId)) {
    return RoutePaths.employeeHome;
  }

  return null;
}

class _SessionRefreshNotifier extends ChangeNotifier {
  void trigger() => notifyListeners();
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = _SessionRefreshNotifier();

  ref.listen<UserProfile>(
    sessionControllerProvider,
    (_, __) => refreshNotifier.trigger(),
  );
  ref.onDispose(refreshNotifier.dispose);

  final router = GoRouter(
    initialLocation: RoutePaths.splash,
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final user = ref.read(sessionControllerProvider);
      return evaluateRouteRedirect(user, state.matchedLocation);
    },
    routes: [
      GoRoute(
        path: RoutePaths.splash,
        builder: (context, state) {
          final user = ref.read(sessionControllerProvider);
          return SplashScreen(
            onContinue: () {
              context.go(
                user.role == UserRole.supplier
                    ? RoutePaths.supplierHome
                    : RoutePaths.employeeHome,
              );
            },
          );
        },
      ),
      ShellRoute(
        builder: (context, state, child) {
          return AppShell(
            currentPath: state.matchedLocation,
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RoutePaths.employeeHome,
            builder: (_, __) => const Phase1FoundationScreen(
              title: 'Plant Material Operations Hub',
              subtitle:
                  'Track. Verify. Receive. Store. Live Stage 1 Drift SQLite master data and role-based access enforcement.',
              plannedStageLabel: 'Phase 1 · Stage 1 Active',
              isHomeDashboard: true,
            ),
          ),
          GoRoute(
            path: RoutePaths.shipments,
            builder: (_, __) => const ShipmentsDashboardScreen(),
          ),
          GoRoute(
            path: '${RoutePaths.shipments}/:id',
            builder: (_, state) => ShipmentDetailScreen(
              shipmentId: state.pathParameters['id']!,
            ),
          ),
          GoRoute(
            path: RoutePaths.scan,
            builder: (_, __) => const BarcodeScanScreen(),
          ),
          GoRoute(
            path: RoutePaths.scanResult,
            builder: (_, state) {
              final result = state.extra as BarcodeLookupResult?;
              if (result == null) {
                return const BarcodeScanScreen();
              }
              return ScanEntityDetailScreen(result: result);
            },
          ),
          GoRoute(
            path: RoutePaths.inspections,
            builder: (_, __) => const InspectionsQueueScreen(),
          ),
          GoRoute(
            path: '${RoutePaths.inspections}/:id',
            builder: (_, state) => InspectionExecutionScreen(
              inspectionId: state.pathParameters['id']!,
            ),
          ),
          GoRoute(
            path: RoutePaths.more,
            builder: (_, __) => const Phase1FoundationScreen(
              title: 'Permitted Plant Modules',
              subtitle:
                  'Secondary operations filtered strictly by the active role permission matrix.',
              plannedStageLabel: 'RBAC Filtered Directory',
              isMoreDirectory: true,
            ),
          ),
          GoRoute(
            path: RoutePaths.warehouse,
            builder: (_, __) => const Phase1FoundationScreen(
              title: 'Warehouse Putaway & Quarantine Isolation',
              subtitle:
                  'Pending-putaway slotting, available storage balances, quarantine isolation, and append-only stock ledger.',
              plannedStageLabel: 'Stage 4 Operational Target',
            ),
          ),
          GoRoute(
            path: RoutePaths.materials,
            builder: (_, __) => const Phase1FoundationScreen(
              title: 'Master Material Registry',
              subtitle:
                  'Material codes, engineering specifications, QR identifiers, and default storage bin mappings.',
              plannedStageLabel: 'Stage 1 Seeded in Drift',
            ),
          ),
          GoRoute(
            path: RoutePaths.suppliers,
            builder: (_, __) => const Phase1FoundationScreen(
              title: 'Supplier Directory & Performance',
              subtitle:
                  'Approved supplier registry, delivery SLA ratings, and quality acceptance benchmarks.',
              plannedStageLabel: 'Stage 1 Seeded in Drift',
            ),
          ),
          GoRoute(
            path: RoutePaths.packing,
            builder: (_, __) => const Phase1FoundationScreen(
              title: 'Industrial Packing Standards',
              subtitle:
                  'VCI corrosion protection, palletization rules, and required supplier handling procedures.',
              plannedStageLabel: 'Stage 2 Drift Table Target',
            ),
          ),
          GoRoute(
            path: RoutePaths.reports,
            builder: (_, __) => const Phase1FoundationScreen(
              title: 'Traceability Reports & Audit Ledger',
              subtitle:
                  'Plant receiving metrics, quarantine summaries, and immutable audit history.',
              plannedStageLabel: 'Stage 4 Operational Target',
            ),
          ),
          GoRoute(
            path: RoutePaths.notifications,
            builder: (_, __) => const Phase1FoundationScreen(
              title: 'Operational Alerts & Escalations',
              subtitle:
                  'Urgent PO notices, transit delays, pending QC alerts, and quarantine dispositions.',
              plannedStageLabel: 'Stage 4 Operational Target',
            ),
          ),
          GoRoute(
            path: RoutePaths.settings,
            builder: (_, __) => const SettingsScreen(),
          ),
          GoRoute(
            path: RoutePaths.supplierHome,
            builder: (_, __) => const Phase1FoundationScreen(
              title: 'Supplier Dispatch Portal',
              subtitle:
                  'Strictly scoped by supplierId. Internal warehouse balances, quarantine zones, and plant audit trails are blocked.',
              plannedStageLabel: 'Phase 1 · Stage 1 Tenant Isolated',
              isHomeDashboard: true,
            ),
          ),
          GoRoute(
            path: RoutePaths.supplierOrders,
            builder: (_, __) => const Phase1FoundationScreen(
              title: 'Assigned Purchase Orders',
              subtitle:
                  'PO acknowledgement workflow and dispatch scheduling scoped to the active supplier.',
              plannedStageLabel: 'Stage 2 Operational Target',
            ),
          ),
          GoRoute(
            path: RoutePaths.supplierShipments,
            builder: (_, __) => const Phase1FoundationScreen(
              title: 'Supplier Dispatches & Transit Updates',
              subtitle:
                  'Active dispatches, transporter details, and transit checkpoint reporting for this supplier only.',
              plannedStageLabel: 'Stage 2 Operational Target',
            ),
          ),
          GoRoute(
            path: RoutePaths.supplierInstructions,
            builder: (_, __) => const Phase1FoundationScreen(
              title: 'Packing & Labeling Instructions',
              subtitle:
                  'Mandatory packing acknowledgement prior to dispatch generation.',
              plannedStageLabel: 'Stage 2 Operational Target',
            ),
          ),
          GoRoute(
            path: RoutePaths.supplierProfile,
            builder: (_, __) => const Phase1FoundationScreen(
              title: 'Supplier Profile & Facility Scope',
              subtitle:
                  'Authorized supplier registration details and contact directory.',
              plannedStageLabel: 'Stage 1 Seeded in Drift',
            ),
          ),
        ],
      ),
    ],
  );

  ref.onDispose(router.dispose);
  return router;
});
