import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/app_theme.dart';
import '../../../core/constants/app_roles.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/utils/id_generator.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../domain/models/domain_models.dart';
import '../../../domain/rules/materialiq_rules.dart';
import '../../../router/route_paths.dart';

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

bool _canOperate(RolePermissions permissions) {
  return permissions.canRecordArrival ||
      permissions.canSubmitInspection ||
      permissions.canSubmitSupplierDispatch ||
      permissions.canManageSuppliers;
}

class ShipmentDetailScreen extends ConsumerStatefulWidget {
  const ShipmentDetailScreen({super.key, required this.shipmentId});

  final String shipmentId;

  @override
  ConsumerState<ShipmentDetailScreen> createState() =>
      _ShipmentDetailScreenState();
}

class _ShipmentDetailScreenState extends ConsumerState<ShipmentDetailScreen> {
  bool _busy = false;
  String? _error;

  @override
  Widget build(BuildContext context) {
    final shipmentAsync = ref.watch(
      shipmentByIdStreamProvider(widget.shipmentId),
    );
    final arrivals =
        ref.watch(vehicleArrivalsStreamProvider).valueOrNull ??
        const <VehicleArrivalRecord>[];
    final materials =
        ref.watch(materialsStreamProvider).valueOrNull ??
        const <MaterialItem>[];
    final suppliers =
        ref.watch(suppliersStreamProvider).valueOrNull ?? const <Supplier>[];
    final permissions = ref.watch(rolePermissionsProvider);

    return shipmentAsync.when(
      loading:
          () => const Padding(
            padding: EdgeInsets.all(32),
            child: Center(child: CircularProgressIndicator()),
          ),
      error:
          (err, _) => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const _BackButton(),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Failed to load shipment: $err',
                    style: const TextStyle(color: AppColors.crimsonText),
                  ),
                ),
              ),
            ],
          ),
      data: (shipment) {
        if (shipment == null) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const _BackButton(),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.search_off,
                        size: 36,
                        color: AppColors.textMuted,
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Shipment not found',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'This shipment may no longer exist or is outside your supplier scope.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 14),
                      ElevatedButton(
                        onPressed: () => context.go(RoutePaths.shipments),
                        child: const Text('Back to Shipments'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }

        final material =
            materials.where((m) => m.id == shipment.materialId).firstOrNull;
        final supplier =
            suppliers.where((s) => s.id == shipment.supplierId).firstOrNull;
        final arrival =
            arrivals.where((a) => a.shipmentId == shipment.id).firstOrNull;

        final nextStages =
            ShipmentStage.values
                .where(
                  (stage) => canTransitionShipmentStage(shipment.stage, stage),
                )
                .toList();
        final canOperate = _canOperate(permissions);
        final canRecordArrival =
            permissions.canRecordArrival &&
            (shipment.stage == ShipmentStage.dispatched ||
                shipment.stage == ShipmentStage.inTransit) &&
            arrival == null;
        final canReportDelay =
            permissions.canReportDelay &&
            shipment.stage != ShipmentStage.closed;
        final canRecordCheckpoint =
            canOperate && shipment.stage != ShipmentStage.closed;
        final canAdvanceStage = canOperate && nextStages.isNotEmpty;

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const _BackButton(),
            const SizedBox(height: 12),
            if (_busy) ...[
              const LinearProgressIndicator(minHeight: 3),
              const SizedBox(height: 10),
            ],
            if (_error != null) ...[
              Card(
                color: AppColors.crimsonBg,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 18,
                        color: AppColors.crimsonText,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _error!,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppColors.crimsonText,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Dismiss error',
                        icon: const Icon(Icons.close, size: 18),
                        color: AppColors.crimsonText,
                        onPressed: () => setState(() => _error = null),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
            _HeaderCard(
              shipment: shipment,
              supplierName: supplier?.companyName ?? shipment.supplierId,
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'OPERATIONS',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                        color: AppColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (!canRecordArrival &&
                        !canReportDelay &&
                        !canRecordCheckpoint &&
                        !canAdvanceStage)
                      const Text(
                        'No operational actions are available for your role at this stage.',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: AppColors.textSecondary,
                        ),
                      )
                    else
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          if (canRecordArrival)
                            ElevatedButton.icon(
                              onPressed:
                                  _busy
                                      ? null
                                      : () => _recordDockArrival(shipment),
                              icon: const Icon(
                                Icons.local_shipping_outlined,
                                size: 18,
                              ),
                              label: const Text('Record Dock Arrival'),
                            ),
                          if (canReportDelay)
                            OutlinedButton.icon(
                              onPressed:
                                  _busy ? null : () => _reportDelay(shipment),
                              icon: const Icon(
                                Icons.schedule_outlined,
                                size: 18,
                              ),
                              label: const Text('Report Delay'),
                            ),
                          if (canRecordCheckpoint)
                            OutlinedButton.icon(
                              onPressed:
                                  _busy
                                      ? null
                                      : () => _recordCheckpoint(shipment),
                              icon: const Icon(
                                Icons.my_location_outlined,
                                size: 18,
                              ),
                              label: const Text('Record Checkpoint'),
                            ),
                          if (canAdvanceStage)
                            OutlinedButton.icon(
                              onPressed:
                                  _busy
                                      ? null
                                      : () =>
                                          _advanceStage(shipment, nextStages),
                              icon: const Icon(
                                Icons.trending_flat_outlined,
                                size: 18,
                              ),
                              label: const Text('Advance Stage'),
                            ),
                        ],
                      ),
                    if (canAdvanceStage) ...[
                      const SizedBox(height: 8),
                      Text(
                        'Permitted next stage: ${nextStages.map((s) => s.label).join(', ')}',
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            _InfoSection(
              title: 'SHIPMENT INFORMATION',
              rows: [
                ('Shipment Reference', shipment.shipmentRef),
                ('Purchase Order', shipment.poNumber),
                ('Supplier', supplier?.companyName ?? shipment.supplierId),
                (
                  'Material',
                  material != null
                      ? '${material.materialCode} — ${material.name}'
                      : shipment.materialId,
                ),
                ('Destination', shipment.destinationFacility),
                (
                  'Expected Quantity',
                  '${shipment.expectedQuantity} ${shipment.unit}',
                ),
                (
                  'Dispatched Quantity',
                  '${shipment.dispatchedQuantity} ${shipment.unit}',
                ),
                (
                  'Accepted Quantity',
                  '${shipment.acceptedQuantity} ${shipment.unit}',
                ),
                (
                  'Rejected Quantity',
                  '${shipment.rejectedQuantity} ${shipment.unit}',
                ),
                ('Package Count', '${shipment.packageCount}'),
                ('QR Identifier', shipment.qrIdentifier),
                ('Sync Status', shipment.syncStatus.name),
              ],
            ),
            const SizedBox(height: 12),
            _InfoSection(
              title: 'VEHICLE & TRANSPORT',
              rows: [
                ('Carrier', shipment.carrierName),
                ('Vehicle Number', shipment.vehicleNumber),
                ('Driver', shipment.driverName),
                ('Driver Phone', shipment.driverPhone),
              ],
            ),
            const SizedBox(height: 12),
            _InfoSection(
              title: 'DOCK, ARRIVAL & DEPARTURE',
              rows: [
                ('Dock Bay', shipment.dockBay ?? 'Not assigned'),
                (
                  'Dispatch Timestamp',
                  DateFormatter.dateTime(shipment.dispatchDate),
                ),
                (
                  'Expected Arrival',
                  DateFormatter.dateTime(shipment.expectedDeliveryDate),
                ),
                (
                  'Actual Arrival',
                  DateFormatter.dateTime(shipment.actualArrivalDate),
                ),
                (
                  'Gate-In Timestamp',
                  arrival != null
                      ? DateFormatter.dateTime(arrival.gateInAt)
                      : '—',
                ),
                (
                  'Verification Started',
                  arrival != null
                      ? DateFormatter.dateTime(arrival.verificationStartedAt)
                      : '—',
                ),
                (
                  'Verification Completed',
                  arrival != null
                      ? DateFormatter.dateTime(arrival.verificationCompletedAt)
                      : '—',
                ),
                (
                  'Gate-Out / Departure',
                  arrival != null
                      ? DateFormatter.dateTime(arrival.gateExitAt)
                      : '—',
                ),
                (
                  'Vehicle Turnaround',
                  arrival?.turnaroundMinutes != null
                      ? '${arrival!.turnaroundMinutes} min'
                      : '—',
                ),
                ('POD Reference', shipment.proofOfDeliveryRef ?? '—'),
                ('POD Note', shipment.proofOfDeliveryNote ?? '—'),
              ],
            ),
            if (shipment.isDelayed || shipment.delayReason != null) ...[
              const SizedBox(height: 12),
              _InfoSection(
                title: 'DELAY & REVISED ETA',
                rows: [
                  ('Delayed', shipment.isDelayed ? 'Yes' : 'No'),
                  ('Reason', shipment.delayReason ?? '—'),
                  (
                    'Revised ETA',
                    DateFormatter.dateTime(shipment.expectedDeliveryDate),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 12),
            _CheckpointTimeline(checkpoints: shipment.checkpoints),
          ],
        );
      },
    );
  }

  Future<void> _run(
    Future<void> Function() action,
    String successMessage,
  ) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });

    try {
      await action();
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(successMessage)));
    } catch (error) {
      if (!mounted) return;
      setState(() => _error = error.toString());
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _recordDockArrival(Shipment shipment) async {
    final input = await showDialog<({String dockBay, String podNote})>(
      context: context,
      builder: (_) => _DockArrivalDialog(shipment: shipment),
    );
    if (input == null || !mounted) return;

    final actor = ref.read(sessionControllerProvider);
    final repository = ref.read(shipmentRepositoryProvider);
    await _run(() async {
      await repository.recordDockArrival(
        actor: actor,
        eventId: IdGenerator.newEventId(),
        shipmentId: shipment.id,
        dockBay: input.dockBay,
        podNote: input.podNote,
      );
    }, 'Dock arrival recorded for ${shipment.shipmentRef}.');
  }

  Future<void> _reportDelay(Shipment shipment) async {
    final input = await showDialog<({String reason, DateTime revisedEta})>(
      context: context,
      builder: (_) => _DelayDialog(shipment: shipment),
    );
    if (input == null || !mounted) return;

    final actor = ref.read(sessionControllerProvider);
    final repository = ref.read(shipmentRepositoryProvider);
    await _run(() async {
      await repository.reportShipmentDelay(
        actor: actor,
        eventId: IdGenerator.newEventId(),
        shipmentId: shipment.id,
        reason: input.reason,
        newExpectedDeliveryDate: input.revisedEta,
      );
    }, 'Delay reported for ${shipment.shipmentRef}.');
  }

  Future<void> _recordCheckpoint(Shipment shipment) async {
    final note = await showDialog<String>(
      context: context,
      builder: (_) => _CheckpointDialog(stage: shipment.stage),
    );
    if (note == null || !mounted) return;

    final actor = ref.read(sessionControllerProvider);
    final repository = ref.read(shipmentRepositoryProvider);
    await _run(() async {
      await repository.recordShipmentCheckpoint(
        actor: actor,
        eventId: IdGenerator.newEventId(),
        shipmentId: shipment.id,
        note: note,
      );
    }, 'Checkpoint recorded for ${shipment.shipmentRef}.');
  }

  Future<void> _advanceStage(
    Shipment shipment,
    List<ShipmentStage> nextStages,
  ) async {
    final input = await showDialog<({ShipmentStage stage, String note})>(
      context: context,
      builder:
          (_) =>
              _AdvanceStageDialog(shipment: shipment, nextStages: nextStages),
    );
    if (input == null || !mounted) return;

    final actor = ref.read(sessionControllerProvider);
    final repository = ref.read(shipmentRepositoryProvider);
    await _run(() async {
      await repository.advanceShipmentStage(
        actor: actor,
        eventId: IdGenerator.newEventId(),
        shipmentId: shipment.id,
        nextStage: input.stage,
        note: input.note,
      );
    }, 'Shipment advanced to ${input.stage.label}.');
  }
}

