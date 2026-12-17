
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/config/app_theme.dart';
import '../../../core/constants/app_roles.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/utils/id_generator.dart';
import '../../../domain/models/domain_models.dart';

class WarehouseDashboardScreen extends ConsumerWidget {
  const WarehouseDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actor = ref.watch(sessionControllerProvider);
    final permissions = getRolePermissions(actor.role);

    final lots = ref.watch(inventoryLotsStreamProvider);
    final movements = ref.watch(warehouseMovementsStreamProvider);
    final locations = ref.watch(storageLocationsStreamProvider);
    final quarantine = ref.watch(quarantineRecordsStreamProvider);
    final materials = ref.watch(materialsStreamProvider);

    final inventory = lots.valueOrNull ?? const <InventoryLot>[];
    final stockMovements =
        movements.valueOrNull ?? const <StockMovement>[];
    final warehouseLocations =
        locations.valueOrNull ?? const <WarehouseLocation>[];
    final quarantineRecords =
        quarantine.valueOrNull ?? const <QuarantineRecord>[];
    final materialItems =
        materials.valueOrNull ?? const <MaterialItem>[];

    final facilityLots = inventory
        .where((lot) => lot.facilityId == actor.facilityId)
        .toList();

    final pendingLots = facilityLots
        .where((lot) => lot.status == InventoryLotStatus.pendingPutaway)
        .toList();

    final availableLots = facilityLots
        .where((lot) => lot.status == InventoryLotStatus.available)
        .toList();

    final facilityQuarantine = quarantineRecords
        .where((record) => record.facilityId == actor.facilityId)
        .toList();

    final quarantineUnits = facilityQuarantine.fold<int>(
      0,
      (total, record) => total + record.quantity,
    );

    final storageLocations = warehouseLocations
        .where(
          (location) =>
              location.facilityId == actor.facilityId &&
              location.isActive &&
              location.zoneType == WarehouseZoneType.storage,
        )
        .toList();

    final facilityMovements = stockMovements
        .where((movement) => movement.facilityId == actor.facilityId)
        .toList()
      ..sort((a, b) => b.occurredAt.compareTo(a.occurredAt));

