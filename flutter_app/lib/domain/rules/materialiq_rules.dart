import '../../core/constants/app_roles.dart';
import '../../core/errors/app_exception.dart';
import '../models/domain_models.dart';

class ValidationResult {
  const ValidationResult({required this.valid, this.errors = const []});
  final bool valid;
  final List<String> errors;
}

const Map<ShipmentStage, List<ShipmentStage>> _validStageTransitions = {
  ShipmentStage.draft: [
    ShipmentStage.packing,
    ShipmentStage.readyForDispatch,
  ],
  ShipmentStage.packing: [
    ShipmentStage.readyForDispatch,
    ShipmentStage.dispatched,
  ],
  ShipmentStage.readyForDispatch: [ShipmentStage.dispatched],
  ShipmentStage.dispatched: [ShipmentStage.inTransit, ShipmentStage.arrived],
  ShipmentStage.inTransit: [ShipmentStage.arrived],
  ShipmentStage.arrived: [ShipmentStage.inspectionPending],
  ShipmentStage.inspectionPending: [
    ShipmentStage.accepted,
    ShipmentStage.partiallyAccepted,
    ShipmentStage.rejected,
  ],
  ShipmentStage.partiallyAccepted: [ShipmentStage.closed],
  ShipmentStage.accepted: [ShipmentStage.closed],
  ShipmentStage.rejected: [ShipmentStage.closed],
  ShipmentStage.closed: [],
};

bool canTransitionShipmentStage(ShipmentStage from, ShipmentStage to) {
  return _validStageTransitions[from]?.contains(to) ?? false;
}

void assertValidStageTransition(ShipmentStage from, ShipmentStage to) {
  if (!canTransitionShipmentStage(from, to)) {
    throw InvalidStateTransitionException(
      'Invalid shipment transition from ${from.label} to ${to.label}.',
    );
  }
}

const Map<PurchaseOrderStatus, List<PurchaseOrderStatus>>
    _validPoStatusTransitions = {
  PurchaseOrderStatus.open: [PurchaseOrderStatus.packingAcknowledged],
  PurchaseOrderStatus.packingAcknowledged: [PurchaseOrderStatus.dispatched],
  PurchaseOrderStatus.dispatched: [PurchaseOrderStatus.fulfilled],
  PurchaseOrderStatus.fulfilled: [],
};

bool canTransitionPurchaseOrderStatus(
  PurchaseOrderStatus from,
  PurchaseOrderStatus to,
) {
  return _validPoStatusTransitions[from]?.contains(to) ?? false;
}

void assertValidPoStatusTransition(
  PurchaseOrderStatus from,
  PurchaseOrderStatus to,
) {
  if (!canTransitionPurchaseOrderStatus(from, to)) {
    throw InvalidStateTransitionException(
      'Invalid purchase order transition from ${from.label} to ${to.label}.',
    );
  }
}

ValidationResult validatePurchaseOrderInput({
  required String poNumber,
  required String supplierId,
  required String facilityId,
  required String materialId,
  required int orderedQuantity,
  required String unit,
  required DateTime issuedDate,
  required DateTime requiredByDate,
  required String packingInstructionId,
}) {
  final errors = <String>[];

  if (poNumber.trim().isEmpty) {
    errors.add('Purchase order number is required.');
  }
  if (supplierId.trim().isEmpty) {
    errors.add('Supplier ID is required.');
  }
  if (facilityId.trim().isEmpty) {
    errors.add('Facility ID is required.');
  }
  if (materialId.trim().isEmpty) {
    errors.add('Material ID is required.');
  }
  if (orderedQuantity <= 0) {
    errors.add('Ordered quantity must be greater than 0.');
  }
  if (unit.trim().isEmpty) {
    errors.add('Unit of measurement is required.');
  }
  if (requiredByDate.isBefore(issuedDate)) {
    errors.add('Required-by date cannot be earlier than PO issued date.');
  }
  if (packingInstructionId.trim().isEmpty) {
    errors.add('Packing instruction reference is required.');
  }

  return ValidationResult(valid: errors.isEmpty, errors: errors);
}

