import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/app_theme.dart';
import '../../../core/constants/app_roles.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../router/route_paths.dart';

class Phase1FoundationScreen extends ConsumerWidget {
  const Phase1FoundationScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.plannedStageLabel,
    this.isHomeDashboard = false,
    this.isMoreDirectory = false,
  });

  final String title;
  final String subtitle;
  final String plannedStageLabel;
  final bool isHomeDashboard;
  final bool isMoreDirectory;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(sessionControllerProvider);
    final perms = ref.watch(rolePermissionsProvider);
    final suppliersAsync = ref.watch(suppliersStreamProvider);
    final materialsAsync = ref.watch(materialsStreamProvider);
    final locationsAsync = ref.watch(storageLocationsStreamProvider);
    final auditAsync = ref.watch(auditEventsStreamProvider);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    StatusBadge(
                      label: perms.label.toUpperCase(),
                      tone: user.role == UserRole.supplier
                          ? StatusTone.warning
                          : StatusTone.info,
                    ),
                    StatusBadge(
                      label: plannedStageLabel,
                      tone: StatusTone.neutral,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        if (isMoreDirectory && user.role != UserRole.supplier) ...[
          _MoreModulesGrid(perms: perms),
          const SizedBox(height: 14),
        ],
        if (isHomeDashboard) ...[
          const _SectionHeader(
            title: 'STAGE 1 DRIFT MASTER DATA (RBAC SCOPED)',
            subtitle:
                'Live SQLite rows read through repository guards. Switching to Supplier isolates records by supplierId.',
          ),
          const SizedBox(height: 8),
          LayoutBuilder(
            builder: (context, constraints) {
              final cols = constraints.maxWidth >= 680 ? 4 : 2;
              return GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: cols,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.65,
                children: [
                  _MetricTile(
                    label: user.role == UserRole.supplier
                        ? 'My Supplier Record'
                        : 'Suppliers in Drift',
                    value: '${suppliersAsync.valueOrNull?.length ?? 0}',
                    tone: StatusTone.info,
                  ),
                  _MetricTile(
                    label: user.role == UserRole.supplier
                        ? 'Assigned Materials'
                        : 'Master Materials',
                    value: '${materialsAsync.valueOrNull?.length ?? 0}',
                    tone: StatusTone.success,
                  ),
                  _MetricTile(
                    label: 'Warehouse Bins',
                    value: perms.canViewInternalWarehouse
                        ? '${locationsAsync.valueOrNull?.length ?? 0}'
                        : 'Blocked',
                    tone: perms.canViewInternalWarehouse
                        ? StatusTone.neutral
                        : StatusTone.danger,
                  ),
                  _MetricTile(
                    label: 'Audit Events',
                    value: perms.canViewInternalAudit
                        ? '${auditAsync.valueOrNull?.length ?? 0}'
                        : 'Blocked',
                    tone: perms.canViewInternalAudit
                        ? StatusTone.warning
                        : StatusTone.danger,
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 16),
          const _SectionHeader(
            title: 'ACTIVE ROLE PERMISSION MATRIX',
            subtitle:
                'Enforced in domain RoleSecurityGuard, repositories, and GoRouter redirects.',
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _PermissionChip('Dock Arrival', perms.canRecordArrival),
                  _PermissionChip('Submit QC', perms.canSubmitInspection),
                  _PermissionChip('Assign Putaway', perms.canAssignPutaway),
                  _PermissionChip(
                    'Internal Warehouse',
                    perms.canViewInternalWarehouse,
                  ),
                  _PermissionChip(
                    'Internal Quarantine',
                    perms.canViewInternalQuarantine,
                  ),
                  _PermissionChip('Internal Audit', perms.canViewInternalAudit),
                  _PermissionChip(
                    'Acknowledge Packing',
                    perms.canAcknowledgePacking,
                  ),
                  _PermissionChip(
                    'Supplier Dispatch',
                    perms.canSubmitSupplierDispatch,
                  ),
                ],
              ),
            ),
          ),
          if (perms.canViewInternalAudit) ...[
            const SizedBox(height: 16),
            const _SectionHeader(
              title: 'RECENT AUDIT TRAIL (DRIFT STAGE 1)',
              subtitle:
                  'Internal compliance feed hidden from external supplier accounts.',
            ),
            const SizedBox(height: 8),
            Card(
              child: auditAsync.when(
                data: (events) => Column(
                  children: events
                      .map(
                        (e) => ListTile(
                          dense: true,
                          title: Text(
                            '${e.action} · ${e.entityRef}',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          subtitle: Text(
                            '${e.details}\n${e.actorName} · ${DateFormatter.dateTime(e.occurredAt)}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          isThreeLine: true,
                        ),
                      )
                      .toList(),
                ),
                loading: () => const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                ),
                error: (err, _) => Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text('Error loading audit trail: $err'),
                ),
              ),
            ),
          ],
        ],
      ],
    );
  }
}

class _MoreModulesGrid extends StatelessWidget {
  const _MoreModulesGrid({required this.perms});

  final RolePermissions perms;

  @override
  Widget build(BuildContext context) {
    final entries = [
      (
        EmployeeModuleId.warehouse,
        'Warehouse & Quarantine',
        RoutePaths.warehouse,
        Icons.warehouse_outlined,
      ),
      (
        EmployeeModuleId.materials,
        'Materials Registry',
        RoutePaths.materials,
        Icons.precision_manufacturing_outlined,
      ),
      (
        EmployeeModuleId.suppliers,
        'Suppliers',
        RoutePaths.suppliers,
        Icons.factory_outlined,
      ),
      (
        EmployeeModuleId.packing,
        'Packing Standards',
        RoutePaths.packing,
        Icons.inventory_2_outlined,
      ),
      (
        EmployeeModuleId.reports,
        'Reports & Audit',
        RoutePaths.reports,
        Icons.analytics_outlined,
      ),
      (
        EmployeeModuleId.notifications,
        'Alerts',
        RoutePaths.notifications,
        Icons.notifications_outlined,
      ),
      (
        EmployeeModuleId.settings,
        'Settings',
        RoutePaths.settings,
        Icons.settings_outlined,
      ),
    ].where((e) => perms.isModuleAllowed(e.$1)).toList();

    return Card(
      child: Column(
        children: entries
            .map(
              (entry) => ListTile(
                leading: Icon(entry.$4, color: AppColors.navyPrimary),
                title: Text(
                  entry.$2,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go(entry.$3),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          subtitle,
          style: const TextStyle(
            color: AppColors.textMuted,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.label,
    required this.value,
    required this.tone,
  });

  final String label;
  final String value;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.textMuted,
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    color: tone == StatusTone.danger
                        ? AppColors.crimsonText
                        : AppColors.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                StatusBadge(
                  label: tone == StatusTone.danger ? 'Denied' : 'Active',
                  tone: tone,
                  compact: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PermissionChip extends StatelessWidget {
  const _PermissionChip(this.label, this.allowed);

  final String label;
  final bool allowed;

  @override
  Widget build(BuildContext context) {
    return StatusBadge(
      label: allowed ? '✓ $label' : '✕ $label',
      tone: allowed ? StatusTone.success : StatusTone.neutral,
      compact: true,
    );
  }
}
