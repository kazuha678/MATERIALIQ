import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/app_theme.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../domain/models/domain_models.dart';
import '../../../router/route_paths.dart';

enum _StageFilter { all, preDispatch, inTransit, arrived, atQc, closed }

const List<(_StageFilter, String)> _filters = [
  (_StageFilter.all, 'All'),
  (_StageFilter.preDispatch, 'Pre-dispatch'),
  (_StageFilter.inTransit, 'In Transit'),
  (_StageFilter.arrived, 'Arrived'),
  (_StageFilter.atQc, 'At QC'),
  (_StageFilter.closed, 'Closed'),
];

StatusTone _stageTone(ShipmentStage stage) {
  return switch (stage) {
    ShipmentStage.draft ||
    ShipmentStage.packing ||
    ShipmentStage.readyForDispatch => StatusTone.neutral,
    ShipmentStage.dispatched || ShipmentStage.inTransit => StatusTone.info,
    ShipmentStage.arrived => StatusTone.warning,
    ShipmentStage.inspectionPending => StatusTone.info,
    ShipmentStage.partiallyAccepted => StatusTone.warning,
    ShipmentStage.rejected => StatusTone.danger,
    ShipmentStage.accepted || ShipmentStage.closed => StatusTone.success,
  };
}

bool _matchesFilter(_StageFilter filter, ShipmentStage stage) {
  return switch (filter) {
    _StageFilter.all => true,
    _StageFilter.preDispatch =>
      stage == ShipmentStage.draft ||
          stage == ShipmentStage.packing ||
          stage == ShipmentStage.readyForDispatch,
    _StageFilter.inTransit =>
      stage == ShipmentStage.dispatched || stage == ShipmentStage.inTransit,
    _StageFilter.arrived => stage == ShipmentStage.arrived,
    _StageFilter.atQc => stage == ShipmentStage.inspectionPending,
    _StageFilter.closed =>
      stage == ShipmentStage.accepted ||
          stage == ShipmentStage.partiallyAccepted ||
          stage == ShipmentStage.rejected ||
          stage == ShipmentStage.closed,
  };
}

class ShipmentsDashboardScreen extends ConsumerStatefulWidget {
  const ShipmentsDashboardScreen({super.key});

  @override
  ConsumerState<ShipmentsDashboardScreen> createState() =>
      _ShipmentsDashboardScreenState();
}

class _ShipmentsDashboardScreenState
    extends ConsumerState<ShipmentsDashboardScreen> {
  String _query = '';
  _StageFilter _filter = _StageFilter.all;

  @override
  Widget build(BuildContext context) {
    final shipmentsAsync = ref.watch(shipmentsStreamProvider);
    final materials =
        ref.watch(materialsStreamProvider).valueOrNull ??
        const <MaterialItem>[];
    final suppliers =
        ref.watch(suppliersStreamProvider).valueOrNull ?? const <Supplier>[];
    final shipments = shipmentsAsync.valueOrNull ?? const <Shipment>[];

    final delayedCount = shipments.where((s) => s.isDelayed).length;
    final atDockCount =
        shipments.where((s) => s.stage == ShipmentStage.arrived).length;
    final inTransitCount =
        shipments
            .where(
              (s) =>
                  s.stage == ShipmentStage.dispatched ||
                  s.stage == ShipmentStage.inTransit,
            )
            .length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Shipments & Dock Arrival',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Track dispatch, transit checkpoints, dock intake, delays, and arrival status.',
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _StatTile(label: 'Total', value: '${shipments.length}'),
                    _StatTile(
                      label: 'In Transit',
                      value: '$inTransitCount',
                      tone: StatusTone.info,
                    ),
                    _StatTile(
                      label: 'At Dock',
                      value: '$atDockCount',
                      tone: StatusTone.warning,
                    ),
                    _StatTile(
                      label: 'Delayed',
                      value: '$delayedCount',
                      tone: StatusTone.danger,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          onChanged:
              (value) => setState(() => _query = value.trim().toLowerCase()),
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search),
            labelText: 'Search shipment, supplier, material, or facility',
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children:
              _filters
                  .map(
                    (entry) => ChoiceChip(
                      label: Text(entry.$2),
                      selected: _filter == entry.$1,
                      onSelected: (_) => setState(() => _filter = entry.$1),
                    ),
                  )
                  .toList(),
        ),
        const SizedBox(height: 12),
        shipmentsAsync.when(
          loading:
              () => const Padding(
                padding: EdgeInsets.all(32),
                child: Center(child: CircularProgressIndicator()),
              ),
          error:
              (err, _) => Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Failed to load shipments: $err',
                    style: const TextStyle(color: AppColors.crimsonText),
                  ),
                ),
              ),
          data: (records) {
            final filtered =
                records.where((shipment) {
                  if (!_matchesFilter(_filter, shipment.stage)) return false;
                  if (_query.isEmpty) return true;

                  final material =
                      materials
                          .where((m) => m.id == shipment.materialId)
                          .firstOrNull;
                  final supplier =
                      suppliers
                          .where((s) => s.id == shipment.supplierId)
                          .firstOrNull;

                  return shipment.shipmentRef.toLowerCase().contains(_query) ||
                      shipment.poNumber.toLowerCase().contains(_query) ||
                      shipment.destinationFacility.toLowerCase().contains(
                        _query,
                      ) ||
                      shipment.carrierName.toLowerCase().contains(_query) ||
                      shipment.vehicleNumber.toLowerCase().contains(_query) ||
                      (material?.materialCode.toLowerCase().contains(_query) ??
                          false) ||
                      (material?.name.toLowerCase().contains(_query) ??
                          false) ||
                      (supplier?.companyName.toLowerCase().contains(_query) ??
                          false);
                }).toList();

            if (filtered.isEmpty) {
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: Text(
                      _query.isNotEmpty
                          ? 'No shipments match "$_query".'
                          : _filter != _StageFilter.all
                          ? 'No shipments match the selected status filter.'
                          : 'No shipments available yet.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              );
            }

            return Column(
              children:
                  filtered.map((shipment) {
                    final material =
                        materials
                            .where((m) => m.id == shipment.materialId)
                            .firstOrNull;
                    final supplier =
                        suppliers
                            .where((s) => s.id == shipment.supplierId)
                            .firstOrNull;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _ShipmentCard(
                        shipment: shipment,
                        material: material,
                        supplier: supplier,
                        onTap:
                            () => context.go(
                              RoutePaths.shipmentDetail(shipment.id),
                            ),
                      ),
                    );
                  }).toList(),
            );
          },
        ),
      ],
    );
  }
}