ValidationResult validatePackingInstructionInput({
  required String code,
  required String materialId,
  required String title,
  required String revision,
  required List<String> steps,
  required List<String> requiredMaterials,
  required String stackingRestrictions,
  required String transportRequirements,
}) {
  final errors = <String>[];

  if (code.trim().isEmpty) {
    errors.add('Packing instruction code is required.');
  }
  if (materialId.trim().isEmpty) {
    errors.add('Material ID is required.');
  }
  if (title.trim().isEmpty) {
    errors.add('Packing instruction title is required.');
  }
  if (revision.trim().isEmpty) {
    errors.add('Packing instruction revision is required.');
  }
  if (steps.isEmpty || steps.any((s) => s.trim().isEmpty)) {
    errors.add('At least one non-empty packing step is required.');
  }
  if (requiredMaterials.isEmpty ||
      requiredMaterials.any((m) => m.trim().isEmpty)) {
    errors.add('At least one required packing material must be specified.');
  }
  if (stackingRestrictions.trim().isEmpty) {
    errors.add('Stacking restrictions are required.');
  }
  if (transportRequirements.trim().isEmpty) {
    errors.add('Transport requirements are required.');
  }

  return ValidationResult(valid: errors.isEmpty, errors: errors);
}

ValidationResult validatePackingAcknowledgement({
  required PurchaseOrder purchaseOrder,
  required PackingInstruction instruction,
  required String acknowledgedBy,
}) {
  final errors = <String>[];

  if (!instruction.isActive) {
    errors.add(
      'Packing instruction ${instruction.code} is inactive and cannot be acknowledged.',
    );
  }
  if (purchaseOrder.packingInstructionId != instruction.id) {
    errors.add(
      'Packing instruction ${instruction.code} does not match PO ${purchaseOrder.poNumber}.',
    );
  }
  if (purchaseOrder.status != PurchaseOrderStatus.open &&
      purchaseOrder.status != PurchaseOrderStatus.packingAcknowledged) {
    errors.add(
      'PO ${purchaseOrder.poNumber} is already ${purchaseOrder.status.label} and cannot accept packing acknowledgement.',
    );
  }
  if (acknowledgedBy.trim().isEmpty) {
    errors.add('Acknowledging operator name is required.');
  }

  return ValidationResult(valid: errors.isEmpty, errors: errors);
}

/// Domain & repository-layer RBAC and supplier-isolation guards.
class RoleSecurityGuard {
  const RoleSecurityGuard._();

  static void assertEmployee(UserProfile user, String operation) {
    if (user.role == UserRole.supplier) {
      throw UnauthorizedRoleException(
        'Suppliers cannot access internal operation: $operation.',
      );
    }
  }

  static void assertPermission(
    UserProfile user,
    bool Function(RolePermissions perms) predicate,
    String operation,
  ) {
    final perms = getRolePermissions(user.role);
    if (!predicate(perms)) {
      throw UnauthorizedRoleException(
        'Role "${perms.label}" is not permitted to perform: $operation.',
      );
    }
  }

  static void assertSupplierOwnership(
    UserProfile user,
    String recordSupplierId,
  ) {
    if (user.role != UserRole.supplier) return;
    if (user.supplierId == null || user.supplierId != recordSupplierId) {
      throw const SupplierScopeViolationException(
        'Supplier session cannot access records belonging to another supplier.',
      );
    }
  }

  static List<T> scopeBySupplier<T>(
    UserProfile user,
    List<T> records,
    String Function(T item) getSupplierId,
  ) {
    if (user.role != UserRole.supplier) {
      return records;
    }
    final mySupplierId = user.supplierId;
    if (mySupplierId == null || mySupplierId.isEmpty) {
      return const [];
    }
    return records.where((r) => getSupplierId(r) == mySupplierId).toList();
  }
}

