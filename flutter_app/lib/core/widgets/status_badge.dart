import 'package:material_ui/material_ui.dart';

import '../../domain/models/domain_models.dart';
import '../config/app_theme.dart';

enum StatusTone { success, warning, danger, info, neutral }

class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    required this.tone,
    this.compact = false,
  });

  final String label;
  final StatusTone tone;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final (bg, fg, border) = switch (tone) {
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
          AppColors.borderStrong,
        ),
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: border),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: fg,
          fontSize: compact ? 11 : 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

class ShipmentStageBadge extends StatelessWidget {
  const ShipmentStageBadge({
    super.key,
    required this.stage,
    this.isDelayed = false,
  });

  final ShipmentStage stage;
  final bool isDelayed;

  @override
  Widget build(BuildContext context) {
    if (isDelayed &&
        stage != ShipmentStage.accepted &&
        stage != ShipmentStage.closed &&
        stage != ShipmentStage.rejected) {
      return StatusBadge(
        label: '${stage.label} · Delayed',
        tone: StatusTone.danger,
      );
    }

    final tone = switch (stage) {
      ShipmentStage.accepted || ShipmentStage.closed => StatusTone.success,
      ShipmentStage.rejected => StatusTone.danger,
      ShipmentStage.partiallyAccepted ||
      ShipmentStage.inspectionPending ||
      ShipmentStage.packing =>
        StatusTone.warning,
      ShipmentStage.dispatched ||
      ShipmentStage.inTransit ||
      ShipmentStage.arrived ||
      ShipmentStage.readyForDispatch =>
        StatusTone.info,
      ShipmentStage.draft => StatusTone.neutral,
    };

    return StatusBadge(label: stage.label, tone: tone);
  }
}

class InspectionDecisionBadge extends StatelessWidget {
  const InspectionDecisionBadge({super.key, required this.decision});

  final InspectionDecision decision;

  @override
  Widget build(BuildContext context) {
    final tone = switch (decision) {
      InspectionDecision.accepted => StatusTone.success,
      InspectionDecision.partiallyAccepted ||
      InspectionDecision.pending =>
        StatusTone.warning,
      InspectionDecision.rejected => StatusTone.danger,
    };

    return StatusBadge(label: decision.label, tone: tone);
  }
}

class InventoryLotStatusBadge extends StatelessWidget {
  const InventoryLotStatusBadge({super.key, required this.status});

  final InventoryLotStatus status;

  @override
  Widget build(BuildContext context) {
    return switch (status) {
      InventoryLotStatus.available => const StatusBadge(
          label: 'Available',
          tone: StatusTone.success,
        ),
      InventoryLotStatus.pendingPutaway => const StatusBadge(
          label: 'Pending Putaway',
          tone: StatusTone.warning,
        ),
    };
  }
}

class PoStatusBadge extends StatelessWidget {
  const PoStatusBadge({super.key, required this.status});

  final PurchaseOrderStatus status;

  @override
  Widget build(BuildContext context) {
    final tone = switch (status) {
      PurchaseOrderStatus.fulfilled => StatusTone.success,
      PurchaseOrderStatus.dispatched => StatusTone.info,
      PurchaseOrderStatus.packingAcknowledged => StatusTone.warning,
      PurchaseOrderStatus.open => StatusTone.neutral,
    };

    return StatusBadge(label: status.label, tone: tone);
  }
}