class _DockArrivalDialog extends StatefulWidget {
  const _DockArrivalDialog({required this.shipment});

  final Shipment shipment;

  @override
  State<_DockArrivalDialog> createState() => _DockArrivalDialogState();
}

class _DockArrivalDialogState extends State<_DockArrivalDialog> {
  late final TextEditingController _dockController;
  final TextEditingController _podController = TextEditingController();
  String? _error;

  @override
  void initState() {
    super.initState();
    _dockController = TextEditingController(
      text: widget.shipment.dockBay ?? '',
    );
  }

  @override
  void dispose() {
    _dockController.dispose();
    _podController.dispose();
    super.dispose();
  }

  void _submit() {
    final dockBay = _dockController.text.trim();
    if (dockBay.isEmpty) {
      setState(() => _error = 'Dock bay is required.');
      return;
    }
    Navigator.pop(context, (
      dockBay: dockBay,
      podNote: _podController.text.trim(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Record Dock Arrival'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Logs gate-in, assigns the dock bay, and moves the shipment to Arrived.',
              style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _dockController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Dock bay *',
                hintText: 'e.g. Dock 03',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _podController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'POD / unloading note',
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(
                _error!,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.crimsonText,
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(onPressed: _submit, child: const Text('Record Arrival')),
      ],
    );
  }
}

class _DelayDialog extends StatefulWidget {
  const _DelayDialog({required this.shipment});

  final Shipment shipment;

  @override
  State<_DelayDialog> createState() => _DelayDialogState();
}

class _DelayDialogState extends State<_DelayDialog> {
  final TextEditingController _reasonController = TextEditingController();
  late DateTime _revisedEta;
  String? _error;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now().toUtc();
    final baseline =
        widget.shipment.expectedDeliveryDate.isAfter(now)
            ? widget.shipment.expectedDeliveryDate
            : now;
    _revisedEta = baseline.add(const Duration(days: 1));
  }

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final firstDate = widget.shipment.dispatchDate.toLocal();
    final lastDate = (widget.shipment.dispatchDate.isAfter(DateTime.now())
            ? widget.shipment.dispatchDate
            : DateTime.now())
        .add(const Duration(days: 365));
    final initialDate = _revisedEta.toLocal();
    final picked = await showDatePicker(
      context: context,
      initialDate:
          initialDate.isBefore(firstDate)
              ? firstDate
              : initialDate.isAfter(lastDate)
              ? lastDate
              : initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );
    if (picked != null && mounted) {
      setState(
        () =>
            _revisedEta =
                DateTime(picked.year, picked.month, picked.day, 23, 59).toUtc(),
      );
    }
  }