ValidationResult validateSupplierDispatchForm({
  required bool isPackingAcknowledged,
  required int dispatchedQuantity,
  required int orderedQuantity,
  required int packageCount,
  required String carrierName,
  required String vehicleNumber,
  required String driverName,
  required String driverPhone,
  required String expectedDeliveryDate,
}) {
  final errors = <String>[];

  if (!isPackingAcknowledged) {
    errors.add(
      'Acknowledge the active packing instructions before submitting dispatch.',
    );
  }
  if (dispatchedQuantity <= 0) {
    errors.add('Dispatched quantity must be greater than 0.');
  }
  if (dispatchedQuantity > orderedQuantity * 1.1) {
    errors.add(
      'Dispatched quantity cannot exceed ordered quantity by more than 10%.',
    );
  }
  if (packageCount <= 0) {
    errors.add('Package or pallet count must be at least 1.');
  }
  if (carrierName.trim().isEmpty) {
    errors.add('Transporter / carrier name is required.');
  }
  if (vehicleNumber.trim().length < 5) {
    errors.add('Valid vehicle registration number is required.');
  }
  if (driverName.trim().isEmpty) {
    errors.add('Driver full name is required.');
  }
  if (driverPhone.trim().length < 8) {
    errors.add('Valid driver contact number is required.');
  }
  if (expectedDeliveryDate.trim().isEmpty) {
    errors.add('Expected delivery date is required.');
  }

  return ValidationResult(valid: errors.isEmpty, errors: errors);
}

ValidationResult validateInspectionSubmission({
  bool physicalDamageObserved = false,
String physicalDamageReason = '',
  required List<InspectionChecklistItem> checklist,
  required PackagingCondition packagingCondition,
  required InspectionDecision decision,
  required int expectedQuantity,
  int? dispatchedQuantity,
  required int receivedQuantity,
  required int acceptedQuantity,
  required int rejectedQuantity,
  required String rejectionReason,
  required bool specificationCompliant,
  bool packingStandardCompliant = true,
  String packingAbnormalities = '',
}) {
  final errors = <String>[];

  if (decision == InspectionDecision.pending) {
    errors.add(
      'Select an inspection decision (Accepted, Partially Accepted, or Rejected).',
    );
  }

  if (packagingCondition == PackagingCondition.unchecked) {
    errors.add('Record packaging condition before submitting inspection.');
  }

  if ((packagingCondition == PackagingCondition.damaged ||
          !packingStandardCompliant) &&
      packingAbnormalities.trim().isEmpty) {
    errors.add(
      'Provide packing abnormality remarks when packaging is damaged or deviates from approved packing standards.',
    );
  }
if (physicalDamageObserved && physicalDamageReason.trim().isEmpty) {
  errors.add(
    'Provide a physical damage explanation before submitting the inspection.',
  );
}
  final incompleteMandatory = checklist
      .where((item) => item.mandatory && item.status == ChecklistStatus.unchecked)
      .length;
  if (incompleteMandatory > 0) {
    errors.add(
      'Complete all mandatory checklist checks ($incompleteMandatory remaining).',
    );
  }

  if (receivedQuantity < 0 || acceptedQuantity < 0 || rejectedQuantity < 0) {
    errors.add('Quantities cannot be negative.');
  }

  if (acceptedQuantity + rejectedQuantity != receivedQuantity) {
    errors.add(
      'Accepted ($acceptedQuantity) + Rejected ($rejectedQuantity) must equal Received Quantity ($receivedQuantity).',
    );
  }

  if (receivedQuantity > expectedQuantity) {
    errors.add(
      'Received quantity ($receivedQuantity) cannot exceed expected quantity ($expectedQuantity).',
    );
  }

  if (dispatchedQuantity != null && receivedQuantity > dispatchedQuantity) {
    errors.add(
      'Received quantity ($receivedQuantity) cannot exceed dispatched quantity ($dispatchedQuantity).',
    );
  }

  if (decision == InspectionDecision.accepted) {
    final failedMandatory = checklist.any(
      (item) => item.mandatory && item.status == ChecklistStatus.fail,
    );
    if (failedMandatory) {
      errors.add(
        'Cannot mark full Acceptance while a mandatory check is set to Fail.',
      );
    }
    if (rejectedQuantity > 0) {
      errors.add('Full Acceptance requires rejected quantity to be 0.');
    }
    if (acceptedQuantity <= 0) {
      errors.add('Accepted quantity must be greater than 0.');
    }
    if (!specificationCompliant) {
      errors.add(
        'Cannot mark full Acceptance when material specifications are not compliant.',
      );
    }
  }

  if (decision == InspectionDecision.partiallyAccepted) {
    if (acceptedQuantity <= 0 || rejectedQuantity <= 0) {
      errors.add(
        'Partial Acceptance requires both accepted and rejected quantities > 0.',
      );
    }
    if (rejectionReason.trim().isEmpty) {
      errors.add(
        'Provide a discrepancy or rejection reason for Partial Acceptance.',
      );
    }
  }

  if (decision == InspectionDecision.rejected) {
    if (acceptedQuantity != 0) {
      errors.add('Rejected shipments must have 0 accepted quantity.');
    }
    if (rejectedQuantity <= 0) {
      errors.add('Rejected quantity must be greater than 0.');
    }
    if (rejectionReason.trim().isEmpty) {
      errors.add(
        'Rejection reason is mandatory when rejecting a shipment.',
      );
    }
  }

  return ValidationResult(valid: errors.isEmpty, errors: errors);
}