class _ShipmentCard extends StatelessWidget {
  const _ShipmentCard({
    required this.shipment,
    required this.material,
    required this.supplier,
    required this.onTap,
  });

  final Shipment shipment;
  final MaterialItem? material;
  final Supplier? supplier;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          shipment.shipmentRef,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          material != null
                              ? '${material!.materialCode} — ${material!.name}'
                              : shipment.materialId,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      StatusBadge(
                        label: shipment.stage.label,
                        tone: _stageTone(shipment.stage),
                        compact: true,
                      ),
                      if (shipment.isDelayed) ...[
                        const SizedBox(height: 4),
                        const StatusBadge(
                          label: 'DELAYED',
                          tone: StatusTone.warning,
                          compact: true,
                        ),
                      ],
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _MetaRow(
                icon: Icons.factory_outlined,
                text: supplier?.companyName ?? shipment.supplierId,
              ),
              const SizedBox(height: 4),
              Wrap(
                spacing: 14,
                runSpacing: 4,
                children: [
                  _MetaRow(
                    icon: Icons.event_outlined,
                    text:
                        'ETA ${DateFormatter.shortDate(shipment.expectedDeliveryDate)}',
                  ),
                  _MetaRow(
                    icon: Icons.inventory_2_outlined,
                    text:
                        'Expected ${shipment.expectedQuantity} · Dispatched ${shipment.dispatchedQuantity} ${shipment.unit}',
                  ),
                ],
              ),
              if (shipment.dockBay != null) ...[
                const SizedBox(height: 4),
                _MetaRow(
                  icon: Icons.warehouse_outlined,
                  text: 'Dock ${shipment.dockBay}',
                ),
              ],
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      shipment.poNumber,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right,
                    size: 18,
                    color: AppColors.textMuted,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColors.textMuted),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            text,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    this.tone = StatusTone.neutral,
  });

  final String label;
  final String value;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) {
    final (background, foreground, border) = switch (tone) {
      StatusTone.success => (
        AppColors.emeraldBg,
        AppColors.emeraldText,
        AppColors.emeraldBorder,
      ),
      StatusTone.warning => (
        AppColors.amberBg,
        AppColors.amberText,
        AppColors.amberBorder,
      ),
      StatusTone.danger => (
        AppColors.crimsonBg,
        AppColors.crimsonText,
        AppColors.crimsonBorder,
      ),
      StatusTone.info => (
        AppColors.infoBg,
        AppColors.infoText,
        AppColors.infoBorder,
      ),
      StatusTone.neutral => (
        AppColors.slateBg,
        AppColors.slateText,
        AppColors.borderSubtle,
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: foreground,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: foreground,
            ),
          ),
        ],
      ),
    );
  }
}
