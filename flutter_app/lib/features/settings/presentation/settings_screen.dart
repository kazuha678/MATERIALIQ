import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/app_theme.dart';
import '../../../core/constants/app_roles.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/utils/id_generator.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../domain/models/domain_models.dart';
import '../../../router/route_paths.dart';
import '../../../services/demo/demo_inspection_generator.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  DemoInspectionScenario _scenario = DemoInspectionScenario.accepted;
  bool _isGenerating = false;
  InspectionRecord? _lastGenerated;
  String? _error;

  Future<void> _generate() async {
    if (_isGenerating) return;
    setState(() {
      _isGenerating = true;
      _error = null;
    });

    try {
      final actor = ref.read(sessionControllerProvider);
      final generator = ref.read(demoInspectionGeneratorProvider);
      final record = await generator.generatePendingInspection(
        actor: actor,
        requestKey: IdGenerator.newEventId(),
        scenario: _scenario,
      );
      if (mounted) {
        setState(() => _lastGenerated = record);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _error = e.toString());
      }
    } finally {
      if (mounted) {
        setState(() => _isGenerating = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(sessionControllerProvider);
    final perms = ref.watch(rolePermissionsProvider);
    final outboxCount = ref.watch(pendingOutboxCountProvider).valueOrNull ?? 0;
    final showDemoGenerator =
        !kReleaseMode && user.role == UserRole.administrator;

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
                  'Facility & Offline Sync Settings',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Active User: ${user.name} (${perms.label})',
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                Text(
                  'Facility: ${user.facilityName} · Queued Outbox: $outboxCount',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (showDemoGenerator) ...[
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      StatusBadge(
                        label: 'DEVELOPER / DEMO ONLY',
                        tone: StatusTone.warning,
                        compact: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Demo Inspection Generator',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Creates a uniquely identified DEMO shipment and PENDING inspection without modifying existing records.',
                    style: TextStyle(
                      fontSize: 12.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<DemoInspectionScenario>(
                    initialValue: _scenario,
                    decoration: const InputDecoration(
                      labelText: 'Test Scenario',
                    ),
                    items: DemoInspectionScenario.values
                        .map(
                          (s) => DropdownMenuItem(
                            value: s,
                            child: Text(s.label),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _scenario = v);
                    },
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: _isGenerating ? null : _generate,
                    icon: const Icon(Icons.science_outlined, size: 18),
                    label: Text(
                      _isGenerating
                          ? 'Generating...'
                          : 'Generate Test Inspection',
                    ),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      _error!,
                      style: const TextStyle(
                        color: AppColors.crimsonText,
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                  if (_lastGenerated != null) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.emeraldBg,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: AppColors.emeraldBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Created ${_lastGenerated!.inspectionRef} (${_lastGenerated!.shipmentRef})',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppColors.emeraldText,
                            ),
                          ),
                          const SizedBox(height: 6),
                          OutlinedButton(
                            onPressed: () => context.go(
                              RoutePaths.inspectionDetail(_lastGenerated!.id),
                            ),
                            child: const Text('Open in QC'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
