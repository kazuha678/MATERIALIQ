import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/app_theme.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/utils/id_generator.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../domain/models/domain_models.dart';
import '../../../router/route_paths.dart';

class ScanEntityDetailScreen extends ConsumerStatefulWidget {
  const ScanEntityDetailScreen({super.key, required this.result});

  final BarcodeLookupResult result;

  @override
  ConsumerState<ScanEntityDetailScreen> createState() =>
      _ScanEntityDetailScreenState();
}

class _ScanEntityDetailScreenState
    extends ConsumerState<ScanEntityDetailScreen> {
  bool _openingQc = false;
  String? _qcError;

  Future<void> _openQcInspection(Shipment shipment) async {
    if (_openingQc) return;
    setState(() {
      _openingQc = true;
      _qcError = null;
    });

    try {
      final actor = ref.read(sessionControllerProvider);
      final repo = ref.read(inspectionRepositoryProvider);
      final inspection = await repo.createOrOpenInspectionForShipment(
        actor: actor,
        eventId: IdGenerator.newEventId(),
        shipmentId: shipment.id,
      );
      if (!mounted) return;
      context.go(RoutePaths.inspectionDetail(inspection.id));
    } catch (e) {
      if (mounted) {
        setState(() => _qcError = e.toString());
      }
    } finally {
      if (mounted) {
        setState(() => _openingQc = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final result = widget.result;
    final shipment = result.shipment;
    final material = result.material;
    final po = result.purchaseOrder;
    final supplier = result.supplier;
    final packing = result.packingInstruction;
    final location = result.warehouseLocation;
    final perms = ref.watch(rolePermissionsProvider);

    final canOpenQc = perms.canSubmitInspection &&
        shipment != null &&
        (shipment.stage == ShipmentStage.arrived ||
            shipment.stage == ShipmentStage.inspectionPending);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: () => context.go(RoutePaths.scan),
              icon: const Icon(Icons.arrow_back, size: 16),
              label: const Text('Back to Scanner'),
            ),
            if (canOpenQc)
              ElevatedButton.icon(
                onPressed:
                    _openingQc ? null : () => _openQcInspection(shipment),
                icon: const Icon(Icons.fact_check_outlined, size: 18),
                label: Text(_openingQc ? 'Opening QC...' : 'Open QC Inspection'),
              ),
          ],
        ),
        if (_qcError != null) ...[
          const SizedBox(height: 10),
          Text(
            _qcError!,
            style: const TextStyle(
              color: AppColors.crimsonText,
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    StatusBadge(
                      label: result.outcome.label,
                      tone: StatusTone.success,
                    ),
                    StatusBadge(
                      label: '${result.format.label} · ${result.source.label}',
                      tone: StatusTone.info,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  shipment != null
                      ? 'Shipment ${shipment.shipmentRef}'
                      : 'Material ${material?.materialCode ?? result.normalizedValue}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Scanned: ${result.normalizedValue} · ${DateFormatter.dateTime(result.scannedAt)}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (shipment != null) ...[
          const SizedBox(height: 12),
          _SectionCard(
            title: 'SHIPMENT DETAILS',
            rows: [
              ('Shipment Ref', shipment.shipmentRef),
              ('Stage', shipment.stage.label),
              ('Vehicle', '${shipment.vehicleNumber} (${shipment.carrierName})'),
              ('Quantity', '${shipment.dispatchedQuantity} ${shipment.unit}'),
              ('Dock Bay', shipment.dockBay ?? 'Pending Arrival'),
            ],
          ),
        ],
        if (material != null) ...[
          const SizedBox(height: 12),
          _SectionCard(
            title: 'MATERIAL DETAILS',
            rows: [
              ('Material Code', material.materialCode),
              ('Name', material.name),
              ('Category', material.category),
              ('Specifications', material.specifications),
              ('QR Identifier', material.qrIdentifier),
            ],
          ),
        ],
        if (po != null) ...[
          const SizedBox(height: 12),
          _SectionCard(
            title: 'LINKED PURCHASE ORDER',
            rows: [
              ('PO Number', po.poNumber),
              ('Status', po.status.label),
              ('Ordered Qty', '${po.orderedQuantity} ${po.unit}'),
              ('Required By', DateFormatter.shortDate(po.requiredByDate)),
            ],
          ),
        ],
        if (supplier != null) ...[
          const SizedBox(height: 12),
          _SectionCard(
            title: 'SUPPLIER',
            rows: [
              ('Company', supplier.companyName),
              ('Code', supplier.code),
              ('Location', '${supplier.city}, ${supplier.state}'),
              ('Contact', '${supplier.contactName} (${supplier.contactPhone})'),
            ],
          ),
        ],
        if (packing != null) ...[
          const SizedBox(height: 12),
          _SectionCard(
            title: 'PACKING INSTRUCTIONS',
            rows: [
              ('Standard', '${packing.code} (${packing.revision})'),
              ('Title', packing.title),
              ('Stacking', packing.stackingRestrictions),
              ('Transport', packing.transportRequirements),
            ],
          ),
        ],
        if (location != null) ...[
          const SizedBox(height: 12),
          _SectionCard(
            title: 'WAREHOUSE LOCATION',
            rows: [
              ('Bin Code', location.code),
              ('Zone', location.zoneType.name.toUpperCase()),
              ('Facility', location.facilityId),
            ],
          ),
        ],
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.rows});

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
              (r) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        r.$1,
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
                        r.$2,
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