    return Scaffold(
      backgroundColor: AppColors.surfaceBackground,
      appBar: AppBar(
        title: const Text(
          'Warehouse Operations',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: AppColors.navyPrimary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(inventoryLotsStreamProvider);
          ref.invalidate(warehouseMovementsStreamProvider);
          ref.invalidate(storageLocationsStreamProvider);
          ref.invalidate(quarantineRecordsStreamProvider);
          ref.invalidate(materialsStreamProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildHeader(actor),
            const SizedBox(height: 20),

            const _SectionHeading(
              title: 'Warehouse overview',
              subtitle: 'Current inventory and operational status',
            ),
            const SizedBox(height: 12),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _MetricCard(
                  title: 'Pending putaway',
                  value: '${pendingLots.length}',
                  icon: Icons.move_to_inbox_outlined,
                  color: AppColors.infoBlue,
                ),
                _MetricCard(
                  title: 'Available lots',
                  value: '${availableLots.length}',
                  icon: Icons.inventory_2_outlined,
                  color: AppColors.emerald,
                ),
                _MetricCard(
                  title: 'Quarantined units',
                  value: '$quarantineUnits',
                  icon: Icons.gpp_bad_outlined,
                  color: AppColors.crimson,
                ),
                _MetricCard(
                  title: 'Stock movements',
                  value: '${facilityMovements.length}',
                  icon: Icons.swap_horiz,
                  color: AppColors.amber,
                ),
              ],
            ),

            const SizedBox(height: 24),

            _SectionHeading(
              title: 'Pending putaway',
              subtitle:
                  '${pendingLots.length} QC-cleared lot(s) awaiting storage',
              trailing: permissions.canAssignPutaway
                  ? const Icon(
                      Icons.verified_user_outlined,
                      color: AppColors.emerald,
                    )
                  : null,
            ),
            const SizedBox(height: 12),

            if (lots.isLoading && lots.valueOrNull == null)
              const _LoadingCard()
            else if (lots.hasError && lots.valueOrNull == null)
              const _ErrorCard(message: 'Unable to load inventory lots.')
            else if (pendingLots.isEmpty)
              const _EmptyCard(
                icon: Icons.check_circle_outline,
                title: 'No pending putaway',
                subtitle: 'All currently received lots have been processed.',
              )
            else
              ...pendingLots.map(
                (lot) => _InventoryLotCard(
                  lot: lot,
                  materials: materialItems,
                  canPutaway: permissions.canAssignPutaway,
                  locations: storageLocations,
                  actor: actor,
                ),
              ),

            const SizedBox(height: 24),

            const _SectionHeading(
              title: 'Available inventory',
              subtitle: 'QC-cleared material already assigned to storage',
            ),
            const SizedBox(height: 12),

            if (availableLots.isEmpty)
              const _EmptyCard(
                icon: Icons.inventory_outlined,
                title: 'No available inventory',
                subtitle: 'Completed putaway lots will appear here.',
              )
            else
              ...availableLots.map(
                (lot) => _InventoryLotCard(
                  lot: lot,
                  materials: materialItems,
                  canPutaway: false,
                  locations: const [],
                  actor: actor,
                ),
              ),

            const SizedBox(height: 24),

            const _SectionHeading(
              title: 'Quarantine isolation',
              subtitle: 'Materials held for quality or packing abnormalities',
            ),
            const SizedBox(height: 12),

            if (facilityQuarantine.isEmpty)
              const _EmptyCard(
                icon: Icons.verified_outlined,
                title: 'No quarantine records',
                subtitle: 'There are no active records to display.',
              )
            else
              ...facilityQuarantine.map(
                (record) => _QuarantineCard(
                  record: record,
                  materials: materialItems,
                ),
              ),

            const SizedBox(height: 24),

            const _SectionHeading(
              title: 'Recent stock movements',
              subtitle: 'Recorded warehouse inventory transactions',
            ),
            const SizedBox(height: 12),

            if (facilityMovements.isEmpty)
              const _EmptyCard(
                icon: Icons.history,
                title: 'No stock movements yet',
                subtitle: 'Receiving and putaway transactions will appear here.',
              )
            else
              ...facilityMovements.take(10).map(
                (movement) => _MovementCard(
                  movement: movement,
                  materials: materialItems,
                ),
              ),

            const SizedBox(height: 24),
            const Center(
              child: Text(
                'MATERIALIQ • Warehouse Operations',
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 11,
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(UserProfile actor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF14243A),
            Color(0xFF233D5C),
          ],
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.navyPrimary.withValues(alpha: 0.14),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(11),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.12),
                  ),
                ),
                child: const Icon(
                  Icons.warehouse_outlined,
                  color: Colors.white,
                  size: 21,
                ),
              ),
              const SizedBox(width: 11),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'MATERIALIQ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'WAREHOUSE OPERATIONS',
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.emerald.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.emerald.withValues(alpha: 0.35),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.circle,
                      color: Color(0xFF34D399),
                      size: 7,
                    ),
                    SizedBox(width: 6),
                    Text(
                      'ACTIVE',
                      style: TextStyle(
                        color: Color(0xFF6EE7B7),
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.7,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'FACILITY',
            style: TextStyle(
              color: Colors.white60,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            actor.facilityName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 21,
              height: 1.2,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.09),
              ),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.white.withValues(alpha: 0.13),
                  child: const Icon(
                    Icons.person_outline,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        actor.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        actor.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      'EMPLOYEE ID',
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 8,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.6,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      actor.employeeCode,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InventoryLotCard extends StatelessWidget {
  const _InventoryLotCard({
    required this.lot,
    required this.materials,
    required this.canPutaway,
    required this.locations,
    required this.actor,
  });

  final InventoryLot lot;
  final List<MaterialItem> materials;
  final bool canPutaway;
  final List<WarehouseLocation> locations;
  final UserProfile actor;

  String get materialName {
    for (final material in materials) {
      if (material.id == lot.materialId) {
        return '${material.materialCode} • ${material.name}';
      }
    }
    return lot.materialId;
  }

  @override
  Widget build(BuildContext context) {
    final pending = lot.status == InventoryLotStatus.pendingPutaway;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderSubtle),
        boxShadow: [
          BoxShadow(
            color: AppColors.navyPrimary.withValues(alpha: 0.035),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 3,
              color: pending ? AppColors.amber : AppColors.emerald,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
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
                            const Text(
                              'SHIPMENT REFERENCE',
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1,
                                color: AppColors.textMuted,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              lot.shipmentRef,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.2,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      _StatusPill(
                        label: pending ? 'Pending putaway' : 'Available',
                        color: pending ? AppColors.amber : AppColors.emerald,
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceBackground,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'MATERIAL',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.9,
                            color: AppColors.textMuted,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          materialName,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 9),
                  Row(
                    children: [
                      Expanded(
                        child: _InfoLine(
                          icon: Icons.inventory_2_outlined,
                          text: 'Quantity: ${lot.quantity} ${lot.unit}',
                        ),
                      ),
                    ],
                  ),
                  _InfoLine(
                    icon: Icons.location_on_outlined,
                    text: 'Location: ${lot.locationCode}',
                  ),
                  _InfoLine(
                    icon: Icons.schedule_rounded,
                    text: 'Updated: ${DateFormat('dd MMM yyyy, hh:mm a').format(lot.updatedAt)}',
                  ),
                  if (lot.discrepancyNote != null &&
                      lot.discrepancyNote!.trim().isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(11),
                      decoration: BoxDecoration(
                        color: AppColors.amber.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(9),
                        border: Border.all(
                          color: AppColors.amber.withValues(alpha: 0.22),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.warning_amber_rounded,
                            color: AppColors.amberText,
                            size: 17,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Note: ${lot.discrepancyNote}',
                              style: const TextStyle(
                                color: AppColors.amberText,
                                fontSize: 11,
                                height: 1.4,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  if (pending && canPutaway) ...[
                    const SizedBox(height: 15),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: locations.isEmpty
                            ? null
                            : () => _showPutawayDialog(
                                  context,
                                  lot,
                                  actor,
                                  locations,
                                ),
                        icon: const Icon(Icons.move_down_rounded, size: 18),
                        label: const Text('Assign storage location'),
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(46),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9),
                          ),
                        ),
                      ),
                    ),
                    if (locations.isEmpty)
                      const Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Text(
                          'No active storage locations are available for this facility.',
                          style: TextStyle(
                            color: AppColors.crimson,
                            fontSize: 11,
                          ),
                        ),
                      ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showPutawayDialog(
    BuildContext context,
    InventoryLot lot,
    UserProfile actor,
    List<WarehouseLocation> locations,
  ) async {
    String? selectedLocationId = locations.first.id;
    bool submitting = false;
    String? errorMessage;

    final noteController = TextEditingController();

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Assign putaway location'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Shipment: ${lot.shipmentRef}',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 6),
                    Text('Quantity: ${lot.quantity} ${lot.unit}'),
                    const SizedBox(height: 18),
                    const Text(
                      'Destination storage bin',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      initialValue: selectedLocationId,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                      ),
                      items: locations.map((location) {
                        return DropdownMenuItem<String>(
                          value: location.id,
                          child: Text(location.code),
                        );
                      }).toList(),
                      onChanged: submitting
                          ? null
                          : (value) {
                              setDialogState(() {
                                selectedLocationId = value;
                              });
                            },
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Operator note (optional)',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: noteController,
                      enabled: !submitting,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        hintText: 'Enter putaway remarks',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    if (errorMessage != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        errorMessage!,
                        style: const TextStyle(
                          color: AppColors.crimson,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: submitting
                      ? null
                      : () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: submitting || selectedLocationId == null
                      ? null
                      : () async {
                          setDialogState(() {
                            submitting = true;
                            errorMessage = null;
                          });

                          try {
                            await ProviderScope.containerOf(context)
                                .read(warehouseRepositoryProvider)
                                .assignWarehousePutaway(
                                  actor: actor,
                                  eventId: IdGenerator.newEventId(),
                                  lotId: lot.id,
                                  targetLocationId: selectedLocationId!,
                                  operatorNote: noteController.text.trim(),
                                );

                            if (dialogContext.mounted) {
                              Navigator.pop(dialogContext);
                            }

                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Putaway assigned successfully.',
                                  ),
                                  backgroundColor: AppColors.emerald,
                                ),
                              );
                            }
                          } catch (error) {
                            setDialogState(() {
                              submitting = false;
                              errorMessage = error.toString();
                            });
                          }
                        },
                  child: submitting
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Confirm putaway'),
                ),
              ],
            );
          },
        );
      },
    );

    noteController.dispose();
  }
}

