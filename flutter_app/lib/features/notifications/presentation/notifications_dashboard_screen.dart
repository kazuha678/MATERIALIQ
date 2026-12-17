import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/config/app_theme.dart';
import '../../../core/constants/app_roles.dart';
import '../../../core/providers/app_providers.dart';

class NotificationsDashboardScreen extends ConsumerStatefulWidget {
  const NotificationsDashboardScreen({super.key});

  @override
  ConsumerState<NotificationsDashboardScreen> createState() =>
      _NotificationsDashboardScreenState();
}

class _NotificationsDashboardScreenState
    extends ConsumerState<NotificationsDashboardScreen> {
  String _selectedStatus = 'all';

  @override
  Widget build(BuildContext context) {
    final actor = ref.watch(sessionControllerProvider);
    final permissions = getRolePermissions(actor.role);

    if (!permissions.isModuleAllowed(EmployeeModuleId.notifications)) {
      return Scaffold(
        backgroundColor: AppColors.surfaceBackground,
        appBar: AppBar(title: const Text('Notifications')),
        body: const Center(
          child: Text('You do not have access to internal notifications.'),
        ),
      );
    }

    final deliveriesAsync = ref.watch(emailDeliveriesStreamProvider);
    final database = ref.watch(appDatabaseProvider);
    final gateway = ref.watch(notificationDispatchGatewayProvider);

    final rows = deliveriesAsync.valueOrNull ?? const [];
    final deliveries = rows.map((row) {
      return (
        delivery: row.readTable(database.outboxDeliveriesTable),
        event: row.readTable(database.syncOutboxTable),
        inspection: row.readTable(database.inspectionRecordsTable),
      );
    }).toList();

    final delivered = deliveries
        .where((item) => item.delivery.status == 'delivered')
        .length;
    final pending = deliveries
        .where((item) =>
            item.delivery.status == 'queued' ||
            item.delivery.status == 'processing')
        .length;
    final failed = deliveries
        .where((item) =>
            item.delivery.status == 'failed' ||
            item.delivery.status == 'dead_letter')
        .length;
    final conflicts = deliveries
        .where((item) => item.delivery.status == 'conflict')
        .length;

    final filtered = _selectedStatus == 'all'
        ? deliveries
        : deliveries
            .where((item) => item.delivery.status == _selectedStatus)
            .toList();

    return Scaffold(
      backgroundColor: AppColors.surfaceBackground,
      appBar: AppBar(
        title: const Text('Notifications & Alerts'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: () {
              ref.invalidate(emailDeliveriesStreamProvider);
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(emailDeliveriesStreamProvider);
          await Future<void>.delayed(const Duration(milliseconds: 400));
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _ConnectionBanner(isConnected: gateway.isLiveEmailConnected),
            const SizedBox(height: 16),
            const Text(
              'Email delivery overview',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.65,
              children: [
                _MetricCard(
                  label: 'Delivered',
                  value: delivered,
                  icon: Icons.mark_email_read_outlined,
                  color: AppColors.emeraldText,
                  background: AppColors.emeraldBg,
                ),
                _MetricCard(
                  label: 'Pending',
                  value: pending,
                  icon: Icons.schedule_outlined,
                  color: AppColors.amberText,
                  background: AppColors.amberBg,
                ),
                _MetricCard(
                  label: 'Failed / Dead letter',
                  value: failed,
                  icon: Icons.error_outline,
                  color: AppColors.crimsonText,
                  background: AppColors.crimsonBg,
                ),
                _MetricCard(
                  label: 'Conflicts',
                  value: conflicts,
                  icon: Icons.warning_amber_outlined,
                  color: AppColors.infoText,
                  background: AppColors.infoBg,
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Delivery history',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                Text(
                  '${filtered.length} records',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _StatusFilter(
                    label: 'All',
                    selected: _selectedStatus == 'all',
                    onTap: () => setState(() => _selectedStatus = 'all'),
                  ),
                  _StatusFilter(
                    label: 'Delivered',
                    selected: _selectedStatus == 'delivered',
                    onTap: () =>
                        setState(() => _selectedStatus = 'delivered'),
                  ),
                  _StatusFilter(
                    label: 'Queued',
                    selected: _selectedStatus == 'queued',
                    onTap: () => setState(() => _selectedStatus = 'queued'),
                  ),
                  _StatusFilter(
                    label: 'Failed',
                    selected: _selectedStatus == 'failed',
                    onTap: () => setState(() => _selectedStatus = 'failed'),
                  ),
                  _StatusFilter(
                    label: 'Dead letter',
                    selected: _selectedStatus == 'dead_letter',
                    onTap: () =>
                        setState(() => _selectedStatus = 'dead_letter'),
                  ),
                  _StatusFilter(
                    label: 'Conflict',
                    selected: _selectedStatus == 'conflict',
                    onTap: () =>
                        setState(() => _selectedStatus = 'conflict'),
                  ),
                  _StatusFilter(
                    label: 'Processing',
                    selected: _selectedStatus == 'processing',
                    onTap: () =>
                        setState(() => _selectedStatus = 'processing'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            if (deliveriesAsync.isLoading && deliveries.isEmpty)
              const Padding(
                padding: EdgeInsets.all(32),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (deliveriesAsync.hasError)
              _MessageCard(
                icon: Icons.error_outline,
                message: 'Unable to load notification deliveries.',
                detail: '${deliveriesAsync.error}',
              )
            else if (filtered.isEmpty)
              _MessageCard(
                icon: Icons.notifications_none,
                message: 'No delivery records found.',
                detail: _selectedStatus == 'all'
                    ? 'Email notifications will appear here when inspection alerts are generated.'
                    : 'There are no records with this delivery status.',
              )
            else
              ...filtered.map(
                (item) => _DeliveryCard(
                  status: item.delivery.status,
                  attemptCount: item.delivery.attemptCount,
                  createdAt: item.delivery.createdAt,
                  updatedAt: item.delivery.updatedAt,
                  nextAttemptAt: item.delivery.nextAttemptAt,
                  lastError: item.delivery.lastError,
                  inspectionRef: item.inspection.inspectionRef,
                  shipmentRef: item.inspection.shipmentRef,
                  operationType: item.event.operationType,
                ),
              ),
            const SizedBox(height: 24),
            const Text(
              'Delivery status is based on the local outbox. Queued mock notifications are not counted as sent emails.',
              style: TextStyle(
                fontSize: 11,
                color: AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ConnectionBanner extends StatelessWidget {
  const _ConnectionBanner({required this.isConnected});

  final bool isConnected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isConnected ? AppColors.emeraldBg : AppColors.amberBg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isConnected
              ? AppColors.emeraldBorder
              : AppColors.amberBorder,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isConnected ? Icons.check_circle_outline : Icons.info_outline,
            color: isConnected
                ? AppColors.emeraldText
                : AppColors.amberText,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isConnected
                      ? 'Live email gateway connected'
                      : 'Live email gateway not connected',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: isConnected
                        ? AppColors.emeraldText
                        : AppColors.amberText,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isConnected
                      ? 'Email delivery is enabled through the configured gateway.'
                      : 'The current gateway is a mock. Notifications remain queued for retry; no real email is sent.',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.4,
                    color: isConnected
                        ? AppColors.emeraldText
                        : AppColors.amberText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.background,
  });

  final String label;
  final int value;
  final IconData icon;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: color),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          Text(
            '$value',
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusFilter extends StatelessWidget {
  const _StatusFilter({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 7),
      child: FilterChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        showCheckmark: false,
        selectedColor: AppColors.navySurfaceHover,
        backgroundColor: AppColors.cardSurface,
        labelStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: selected ? Colors.white : AppColors.textSecondary,
        ),
        side: BorderSide(
          color: selected
              ? AppColors.navyPrimary
              : AppColors.borderSubtle,
        ),
      ),
    );
  }
}

class _DeliveryCard extends StatelessWidget {
  const _DeliveryCard({
    required this.status,
    required this.attemptCount,
    required this.createdAt,
    required this.updatedAt,
    required this.nextAttemptAt,
    required this.lastError,
    required this.inspectionRef,
    required this.shipmentRef,
    required this.operationType,
  });

  final String status;
  final int attemptCount;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? nextAttemptAt;
  final String? lastError;
  final String inspectionRef;
  final String shipmentRef;
  final String operationType;

  @override
  Widget build(BuildContext context) {
    final style = _statusStyle(status);
    final dateFormat = DateFormat('dd MMM yyyy, hh:mm a');

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  shipmentRef,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: style.background,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: style.border),
                ),
                child: Text(
                  style.label,
                  style: TextStyle(
                    color: style.foreground,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _DetailLine(label: 'Inspection', value: inspectionRef),
          _DetailLine(label: 'Operation', value: operationType),
          _DetailLine(label: 'Attempts', value: '$attemptCount'),
          _DetailLine(
            label: 'Created',
            value: dateFormat.format(createdAt.toLocal()),
          ),
          _DetailLine(
            label: 'Last updated',
            value: dateFormat.format(updatedAt.toLocal()),
          ),
          if (nextAttemptAt != null)
            _DetailLine(
              label: 'Next retry',
              value: dateFormat.format(nextAttemptAt!.toLocal()),
            ),
          if (lastError != null && lastError!.trim().isNotEmpty) ...[
            const SizedBox(height: 9),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.crimsonBg,
                borderRadius: BorderRadius.circular(7),
              ),
              child: Text(
                'Last error: $lastError',
                style: const TextStyle(
                  fontSize: 11,
                  height: 1.4,
                  color: AppColors.crimsonText,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  const _DetailLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.textMuted,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MessageCard extends StatelessWidget {
  const _MessageCard({
    required this.icon,
    required this.message,
    required this.detail,
  });

  final IconData icon;
  final String message;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        children: [
          Icon(icon, size: 30, color: AppColors.textMuted),
          const SizedBox(height: 10),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            detail,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusStyle {
  const _StatusStyle(this.label, this.foreground, this.background, this.border);

  final String label;
  final Color foreground;
  final Color background;
  final Color border;
}

_StatusStyle _statusStyle(String status) {
  switch (status) {
    case 'delivered':
      return const _StatusStyle(
        'DELIVERED',
        AppColors.emeraldText,
        AppColors.emeraldBg,
        AppColors.emeraldBorder,
      );
    case 'queued':
      return const _StatusStyle(
        'QUEUED',
        AppColors.amberText,
        AppColors.amberBg,
        AppColors.amberBorder,
      );
    case 'processing':
      return const _StatusStyle(
        'PROCESSING',
        AppColors.infoText,
        AppColors.infoBg,
        AppColors.infoBorder,
      );
    case 'failed':
      return const _StatusStyle(
        'FAILED',
        AppColors.crimsonText,
        AppColors.crimsonBg,
        AppColors.crimsonBorder,
      );
    case 'dead_letter':
      return const _StatusStyle(
        'DEAD LETTER',
        AppColors.crimsonText,
        AppColors.crimsonBg,
        AppColors.crimsonBorder,
      );
    case 'conflict':
      return const _StatusStyle(
        'CONFLICT',
        AppColors.infoText,
        AppColors.infoBg,
        AppColors.infoBorder,
      );
    case 'skipped':
      return const _StatusStyle(
        'SKIPPED',
        AppColors.slateText,
        AppColors.slateBg,
        AppColors.borderSubtle,
      );
    default:
      return const _StatusStyle(
        'UNKNOWN',
        AppColors.slateText,
        AppColors.slateBg,
        AppColors.borderSubtle,
      );
  }
}