  void _submit() {
    final reason = _reasonController.text.trim();
    if (reason.isEmpty) {
      setState(() => _error = 'Delay reason is required.');
      return;
    }
    if (_revisedEta.isBefore(widget.shipment.dispatchDate)) {
      setState(
        () => _error = 'Revised ETA cannot be earlier than dispatch date.',
      );
      return;
    }
    Navigator.pop(context, (reason: reason, revisedEta: _revisedEta));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Report Shipment Delay'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _reasonController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Delay reason *',
                hintText: 'e.g. Highway congestion near Krishnagiri.',
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.slateBg,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppColors.borderSubtle),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.event_outlined,
                    size: 18,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'REVISED ETA',
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.4,
                            color: AppColors.textMuted,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          DateFormatter.dateTime(_revisedEta),
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(onPressed: _pickDate, child: const Text('Change')),
                ],
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(
                _error!,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.crimsonText,
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _submit,
          child: const Text('Submit Delay Report'),
        ),
      ],
    );
  }
}

class _CheckpointDialog extends StatefulWidget {
  const _CheckpointDialog({required this.stage});

  final ShipmentStage stage;

  @override
  State<_CheckpointDialog> createState() => _CheckpointDialogState();
}

class _CheckpointDialogState extends State<_CheckpointDialog> {
  final TextEditingController _noteController = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _submit() {
    final note = _noteController.text.trim();
    if (note.isEmpty) {
      setState(() => _error = 'Checkpoint note is required.');
      return;
    }
    Navigator.pop(context, note);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Record Shipment Checkpoint'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Adds a history event at the current stage: ${widget.stage.label}.',
              style: const TextStyle(
                fontSize: 12.5,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _noteController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Checkpoint note *',
                hintText: 'e.g. Crossed Salem toll plaza.',
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(
                _error!,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.crimsonText,
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _submit,
          child: const Text('Save Checkpoint'),
        ),
      ],
    );
  }
}

