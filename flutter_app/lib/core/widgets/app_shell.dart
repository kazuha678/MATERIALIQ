import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../router/route_paths.dart';
import '../config/app_theme.dart';
import '../constants/app_roles.dart';
import '../providers/app_providers.dart';
import 'role_switcher_sheet.dart';

class _NavDestinationItem {
  const _NavDestinationItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
    required this.path,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;
  final String path;
}

class AppShell extends ConsumerWidget {
  const AppShell({
    super.key,
    required this.currentPath,
    required this.child,
  });

  final String currentPath;
  final Widget child;

  List<_NavDestinationItem> _primaryDestinations(UserRole role) {
    if (role == UserRole.supplier) {
      return const [
        _NavDestinationItem(
          label: 'Portal',
          icon: Icons.home_outlined,
          activeIcon: Icons.home,
          path: RoutePaths.supplierHome,
        ),
        _NavDestinationItem(
          label: 'Orders',
          icon: Icons.assignment_outlined,
          activeIcon: Icons.assignment,
          path: RoutePaths.supplierOrders,
        ),
        _NavDestinationItem(
          label: 'Shipments',
          icon: Icons.local_shipping_outlined,
          activeIcon: Icons.local_shipping,
          path: RoutePaths.supplierShipments,
        ),
        _NavDestinationItem(
          label: 'Packing',
          icon: Icons.inventory_2_outlined,
          activeIcon: Icons.inventory_2,
          path: RoutePaths.supplierInstructions,
        ),
        _NavDestinationItem(
          label: 'Profile',
          icon: Icons.business_outlined,
          activeIcon: Icons.business,
          path: RoutePaths.supplierProfile,
        ),
      ];
    }

    switch (role) {
      case UserRole.warehouseOperator:
        return const [
          _NavDestinationItem(
            label: 'Home',
            icon: Icons.dashboard_outlined,
            activeIcon: Icons.dashboard,
            path: RoutePaths.employeeHome,
          ),
          _NavDestinationItem(
            label: 'Shipments',
            icon: Icons.local_shipping_outlined,
            activeIcon: Icons.local_shipping,
            path: RoutePaths.shipments,
          ),
          _NavDestinationItem(
            label: 'Scan',
            icon: Icons.qr_code_scanner_outlined,
            activeIcon: Icons.qr_code_scanner,
            path: RoutePaths.scan,
          ),
          _NavDestinationItem(
            label: 'Warehouse',
            icon: Icons.warehouse_outlined,
            activeIcon: Icons.warehouse,
            path: RoutePaths.warehouse,
          ),
          _NavDestinationItem(
            label: 'More',
            icon: Icons.grid_view_outlined,
            activeIcon: Icons.grid_view,
            path: RoutePaths.more,
          ),
        ];

      case UserRole.qualityInspector:
        return const [
          _NavDestinationItem(
            label: 'Home',
            icon: Icons.dashboard_outlined,
            activeIcon: Icons.dashboard,
            path: RoutePaths.employeeHome,
          ),
          _NavDestinationItem(
            label: 'Inspections',
            icon: Icons.fact_check_outlined,
            activeIcon: Icons.fact_check,
            path: RoutePaths.inspections,
          ),
          _NavDestinationItem(
            label: 'Scan',
            icon: Icons.qr_code_scanner_outlined,
            activeIcon: Icons.qr_code_scanner,
            path: RoutePaths.scan,
          ),
          _NavDestinationItem(
            label: 'Warehouse',
            icon: Icons.warehouse_outlined,
            activeIcon: Icons.warehouse,
            path: RoutePaths.warehouse,
          ),
          _NavDestinationItem(
            label: 'More',
            icon: Icons.grid_view_outlined,
            activeIcon: Icons.grid_view,
            path: RoutePaths.more,
          ),
        ];

      case UserRole.procurementOfficer:
        return const [
          _NavDestinationItem(
            label: 'Home',
            icon: Icons.dashboard_outlined,
            activeIcon: Icons.dashboard,
            path: RoutePaths.employeeHome,
          ),
          _NavDestinationItem(
            label: 'Shipments',
            icon: Icons.local_shipping_outlined,
            activeIcon: Icons.local_shipping,
            path: RoutePaths.shipments,
          ),
          _NavDestinationItem(
            label: 'Suppliers',
            icon: Icons.factory_outlined,
            activeIcon: Icons.factory,
            path: RoutePaths.suppliers,
          ),
          _NavDestinationItem(
            label: 'Reports',
            icon: Icons.analytics_outlined,
            activeIcon: Icons.analytics,
            path: RoutePaths.reports,
          ),
          _NavDestinationItem(
            label: 'More',
            icon: Icons.grid_view_outlined,
            activeIcon: Icons.grid_view,
            path: RoutePaths.more,
          ),
        ];

      case UserRole.administrator:
        return const [
          _NavDestinationItem(
            label: 'Home',
            icon: Icons.dashboard_outlined,
            activeIcon: Icons.dashboard,
            path: RoutePaths.employeeHome,
          ),
          _NavDestinationItem(
            label: 'Shipments',
            icon: Icons.local_shipping_outlined,
            activeIcon: Icons.local_shipping,
            path: RoutePaths.shipments,
          ),
          _NavDestinationItem(
            label: 'Scan',
            icon: Icons.qr_code_scanner_outlined,
            activeIcon: Icons.qr_code_scanner,
            path: RoutePaths.scan,
          ),
          _NavDestinationItem(
            label: 'Reports',
            icon: Icons.analytics_outlined,
            activeIcon: Icons.analytics,
            path: RoutePaths.reports,
          ),
          _NavDestinationItem(
            label: 'More',
            icon: Icons.grid_view_outlined,
            activeIcon: Icons.grid_view,
            path: RoutePaths.more,
          ),
        ];

      case UserRole.supplier:
        return const [];
    }

     }