sealed class InventoryAllocationPlan {
  const InventoryAllocationPlan({
    required this.quantity,
    required this.isAvailableStock,
  });

  final int quantity;
  final bool isAvailableStock;
}

class PendingPutawayAllocation extends InventoryAllocationPlan {
  const PendingPutawayAllocation({required super.quantity})
      : super(isAvailableStock: false);
}

class QuarantineAllocation extends InventoryAllocationPlan {
  const QuarantineAllocation({required super.quantity})
      : super(isAvailableStock: false);
}

/// Preserves strict inventory integrity:
/// - Accepted quantities enter Pending Putaway (NOT available stock).
/// - Rejected quantities enter Quarantine (NEVER available stock).
List<InventoryAllocationPlan> computeInventoryAllocations({
  required InspectionDecision decision,
  required int acceptedQuantity,
  required int rejectedQuantity,
}) {
  final allocations = <InventoryAllocationPlan>[];

  if ((decision == InspectionDecision.accepted ||
          decision == InspectionDecision.partiallyAccepted) &&
      acceptedQuantity > 0) {
    allocations.add(PendingPutawayAllocation(quantity: acceptedQuantity));
  }

  if ((decision == InspectionDecision.rejected ||
          decision == InspectionDecision.partiallyAccepted) &&
      rejectedQuantity > 0) {
    allocations.add(QuarantineAllocation(quantity: rejectedQuantity));
  }

  return allocations;
}

ValidationResult validateWarehousePutaway({
  required InventoryLot lot,
  required WarehouseLocation targetLocation,
  required String facilityId,
}) {
  final errors = <String>[];

  if (lot.status != InventoryLotStatus.pendingPutaway) {
    errors.add(
      'Only QC-cleared lots in Pending Putaway status can be slotted into a bin.',
    );
  }
  if (lot.quantity <= 0) {
    errors.add('Putaway quantity must be greater than 0.');
  }
  if (!targetLocation.isActive) {
    errors.add('Target warehouse bin ${targetLocation.code} is inactive.');
  }
  if (targetLocation.facilityId != facilityId) {
    errors.add('Target warehouse bin belongs to a different facility.');
  }
  if (targetLocation.zoneType != WarehouseZoneType.storage) {
    errors.add(
      'Accepted stock can only be placed into an active storage zone bin, not ${targetLocation.zoneType.name}.',
    );
  }

  return ValidationResult(valid: errors.isEmpty, errors: errors);
}

/// Prevents duplicate append-only stock movement ledger events using unique eventId.
class StockMovementLedgerGuard {
  final Set<String> _appliedEventIds = <String>{};

  bool hasEvent(String eventId) => _appliedEventIds.contains(eventId);

