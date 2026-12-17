import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/widgets/resizable_evidence_viewer.dart';
import 'package:go_router/go_router.dart';
import 'dart:io';
import '../../../services/evidence/local_evidence_picker.dart';
import '../../../core/config/app_theme.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/utils/id_generator.dart';
import '../../../core/widgets/confirmation_dialog.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../domain/models/domain_models.dart';
import '../../../domain/rules/materialiq_rules.dart';
import '../../../router/route_paths.dart';

class InspectionExecutionScreen extends ConsumerStatefulWidget {
  const InspectionExecutionScreen({super.key, required this.inspectionId});

  final String inspectionId;

  @override
  ConsumerState<InspectionExecutionScreen> createState() =>
      _InspectionExecutionScreenState();
}

class _InspectionExecutionScreenState
    extends ConsumerState<InspectionExecutionScreen> {
  bool _initialized = false;
  bool _isSubmitting = false;
  List<String> _validationErrors = const [];

  late List<InspectionChecklistItem> _checklist;
  late PackagingCondition _packagingCondition;
  late bool _physicalDamageObserved;
  late bool _specificationCompliant;
  late bool _packingStandardCompliant;
  late InspectionDecision _decision;

  final TextEditingController _receivedCtrl = TextEditingController();
  final TextEditingController _acceptedCtrl = TextEditingController();
  final TextEditingController _rejectedCtrl = TextEditingController();
  final TextEditingController _abnormalitiesCtrl = TextEditingController();
  final TextEditingController _physicalDamageReasonCtrl =
    TextEditingController();
  final TextEditingController _rejectionReasonCtrl = TextEditingController();

  @override
  void dispose() {
    _receivedCtrl.dispose();
    _acceptedCtrl.dispose();
    _rejectedCtrl.dispose();
    _abnormalitiesCtrl.dispose();
    _physicalDamageReasonCtrl.dispose();
    _rejectionReasonCtrl.dispose();
    super.dispose();
  }

  void _initFromRecord(InspectionRecord record) {
    if (_initialized) return;
    _initialized = true;
    _checklist = List<InspectionChecklistItem>.from(record.checklist);
    _packagingCondition = record.packagingCondition;
    _physicalDamageObserved = record.physicalDamageObserved;
    _specificationCompliant = record.specificationCompliant;
    _packingStandardCompliant = record.packingStandardCompliant;
    _decision = record.decision;
    _receivedCtrl.text = '${record.receivedQuantity}';
    _acceptedCtrl.text = '${record.acceptedQuantity}';
    _rejectedCtrl.text = '${record.rejectedQuantity}';
    _abnormalitiesCtrl.text = record.packingAbnormalities;
    _physicalDamageReasonCtrl.text = record.physicalDamageReason;
    _rejectionReasonCtrl.text = record.rejectionReason;
  }

  Future<void> _submit(
    InspectionRecord record, {
    int? dispatchedQuantity,
  }) async {
    if (_isSubmitting) return;
    final received = int.tryParse(_receivedCtrl.text.trim()) ?? -1;
    final accepted = int.tryParse(_acceptedCtrl.text.trim()) ?? -1;
    final rejected = int.tryParse(_rejectedCtrl.text.trim()) ?? -1;

    final check = validateInspectionSubmission(
      checklist: _checklist,
      packagingCondition: _packagingCondition,
      decision: _decision,
      expectedQuantity: record.expectedQuantity,
      dispatchedQuantity: dispatchedQuantity,
      receivedQuantity: received,
      acceptedQuantity: accepted,
      rejectedQuantity: rejected,
      rejectionReason: _rejectionReasonCtrl.text,
      specificationCompliant: _specificationCompliant,
      packingStandardCompliant: _packingStandardCompliant,
      packingAbnormalities: _abnormalitiesCtrl.text,
      physicalDamageObserved: _physicalDamageObserved,
      physicalDamageReason: _physicalDamageReasonCtrl.text,
    );

    if (!check.valid) {
      setState(() => _validationErrors = check.errors);
      return;
    }

    setState(() => _validationErrors = const []);

    final confirmed = await ConfirmationDialog.show(
      context,
      title: 'Confirm Quality Inspection',
      message:
          'Finalize ${record.inspectionRef} for ${record.shipmentRef}? Historical inspections cannot be modified after submission.',
      confirmLabel: 'Submit Inspection',
      variant:
          _decision == InspectionDecision.rejected
              ? ConfirmationVariant.danger
              : ConfirmationVariant.primary,
      details: [
        ConfirmationDetail(label: 'Decision', value: _decision.label),
        ConfirmationDetail(label: 'Received', value: '$received'),
        ConfirmationDetail(label: 'Accepted', value: '$accepted'),
        ConfirmationDetail(label: 'Rejected', value: '$rejected'),
      ],
    );
    if (!confirmed || !mounted) return;

    setState(() => _isSubmitting = true);
    try {
      final actor = ref.read(sessionControllerProvider);
      await ref
          .read(inspectionRepositoryProvider)
          .submitInspection(
            actor: actor,
            eventId: IdGenerator.newEventId(),
            inspectionId: record.id,
            receivedQuantity: received,
            acceptedQuantity: accepted,
            rejectedQuantity: rejected,
            packagingCondition: _packagingCondition,
            physicalDamageObserved: _physicalDamageObserved,
            specificationCompliant: _specificationCompliant,
            decision: _decision,
            rejectionReason: _rejectionReasonCtrl.text,
            checklist: _checklist,
            packingStandardCompliant: _packingStandardCompliant,
            packingAbnormalities: _abnormalitiesCtrl.text,
          );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Inspection ${record.inspectionRef} submitted.'),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _validationErrors = [e.toString()]);
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  Future<void> _openEvidenceImage(InspectionEvidence evidence) async {
    final imageFile = File(evidence.localFilePath);

    if (!await imageFile.exists()) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Evidence image file is unavailable.')),
      );
      return;
    }

    if (!mounted) return;

    await showDialog<void>(
      context: context,
      builder:
          (dialogContext) => Dialog.fullscreen(
            backgroundColor: const Color(0xFF080D14),
            child: Scaffold(
              backgroundColor: const Color(0xFF080D14),
              body: SafeArea(
                child: ResizableEvidenceViewer(
                  imageFile: imageFile,
                  title:
                      evidence.caption.isEmpty
                          ? 'Evidence Image'
                          : evidence.caption,
                  onClose: () => Navigator.of(dialogContext).pop(),
                ),
              ),
            ),
          ),
    );
  }

  Future<void> _showAddEvidenceDialog(InspectionRecord record) async {
    String localFilePath = '';
    String caption = '';
    String mimeType = 'image/jpeg';

    final picker = ref.read(localEvidencePickerProvider);

    // Step 1: Choose camera or gallery and pick an image.
    if (picker.isDevicePickerAvailable) {
      final source = await showDialog<EvidenceSource>(
        context: context,
        builder:
            (ctx) => AlertDialog(
              title: const Text('Add Inspection Evidence'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    leading: const Icon(Icons.camera_alt),
                    title: const Text('Take Photo'),
                    onTap: () => Navigator.of(ctx).pop(EvidenceSource.camera),
                  ),
                  ListTile(
                    leading: const Icon(Icons.photo_library),
                    title: const Text('Choose from Gallery'),
                    onTap: () => Navigator.of(ctx).pop(EvidenceSource.gallery),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: const Text('Cancel'),
                ),
              ],
            ),
      );

      if (source == null || !mounted) return;

      try {
        final picked = await picker.pickEvidence(source: source);

        if (!mounted || picked == null) return;

        localFilePath = picked.localFilePath;
        mimeType = picked.mimeType;
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Could not select evidence: $e')),
          );
        }
        return;
      }
    }

    if (!mounted) return;

    // Step 2: Enter caption and confirm attachment.
    final added = await showDialog<bool>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            scrollable: true,
            title: const Text('Attach Local Evidence'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!picker.isDevicePickerAvailable)
                  const Padding(
                    padding: EdgeInsets.only(bottom: 10),
                    child: Text(
                      'Device picker unavailable. Enter local evidence metadata below.',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ),
                if (picker.isDevicePickerAvailable)
                  Text(
                    'Selected image: ${localFilePath.split(Platform.pathSeparator).last}',
                    style: const TextStyle(fontSize: 12),
                  ),
                TextFormField(
                  initialValue: localFilePath,
                  onChanged: (value) => localFilePath = value,
                  decoration: const InputDecoration(
                    labelText: 'Local File Path / Filename',
                    hintText: '/local/evidence/photo.jpg',
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  initialValue: caption,
                  onChanged: (value) => caption = value,
                  decoration: const InputDecoration(
                    labelText: 'Caption',
                    hintText: 'e.g. Packaging condition at Dock 02',
                  ),
                ),
              ],
            ),
            actions: [
              OutlinedButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  FocusScope.of(ctx).unfocus();
                  Navigator.of(ctx).pop(true);
                },
                child: const Text('Attach'),
              ),
            ],
          ),
    );

    // Step 3: Save evidence metadata to the local database.
    if (added == true && localFilePath.trim().isNotEmpty && mounted) {
      try {
        final actor = ref.read(sessionControllerProvider);

        await ref
            .read(inspectionRepositoryProvider)
            .addInspectionEvidence(
              actor: actor,
              eventId: IdGenerator.newEventId(),
              inspectionId: record.id,
              localFilePath: localFilePath.trim(),
              mimeType: mimeType,
              caption: caption.trim(),
            );

        if (mounted) {
          ref.invalidate(inspectionsStreamProvider);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Evidence attached successfully.')),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Could not attach evidence: $e')),
          );
        }
      }
    }
  }

  Future<void> _showAssignQuarantineDialog(
    QuarantineRecord qrn,
    List<WarehouseLocation> quarantineZones,
  ) async {
    if (quarantineZones.isEmpty) return;
    String selectedZone = quarantineZones.first.code;
    String selectedDisposition = 'Isolated';

    final ok = await showDialog<bool>(
      context: context,
      builder:
          (ctx) => StatefulBuilder(
            builder:
                (ctx, setDialogState) => AlertDialog(
                  title: const Text('Assign Quarantine Zone'),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DropdownButtonFormField<String>(
                        initialValue: selectedZone,
                        decoration: const InputDecoration(
                          labelText: 'Quarantine Zone',
                        ),
                        items:
                            quarantineZones
                                .map(
                                  (z) => DropdownMenuItem(
                                    value: z.code,
                                    child: Text(z.code),
                                  ),
                                )
                                .toList(),
                        onChanged: (v) {
                          if (v != null) setDialogState(() => selectedZone = v);
                        },
                      ),
                      const SizedBox(height: 10),
                      DropdownButtonFormField<String>(
                        initialValue: selectedDisposition,
                        decoration: const InputDecoration(
                          labelText: 'Disposition',
                        ),
                        items:
                            const ['Isolated', 'ReturnedToSupplier', 'Scrapped']
                                .map(
                                  (d) => DropdownMenuItem(
                                    value: d,
                                    child: Text(d),
                                  ),
                                )
                                .toList(),
                        onChanged: (v) {
                          if (v != null) {
                            setDialogState(() => selectedDisposition = v);
                          }
                        },
                      ),
                    ],
                  ),
                  actions: [
                    OutlinedButton(
                      onPressed: () => Navigator.of(ctx).pop(false),
                      child: const Text('Cancel'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        FocusScope.of(ctx).unfocus();
                        Navigator.of(ctx).pop(true);
                      },
                      child: const Text('Confirm'),
                    ),
                  ],
                ),
          ),
    );

    if (ok == true && mounted) {
      final actor = ref.read(sessionControllerProvider);
      await ref
          .read(inspectionRepositoryProvider)
          .assignQuarantineZoneAndDisposition(
            actor: actor,
            eventId: IdGenerator.newEventId(),
            quarantineId: qrn.id,
            quarantineZoneCode: selectedZone,
            dispositionStatus: selectedDisposition,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final inspectionsAsync = ref.watch(inspectionsStreamProvider);
    final perms = ref.watch(rolePermissionsProvider);
    final shipments =
        ref.watch(shipmentsStreamProvider).valueOrNull ?? const [];
    final pos = ref.watch(purchaseOrdersStreamProvider).valueOrNull ?? const [];
    final materials =
        ref.watch(materialsStreamProvider).valueOrNull ?? const [];
    final suppliers =
        ref.watch(suppliersStreamProvider).valueOrNull ?? const [];
    final quarantines =
        ref.watch(quarantineRecordsStreamProvider).valueOrNull ?? const [];
    final locations =
        ref.watch(storageLocationsStreamProvider).valueOrNull ?? const [];

    return inspectionsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text('Error: $err')),
      data: (records) {
        final record =
            records.where((r) => r.id == widget.inspectionId).firstOrNull;
        if (record == null) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Inspection record not found.'),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () => context.go(RoutePaths.inspections),
                  child: const Text('Back to QC Queue'),
                ),
              ],
            ),
          );
        }

        _initFromRecord(record);
        final isEditable =
            perms.canSubmitInspection &&
            record.decision == InspectionDecision.pending;
        final shipment =
            shipments.where((s) => s.id == record.shipmentId).firstOrNull;
        final po =
            shipment != null
                ? pos.where((p) => p.id == shipment.poId).firstOrNull
                : null;
        final material =
            materials.where((m) => m.id == record.materialId).firstOrNull;
        final supplier =
            suppliers.where((s) => s.id == record.supplierId).firstOrNull;
        final linkedQuarantines =
            quarantines.where((q) => q.inspectionId == record.id).toList();
        final quarantineZones =
            locations
                .where(
                  (l) =>
                      l.zoneType == WarehouseZoneType.quarantine && l.isActive,
                )
                .toList();

        Map<String, dynamic> snapshot = const {};
        try {
          snapshot =
              jsonDecode(record.packingSnapshotJson) as Map<String, dynamic>;
        } catch (_) {}

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                onPressed: () => context.go(RoutePaths.inspections),
                icon: const Icon(Icons.arrow_back, size: 16),
                label: const Text('Back to QC Queue'),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            record.inspectionRef,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        InspectionDecisionBadge(decision: record.decision),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Shipment: ${record.shipmentRef} Â· PO: ${po?.poNumber ?? 'â€”'}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Text(
                      'Material: ${material != null ? '${material.materialCode} â€” ${material.name}' : record.materialId}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Text(
                      'Supplier: ${supplier?.companyName ?? record.supplierId}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Expected Packing Standard Snapshot
            Card(
              color: AppColors.infoBg,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'EXPECTED PACKING STANDARD Â· ${snapshot['code'] ?? record.packingInstructionId} (${snapshot['revision'] ?? ''})',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.infoText,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${snapshot['title'] ?? 'Approved Packing Standard'}',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    if (snapshot['requiredMaterials'] is List) ...[
                      const SizedBox(height: 6),
                      Text(
                        'Required Materials: ${(snapshot['requiredMaterials'] as List).join(', ')}',
                        style: const TextStyle(fontSize: 12.5),
                      ),
                    ],
                    if (snapshot['stackingRestrictions'] != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Stacking: ${snapshot['stackingRestrictions']}',
                        style: const TextStyle(fontSize: 12.5),
                      ),
                    ],
                    if (snapshot['handlingPrecautions'] is List) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Precautions: ${(snapshot['handlingPrecautions'] as List).join(' ')}',
                        style: const TextStyle(fontSize: 12.5),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Observed Packing & Checklist
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'OBSERVED PACKING & CHECKLIST',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...List.generate(_checklist.length, (idx) {
                      final item = _checklist[idx];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${item.mandatory ? '* ' : ''}${item.label}',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 8,
                              children: [
                                ChoiceChip(
                                  label: const Text('Pass'),
                                  selected: item.status == ChecklistStatus.pass,
                                  onSelected:
                                      isEditable
                                          ? (_) => setState(() {
                                            _checklist[idx] =
                                                InspectionChecklistItem(
                                                  id: item.id,
                                                  label: item.label,
                                                  mandatory: item.mandatory,
                                                  status: ChecklistStatus.pass,
                                                );
                                          })
                                          : null,
                                ),
                                ChoiceChip(
                                  label: const Text('Fail'),
                                  selected: item.status == ChecklistStatus.fail,
                                  onSelected:
                                      isEditable
                                          ? (_) => setState(() {
                                            _checklist[idx] =
                                                InspectionChecklistItem(
                                                  id: item.id,
                                                  label: item.label,
                                                  mandatory: item.mandatory,
                                                  status: ChecklistStatus.fail,
                                                );
                                          })
                                          : null,
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }),
                    const Divider(),
                    const SizedBox(height: 10),
                    DropdownButtonFormField<PackagingCondition>(
                      initialValue: _packagingCondition,
                      decoration: const InputDecoration(
                        labelText: 'Observed Packaging Condition',
                      ),
                      items:
                          PackagingCondition.values
                              .map(
                                (c) => DropdownMenuItem(
                                  value: c,
                                  child: Text(c.label),
                                ),
                              )
                              .toList(),
                      onChanged:
                          isEditable
                              ? (v) {
                                if (v != null) {
                                  setState(() => _packagingCondition = v);
                                }
                              }
                              : null,
                    ),
                    const SizedBox(height: 8),
                    SwitchListTile(
  contentPadding: EdgeInsets.zero,
  title: const Text(
    'Physical damage observed',
    style: TextStyle(fontSize: 13),
  ),
  value: _physicalDamageObserved,
  onChanged:
      isEditable
          ? (v) => setState(() => _physicalDamageObserved = v)
          : null,
),
if (_physicalDamageObserved) ...[
  const SizedBox(height: 8),
  TextField(
    controller: _physicalDamageReasonCtrl,
    enabled: isEditable,
    maxLines: 3,
    decoration: const InputDecoration(
      labelText: 'Physical Damage Explanation *',
      hintText:
          'Describe the damage and explain whether the material is still usable.',
      alignLabelWithHint: true,
      border: OutlineInputBorder(),
    ),
  ),
],
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text(
                        'Material specifications verified compliant',
                        style: TextStyle(fontSize: 13),
                      ),
                      value: _specificationCompliant,
                      onChanged:
                          isEditable
                              ? (v) =>
                                  setState(() => _specificationCompliant = v)
                              : null,
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text(
                        'Actual packing matches approved standard',
                        style: TextStyle(fontSize: 13),
                      ),
                      value: _packingStandardCompliant,
                      onChanged:
                          isEditable
                              ? (v) =>
                                  setState(() => _packingStandardCompliant = v)
                              : null,
                    ),
                    TextField(
                      controller: _abnormalitiesCtrl,
                      enabled: isEditable,
                      decoration: const InputDecoration(
                        labelText: 'Packing Abnormality Remarks',
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _receivedCtrl,
                            enabled: isEditable,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Received',
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: _acceptedCtrl,
                            enabled: isEditable,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Accepted',
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: _rejectedCtrl,
                            enabled: isEditable,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Rejected',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<InspectionDecision>(
                      initialValue: _decision,
                      decoration: const InputDecoration(
                        labelText: 'Inspection Decision',
                      ),
                      items:
                          InspectionDecision.values
                              .map(
                                (d) => DropdownMenuItem(
                                  value: d,
                                  child: Text(d.label),
                                ),
                              )
                              .toList(),
                      onChanged:
                          isEditable
                              ? (v) {
                                if (v != null) setState(() => _decision = v);
                              }
                              : null,
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _rejectionReasonCtrl,
                      enabled: isEditable,
                      decoration: const InputDecoration(
                        labelText: 'Rejection / Discrepancy Reason',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (_validationErrors.isNotEmpty) ...[
              const SizedBox(height: 10),
              Card(
                color: AppColors.crimsonBg,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:
                        _validationErrors
                            .map(
                              (e) => Text(
                                'â€¢ $e',
                                style: const TextStyle(
                                  color: AppColors.crimsonText,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            )
                            .toList(),
                  ),
                ),
              ),
            ],
            if (isEditable) ...[
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed:
                    _isSubmitting
                        ? null
                        : () => _submit(
                          record,
                          dispatchedQuantity: shipment?.dispatchedQuantity,
                        ),
                icon: const Icon(Icons.check_circle_outline),
                label: Text(
                  _isSubmitting ? 'Submitting...' : 'Submit Inspection',
                ),
              ),
            ],
            const SizedBox(height: 12),
            // Local Evidence Attachments
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'LOCAL EVIDENCE ATTACHMENTS',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        if (perms.canSubmitInspection)
                          OutlinedButton.icon(
                            onPressed: () => _showAddEvidenceDialog(record),
                            icon: const Icon(Icons.attach_file, size: 16),
                            label: const Text('Add Evidence'),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (record.evidence.isEmpty)
                      const Text(
                        'No local evidence attached.',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: AppColors.textMuted,
                        ),
                      )
                    else
                      ...record.evidence.map((ev) {
                        final imageFile = File(ev.localFilePath);
                        final fileName =
                            ev.localFilePath.split(Platform.pathSeparator).last;

                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 5),
                          child: ListTile(
                            onTap: () => _openEvidenceImage(ev),
                            contentPadding: const EdgeInsets.all(8),
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.file(
                                imageFile,
                                width: 64,
                                height: 64,
                                fit: BoxFit.cover,
                                errorBuilder:
                                    (context, error, stackTrace) => Container(
                                      width: 64,
                                      height: 64,
                                      color: Colors.black12,
                                      child: const Icon(
                                        Icons.broken_image_outlined,
                                        size: 28,
                                      ),
                                    ),
                              ),
                            ),
                            title: Text(
                              ev.caption.isEmpty
                                  ? 'Inspection evidence'
                                  : ev.caption,
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Text(
                              '$fileName\n${ev.capturedBy} · ${DateFormatter.dateTime(ev.capturedAt)} · ${ev.mimeType}',
                              style: const TextStyle(fontSize: 11),
                            ),
                            trailing: const Icon(Icons.open_in_full, size: 18),
                          ),
                        );
                      }),
                  ],
                ),
              ),
            ),
            if (perms.canViewInternalQuarantine &&
                linkedQuarantines.isNotEmpty) ...[
              const SizedBox(height: 12),
              Card(
                color: AppColors.amberBg,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'QUARANTINE RECOMMENDATIONS',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.amberText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...linkedQuarantines.map(
                        (q) => Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${q.quantity} ${q.unit} Â· Status: ${q.dispositionStatus} Â· Zone: ${q.quarantineZoneCode}',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              'Reason: ${q.reason}',
                              style: const TextStyle(fontSize: 12),
                            ),
                            if ((perms.canAssignPutaway ||
                                    perms.canSubmitInspection ||
                                    perms.canApproveAdjustments) &&
                                quarantineZones.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              OutlinedButton(
                                onPressed:
                                    () => _showAssignQuarantineDialog(
                                      q,
                                      quarantineZones,
                                    ),
                                child: const Text('Assign Quarantine Zone'),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