class _QuarantineCard extends StatelessWidget {
  const _QuarantineCard({
    required this.record,
    required this.materials,
  });

  final QuarantineRecord record;
  final List<MaterialItem> materials;

  @override
  Widget build(BuildContext context) {
    String materialName = record.materialId;

    for (final material in materials) {
      if (material.id == record.materialId) {
        materialName = '${material.materialCode} • ${material.name}';
        break;
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.crimsonBorder),
        boxShadow: [
          BoxShadow(
            color: AppColors.crimson.withValues(alpha: 0.035),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 3,
            decoration: const BoxDecoration(
              color: AppColors.crimson,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(14),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: AppColors.crimsonBg,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.gpp_bad_outlined,
                        color: AppColors.crimson,
                        size: 21,
                      ),
                    ),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'QUARANTINE HOLD',
                            style: TextStyle(
                              color: AppColors.crimson,
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.9,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            record.shipmentRef,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _StatusPill(
                      label: record.dispositionStatus,
                      color: AppColors.crimson,
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceBackground,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    materialName,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 7),
                _InfoLine(
                  icon: Icons.inventory_outlined,
                  text: '${record.quantity} ${record.unit}',
                ),
                _InfoLine(
                  icon: Icons.location_on_outlined,
                  text: 'Zone: ${record.quarantineZoneCode}',
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(
                    color: AppColors.crimsonBg,
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(
                      color: AppColors.crimsonBorder,
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.warning_amber_rounded,
                        size: 17,
                        color: AppColors.crimson,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          record.reason,
                          style: const TextStyle(
                            color: AppColors.crimsonText,
                            fontSize: 11,
                            height: 1.4,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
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
class _MovementCard extends StatelessWidget {
  const _MovementCard({
    required this.movement,
    required this.materials,
  });

  final StockMovement movement;
  final List<MaterialItem> materials;

  @override
  Widget build(BuildContext context) {
    String materialName = movement.materialId;

    for (final material in materials) {
      if (material.id == movement.materialId) {
        materialName = '${material.materialCode} • ${material.name}';
        break;
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: AppColors.borderSubtle),
        boxShadow: [
          BoxShadow(
            color: AppColors.navyPrimary.withValues(alpha: 0.025),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.infoBg,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: const Icon(
                  Icons.swap_horiz_rounded,
                  color: AppColors.infoBlue,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  movement.movementType.name
                      .replaceAllMapped(
                        RegExp(r'([a-z])([A-Z])'),
                        (match) => '${match[1]} ${match[2]}',
                      )
                      .toUpperCase(),
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.45,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: AppColors.infoBg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${movement.quantityDelta} ${movement.unit}',
                  style: const TextStyle(
                    color: AppColors.infoText,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            materialName,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 13),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 11,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: AppColors.surfaceBackground,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'FROM',
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.7,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        movement.fromLocationCode,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Icon(
                    Icons.arrow_forward_rounded,
                    size: 17,
                    color: AppColors.infoBlue,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'TO',
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.7,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        movement.toLocationCode,
                        textAlign: TextAlign.end,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 11),
          Row(
            children: [
              const Icon(
                Icons.schedule_rounded,
                size: 14,
                color: AppColors.textMuted,
              ),
              const SizedBox(width: 6),
              Text(
                DateFormat('dd MMM yyyy, hh:mm a')
                    .format(movement.occurredAt),
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (MediaQuery.sizeOf(context).width - 42) / 2,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cardSurface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.borderSubtle),
          boxShadow: [
            BoxShadow(
              color: AppColors.navyPrimary.withValues(alpha: 0.035),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(icon, color: color, size: 21),
                ),
                const Spacer(),
                Icon(
                  Icons.arrow_outward_rounded,
                  size: 15,
                  color: AppColors.textMuted.withValues(alpha: 0.65),
                ),
              ],
            ),
            const SizedBox(height: 17),
            Text(
              value,
              style: const TextStyle(
                fontSize: 28,
                height: 1.1,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.7,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.title,
    required this.subtitle,
    this.trailing,
  });

  final String title;
  final String subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 4,
                    height: 19,
                    decoration: BoxDecoration(
                      color: AppColors.accentBlue,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        height: 1.2,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.25,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.only(left: 13),
                child: Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11,
                    height: 1.4,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: 10),
          trailing!,
        ],
      ],
    );
  }
}
class _InfoLine extends StatelessWidget {
  const _InfoLine({
    required this.icon,
    required this.text,
  });

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 25,
            height: 25,
            decoration: BoxDecoration(
              color: AppColors.accentBlue.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(7),
            ),
            child: Icon(
              icon,
              size: 14,
              color: AppColors.accentBlue,
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 11,
                  height: 1.4,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class _StatusPill extends StatelessWidget {
  const _StatusPill({
    required this.label,
    required this.color,
  });

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: color.withValues(alpha: 0.18),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 7),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.35,
            ),
          ),
        ],
      ),
    );
  }
}
class _EmptyCard extends StatelessWidget {
  const _EmptyCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        children: [
          Icon(icon, size: 30, color: AppColors.textMuted),
          const SizedBox(height: 9),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadingCard extends StatelessWidget {
  const _LoadingCard();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(24),
      child: Center(child: CircularProgressIndicator()),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.crimsonBg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        message,
        style: const TextStyle(color: AppColors.crimsonText),
      ),
    );
  }
}
