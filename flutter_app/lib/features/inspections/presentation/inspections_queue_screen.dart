import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/app_theme.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../domain/models/domain_models.dart';
import '../../../router/route_paths.dart';

class InspectionsQueueScreen extends ConsumerStatefulWidget {
  const InspectionsQueueScreen({super.key});

  @override
  ConsumerState<InspectionsQueueScreen> createState() =>
      _InspectionsQueueScreenState();
}

class _InspectionsQueueScreenState
    extends ConsumerState<InspectionsQueueScreen> {
  bool _showHistory = false;
  String _query = '';
  InspectionDecision? _historyDecisionFilter;

  @override
  Widget build(BuildContext context) {
    final inspectionsAsync = ref.watch(inspectionsStreamProvider);
    final materials = ref.watch(materialsStreamProvider).valueOrNull ?? const [];
    final suppliers = ref.watch(suppliersStreamProvider).valueOrNull ?? const [];
    final instructions =
        ref.watch(packingInstructionsStreamProvider).valueOrNull ?? const [];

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
                  'Incoming Quality Inspection',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Verify packing compliance, mandatory checks, and quarantine dispositions.',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment<bool>(
                      value: false,
                      label: Text('Pending Queue'),
                      icon: Icon(Icons.pending_actions, size: 16),
                    ),
                    ButtonSegment<bool>(
                      value: true,
                      label: Text('Completed History'),
                      icon: Icon(Icons.history, size: 16),
                    ),
                  ],
                  selected: {_showHistory},
                  onSelectionChanged: (val) {
                    setState(() {
                      _showHistory = val.first;
                      _historyDecisionFilter = null;
                    });
                  },
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          onChanged: (v) => setState(() => _query = v.trim().toLowerCase()),
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search),
            labelText: 'Search inspection, shipment, material, or supplier',
          ),
        ),
        if (_showHistory) ...[
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              ChoiceChip(
                label: const Text('All'),
                selected: _historyDecisionFilter == null,
                onSelected: (_) => setState(() => _historyDecisionFilter = null),
              ),
              ChoiceChip(
                label: const Text('Accepted'),
                selected:
                    _historyDecisionFilter == InspectionDecision.accepted,
                onSelected: (_) => setState(
                  () => _historyDecisionFilter = InspectionDecision.accepted,
                ),
              ),
              ChoiceChip(
                label: const Text('Partially Accepted'),
                selected: _historyDecisionFilter ==
                    InspectionDecision.partiallyAccepted,
                onSelected: (_) => setState(
                  () => _historyDecisionFilter =
                      InspectionDecision.partiallyAccepted,
                ),
              ),
              ChoiceChip(
                label: const Text('Rejected'),
                selected:
                    _historyDecisionFilter == InspectionDecision.rejected,
                onSelected: (_) => setState(
                  () => _historyDecisionFilter = InspectionDecision.rejected,
                ),
              ),
            ],
          ),
        ],
        const SizedBox(height: 12),
        inspectionsAsync.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(32),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (err, _) => Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Failed to load inspections: $err',
                style: const TextStyle(color: AppColors.crimsonText),
              ),
            ),
          ),
          data: (records) {
            final filtered = records.where((r) {
              final isPending = r.decision == InspectionDecision.pending;
              if (_showHistory && isPending) return false;
              if (!_showHistory && !isPending) return false;
              if (_showHistory &&
                  _historyDecisionFilter != null &&
                  r.decision != _historyDecisionFilter) {
                return false;
              }
              if (_query.isEmpty) return true;

              final mat =
                  materials.where((m) => m.id == r.materialId).firstOrNull;
              final sup =
                  suppliers.where((s) => s.id == r.supplierId).firstOrNull;
              final pkg = instructions
                  .where((p) => p.id == r.packingInstructionId)
                  .firstOrNull;

              return r.inspectionRef.toLowerCase().contains(_query) ||
                  r.shipmentRef.toLowerCase().contains(_query) ||
                  (mat?.materialCode.toLowerCase().contains(_query) ?? false) ||
                  (mat?.name.toLowerCase().contains(_query) ?? false) ||
                  (sup?.companyName.toLowerCase().contains(_query) ?? false) ||
                  (pkg?.code.toLowerCase().contains(_query) ?? false);
            }).toList();

            if (filtered.isEmpty) {
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: Text(
                      _showHistory
                          ? 'No completed inspections match your filter.'
                          : 'No pending inspections in the QC queue.',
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
              children: filtered.map((record) {
                final mat =
                    materials.where((m) => m.id == record.materialId).firstOrNull;
                final sup =
                    suppliers.where((s) => s.id == record.supplierId).firstOrNull;
                final pkg = instructions
                    .where((p) => p.id == record.packingInstructionId)
                    .firstOrNull;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () =>
                          context.go(RoutePaths.inspectionDetail(record.id)),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    '${record.inspectionRef} · ${record.shipmentRef}',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                                InspectionDecisionBadge(
                                  decision: record.decision,
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              mat != null
                                  ? '${mat.materialCode} — ${mat.name}'
                                  : record.materialId,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Supplier: ${sup?.companyName ?? record.supplierId}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Packing Std: ${pkg != null ? '${pkg.code} (${pkg.revision})' : record.packingInstructionId} · Qty: ${record.receivedQuantity}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textMuted,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Created: ${DateFormatter.dateTime(record.createdAt)}',
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: AppColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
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