  List<_NavDestinationItem> _desktopSidebarDestinations(
    UserRole role,
    RolePermissions perms,
  ) {
    if (role == UserRole.supplier) {
      return _primaryDestinations(role);
    }

    final candidates = [
      (
        EmployeeModuleId.home,
        const _NavDestinationItem(
          label: 'Operations Home',
          icon: Icons.dashboard_outlined,
          activeIcon: Icons.dashboard,
          path: RoutePaths.employeeHome,
        ),
      ),
      (
        EmployeeModuleId.shipments,
        const _NavDestinationItem(
          label: 'Shipments & Dock',
          icon: Icons.local_shipping_outlined,
          activeIcon: Icons.local_shipping,
          path: RoutePaths.shipments,
        ),
      ),
      (
        EmployeeModuleId.scan,
        const _NavDestinationItem(
          label: 'QR Verification',
          icon: Icons.qr_code_scanner_outlined,
          activeIcon: Icons.qr_code_scanner,
          path: RoutePaths.scan,
        ),
      ),
      (
        EmployeeModuleId.inspections,
        const _NavDestinationItem(
          label: 'Quality Inspection',
          icon: Icons.fact_check_outlined,
          activeIcon: Icons.fact_check,
          path: RoutePaths.inspections,
        ),
      ),
      (
        EmployeeModuleId.warehouse,
        const _NavDestinationItem(
          label: 'Warehouse & Quarantine',
          icon: Icons.warehouse_outlined,
          activeIcon: Icons.warehouse,
          path: RoutePaths.warehouse,
        ),
      ),
      (
        EmployeeModuleId.materials,
        const _NavDestinationItem(
          label: 'Materials Registry',
          icon: Icons.precision_manufacturing_outlined,
          activeIcon: Icons.precision_manufacturing,
          path: RoutePaths.materials,
        ),
      ),
      (
        EmployeeModuleId.suppliers,
        const _NavDestinationItem(
          label: 'Suppliers',
          icon: Icons.factory_outlined,
          activeIcon: Icons.factory,
          path: RoutePaths.suppliers,
        ),
      ),
      (
        EmployeeModuleId.packing,
        const _NavDestinationItem(
          label: 'Packing Standards',
          icon: Icons.inventory_2_outlined,
          activeIcon: Icons.inventory_2,
          path: RoutePaths.packing,
        ),
      ),
      (
        EmployeeModuleId.reports,
        const _NavDestinationItem(
          label: 'Reports & Audit',
          icon: Icons.analytics_outlined,
          activeIcon: Icons.analytics,
          path: RoutePaths.reports,
        ),
      ),
      (
        EmployeeModuleId.settings,
        const _NavDestinationItem(
          label: 'Settings',
          icon: Icons.settings_outlined,
          activeIcon: Icons.settings,
          path: RoutePaths.settings,
        ),
      ),
    ];

    return candidates
        .where((pair) => perms.isModuleAllowed(pair.$1))
        .map((pair) => pair.$2)
        .toList();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(sessionControllerProvider);
    final perms = ref.watch(rolePermissionsProvider);
    final outboxCountAsync = ref.watch(pendingOutboxCountProvider);
    final outboxCount = outboxCountAsync.valueOrNull ?? 0;

    final isWide = MediaQuery.sizeOf(context).width >= 900;
    final mobileItems = _primaryDestinations(user.role);
    final selectedMobileIndex = mobileItems.indexWhere(
      (d) => currentPath == d.path || currentPath.startsWith('${d.path}/'),
    );

    final sidebarItems = _desktopSidebarDestinations(user.role, perms);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 58,
        titleSpacing: 16,
        title: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.2),
                ),
              ),
              child: const Icon(
                Icons.precision_manufacturing_outlined,
                color: Colors.white,
                size: 18,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'MATERIALIQ',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    '${perms.label} · ${user.facilityName}',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.white.withValues(alpha: 0.78),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          if (outboxCount > 0)
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: Tooltip(
                message: 'Queued offline operations in local Drift outbox',
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.amber.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: AppColors.amber.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Text(
                    '$outboxCount queued',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: TextButton.icon(
              style: TextButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.white.withValues(alpha: 0.1),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              onPressed: () => RoleSwitcherSheet.show(context),
              icon: const Icon(Icons.swap_horiz, size: 16),
              label: const Text(
                'Demo Role',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
                   Expanded(
            child: Row(
              children: [
                if (isWide)
                  Container(
                    width: 240,
                    color: AppColors.navyPrimary,
                    child: Column(
                      children: [
                        Expanded(
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 12,
                            ),
                            itemCount: sidebarItems.length,
                            itemBuilder: (context, index) {
                              final item = sidebarItems[index];
                              final active = currentPath == item.path;
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: ListTile(
                                  dense: true,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  tileColor: active
                                      ? AppColors.navySurfaceHover
                                      : Colors.transparent,
                                  leading: Icon(
                                    active ? item.activeIcon : item.icon,
                                    color: active
                                        ? Colors.white
                                        : Colors.white.withValues(alpha: 0.72),
                                    size: 20,
                                  ),
                                  title: Text(
                                    item.label,
                                    style: TextStyle(
                                      color: active
                                          ? Colors.white
                                          : Colors.white.withValues(alpha: 0.8),
                                      fontSize: 13,
                                      fontWeight: active
                                          ? FontWeight.w600
                                          : FontWeight.w500,
                                    ),
                                  ),
                                  onTap: () => context.go(item.path),
                                ),
                              );
                            },
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(
                                color: Colors.white.withValues(alpha: 0.12),
                              ),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                user.name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${user.employeeCode} · ${user.title}',
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.65),
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                Expanded(child: child),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: isWide
          ? null
          : NavigationBar(
              backgroundColor: Colors.white,
              elevation: 0,
              height: 64,
              indicatorColor: AppColors.infoBg,
              selectedIndex: selectedMobileIndex >= 0 ? selectedMobileIndex : 0,
              onDestinationSelected: (idx) => context.go(mobileItems[idx].path),
              destinations: mobileItems
                  .map(
                    (d) => NavigationDestination(
                      icon: Icon(d.icon, color: AppColors.textMuted),
                      selectedIcon: Icon(
                        d.activeIcon,
                        color: AppColors.navyPrimary,
                      ),
                      label: d.label,
                    ),
                  )
                  .toList(),
            ),
    );
  }
}