  void recordOrThrow(StockMovement movement) {
    if (movement.eventId.trim().isEmpty) {
      throw const DomainValidationException([
        'Stock movement requires a non-empty unique eventId.',
      ]);
    }
    if (movement.quantityDelta <= 0) {
      throw const DomainValidationException([
        'Stock movement quantityDelta must be positive.',
      ]);
    }
    if (_appliedEventIds.contains(movement.eventId)) {
      throw DuplicateEventException(
        'Duplicate stock movement blocked for eventId ${movement.eventId}.',
      );
    }
    _appliedEventIds.add(movement.eventId);
  }
}

ValidationResult validateCreateShipmentForPo({
  required PurchaseOrder purchaseOrder,
  required int dispatchedQuantity,
  required int alreadyDispatchedForPo,
  required int packageCount,
  required String carrierName,
  required String vehicleNumber,
  required String driverName,
  required String driverPhone,
  required DateTime dispatchDate,
  required DateTime expectedDeliveryDate,
  required String qrIdentifier,
}) {
  final errors = <String>[];

  if (purchaseOrder.status == PurchaseOrderStatus.open) {
    errors.add(
      'PO ${purchaseOrder.poNumber} requires packing instruction acknowledgement before shipment creation.',
    );
  }
  if (purchaseOrder.status == PurchaseOrderStatus.fulfilled) {
    errors.add('PO ${purchaseOrder.poNumber} is already fulfilled.');
  }
  if (dispatchedQuantity <= 0) {
    errors.add('Dispatched quantity must be greater than 0.');
  }
  if (alreadyDispatchedForPo + dispatchedQuantity >
      purchaseOrder.orderedQuantity * 1.1) {
    errors.add(
      'Cumulative dispatched quantity (${alreadyDispatchedForPo + dispatchedQuantity}) exceeds PO ordered quantity (${purchaseOrder.orderedQuantity}) + 10% tolerance.',
    );
  }
  if (packageCount <= 0) {
    errors.add('Package count must be at least 1.');
  }
  if (carrierName.trim().isEmpty) {
    errors.add('Carrier name is required.');
  }
  if (vehicleNumber.trim().length < 5) {
    errors.add('Valid vehicle registration number is required.');
  }
  if (driverName.trim().isEmpty) {
    errors.add('Driver name is required.');
  }
  if (driverPhone.trim().length < 8) {
    errors.add('Valid driver phone is required.');
  }
  if (expectedDeliveryDate.isBefore(dispatchDate)) {
    errors.add('Expected delivery date cannot be earlier than dispatch date.');
  }
  if (qrIdentifier.trim().isEmpty) {
    errors.add('Shipment QR identifier is required.');
  }

  return ValidationResult(valid: errors.isEmpty, errors: errors);
}

ValidationResult validateDockArrivalInput({
  required String dockBay,
  required ShipmentStage currentStage,
  required DateTime dispatchDate,
  required DateTime arrivalTime,
}) {
  final errors = <String>[];

  if (dockBay.trim().isEmpty) {
    errors.add('Dock bay assignment is required.');
  }
  if (currentStage != ShipmentStage.dispatched &&
      currentStage != ShipmentStage.inTransit) {
    errors.add(
      'Dock arrival can only be logged for Dispatched or In Transit shipments (current: ${currentStage.label}).',
    );
  }
  if (arrivalTime.isBefore(dispatchDate)) {
    errors.add('Arrival timestamp cannot be earlier than dispatch timestamp.');
  }

  return ValidationResult(valid: errors.isEmpty, errors: errors);
}