class _AdvanceStageDialog extends StatefulWidget {
  const _AdvanceStageDialog({required this.shipment, required this.nextStages});

  final Shipment shipment;
  final List<ShipmentStage> nextStages;

  @override
  State<_AdvanceStageDialog> createState() => _AdvanceStageDialogState();
}

class _AdvanceStageDialogState extends State<_AdvanceStageDialog> {
  final TextEditingController _noteController = TextEditingController();
  late ShipmentStage _selectedStage;

  @override
  void initState() {
    super.initState();
    _selectedStage = widget.nextStages.first;
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _submit() {
    Navigator.pop(context, (
      stage: _selectedStage,
      note: _noteController.text.trim(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Advance Shipment Stage'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Current stage: ${widget.shipment.stage.label}',
              style: const TextStyle(
                fontSize: 12.5,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<ShipmentStage>(
              initialValue: _selectedStage,
              decoration: const InputDecoration(
                labelText: 'Permitted next stage',
              ),
              items:
                  widget.nextStages
                      .map(
                        (stage) => DropdownMenuItem(
                          value: stage,
                          child: Text(stage.label),
                        ),
                      )
                      .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedStage = value);
                }
              },
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _noteController,
              maxLines: 2,
              decoration: const InputDecoration(labelText: 'Transition note'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(onPressed: _submit, child: const Text('Advance Stage')),
      ],
    );
  }
}

class _BackButton extends StatelessWidget {
  const _BackButton();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: OutlinedButton.icon(
        onPressed: () => context.go(RoutePaths.shipments),
        icon: const Icon(Icons.arrow_back, size: 16),
        label: const Text('Back to Shipments'),
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard({required this.shipment, required this.supplierName});

  final Shipment shipment;
  final String supplierName;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    shipment.shipmentRef,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    StatusBadge(
                      label: shipment.stage.label,
                      tone: _stageTone(shipment.stage),
                    ),
                    if (shipment.isDelayed) ...[
                      const SizedBox(height: 4),
                      const StatusBadge(
                        label: 'DELAYED',
                        tone: StatusTone.warning,
                      ),
                    ],
                  ],
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              '${shipment.poNumber} · $supplierName',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              '${shipment.destinationFacility} · Updated ${DateFormatter.dateTime(shipment.updatedAt)}',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoSection extends StatelessWidget {
  const _InfoSection({required this.title, required this.rows});

  final String title;
  final List<(String, String)> rows;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
                color: AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 8),
            ...rows.map(
              (row) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        row.$1,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 3,
                      child: Text(
                        row.$2,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CheckpointTimeline extends StatelessWidget {
  const _CheckpointTimeline({required this.checkpoints});

  final List<ShipmentCheckpoint> checkpoints;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'CHECKPOINT HISTORY',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                      color: AppColors.textMuted,
                    ),
                  ),
                ),
                Text(
                  '${checkpoints.length} events',
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (checkpoints.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'No checkpoints recorded yet.',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              )
            else
              ...checkpoints.map(
                (checkpoint) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 9,
                        height: 9,
                        margin: const EdgeInsets.only(top: 4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color:
                              checkpoint.isDelayEvent
                                  ? AppColors.amber
                                  : AppColors.navyPrimary,
                        ),
                      ),
                      const SizedBox(width: 9),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                StatusBadge(
                                  label: checkpoint.stage.label,
                                  tone: _stageTone(checkpoint.stage),
                                  compact: true,
                                ),
                                if (checkpoint.isDelayEvent)
                                  const StatusBadge(
                                    label: 'DELAY EVENT',
                                    tone: StatusTone.warning,
                                    compact: true,
                                  ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              checkpoint.note,
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${DateFormatter.dateTime(checkpoint.occurredAt)} · ${checkpoint.actorName}',
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: AppColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