ValidationResult validateVehicleArrivalTimestamps({
  required DateTime gateInAt,
  DateTime? verificationStartedAt,
  DateTime? verificationCompletedAt,
  DateTime? gateExitAt,
}) {
  final errors = <String>[];

  if (verificationStartedAt != null &&
      verificationStartedAt.isBefore(gateInAt)) {
    errors.add(
      'Verification start timestamp cannot be earlier than gate-in arrival.',
    );
  }
  if (verificationCompletedAt != null) {
    if (verificationStartedAt == null) {
      errors.add(
        'Verification completion requires verification start timestamp.',
      );
    } else if (verificationCompletedAt.isBefore(verificationStartedAt)) {
      errors.add(
        'Verification completion timestamp cannot be earlier than verification start.',
      );
    }
  }
  if (gateExitAt != null) {
    if (verificationCompletedAt == null) {
      errors.add(
        'Gate exit timestamp requires verification completion timestamp.',
      );
    } else if (gateExitAt.isBefore(verificationCompletedAt)) {
      errors.add(
        'Gate exit timestamp cannot be earlier than verification completion.',
      );
    }
    if (gateExitAt.isBefore(gateInAt)) {
      errors.add('Gate exit timestamp cannot be earlier than gate-in arrival.');
    }
  }

  return ValidationResult(valid: errors.isEmpty, errors: errors);
}

int calculateVehicleTatMinutes({
  required DateTime gateInAt,
  required DateTime gateExitAt,
}) {
  if (gateExitAt.isBefore(gateInAt)) {
    throw const DomainValidationException([
      'Cannot calculate vehicle TAT: gate exit is earlier than gate-in arrival.',
    ]);
  }
  return gateExitAt.difference(gateInAt).inMinutes;
}

int calculateVerificationDurationMinutes({
  required DateTime verificationStartedAt,
  required DateTime verificationCompletedAt,
}) {
  if (verificationCompletedAt.isBefore(verificationStartedAt)) {
    throw const DomainValidationException([
      'Cannot calculate verification duration: completion is earlier than start.',
    ]);
  }
  return verificationCompletedAt.difference(verificationStartedAt).inMinutes;
}

String normalizeBarcodeInput(String raw) {
  return raw.replaceAll(RegExp(r'[\x00-\x1F\x7F]'), '').trim();
}

ValidationResult validateBarcodeFormat({
  required String rawValue,
  required BarcodeFormatType format,
}) {
  final normalized = normalizeBarcodeInput(rawValue);
  final errors = <String>[];

  if (normalized.isEmpty) {
    errors.add('Barcode input cannot be empty.');
    return ValidationResult(valid: false, errors: errors);
  }
  if (normalized.length < 3) {
    errors.add('Barcode identifier must be at least 3 characters.');
  }
  if (normalized.length > 128) {
    errors.add('Barcode identifier cannot exceed 128 characters.');
  }

  switch (format) {
    case BarcodeFormatType.ean13:
      if (!RegExp(r'^\d{13}$').hasMatch(normalized)) {
        errors.add('EAN-13 barcode must contain exactly 13 digits.');
      }
    case BarcodeFormatType.upcA:
      if (!RegExp(r'^\d{12}$').hasMatch(normalized)) {
        errors.add('UPC-A barcode must contain exactly 12 digits.');
      }
    case BarcodeFormatType.code39:
      if (!RegExp(r'^[A-Z0-9\-\.\ \$\/\+\%]+$').hasMatch(normalized.toUpperCase())) {
        errors.add('Code 39 barcode contains unsupported characters.');
      }
    case BarcodeFormatType.code128:
    case BarcodeFormatType.qr:
    case BarcodeFormatType.manual:
      break;
  }

  return ValidationResult(valid: errors.isEmpty, errors: errors);
}

class ScanDeduplicator {
  ScanDeduplicator({this.cooldown = const Duration(seconds: 3)});

  final Duration cooldown;
  String? _lastKey;
  DateTime? _lastTimestamp;

  bool isDuplicate(String normalizedValue, BarcodeFormatType format, DateTime now) {
    final key = '${format.name}:${normalizedValue.toUpperCase()}';
    if (_lastKey == key && _lastTimestamp != null) {
      if (now.difference(_lastTimestamp!) < cooldown) {
        return true;
      }
    }
    _lastKey = key;
    _lastTimestamp = now;
    return false;
  }

  void reset() {
    _lastKey = null;
    _lastTimestamp = null;
  }
}
