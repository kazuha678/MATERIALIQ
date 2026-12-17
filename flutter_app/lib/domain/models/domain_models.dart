import '../../core/constants/app_roles.dart';

enum SyncStatus {
  synced('synced'),
  pendingCreate('pending_create'),
  pendingUpdate('pending_update'),
  conflict('conflict'),
  error('error');

  const SyncStatus(this.key);
  final String key;

  static SyncStatus fromKey(String key) {
    return SyncStatus.values.firstWhere(
      (s) => s.key == key,
      orElse: () => SyncStatus.synced,
    );
  }
}

enum ShipmentStage {
  draft('Draft'),
  packing('Packing'),
  readyForDispatch('Ready for Dispatch'),
  dispatched('Dispatched'),
  inTransit('In Transit'),
  arrived('Arrived'),
  inspectionPending('Inspection Pending'),
  partiallyAccepted('Partially Accepted'),
  accepted('Accepted'),
  rejected('Rejected'),
  closed('Closed');

  const ShipmentStage(this.label);
  final String label;

  static ShipmentStage fromKey(String key) {
    return ShipmentStage.values.firstWhere(
      (s) => s.name == key,
      orElse: () => ShipmentStage.draft,
    );
  }
}

enum InspectionDecision {
  pending('Pending'),
  accepted('Accepted'),
  partiallyAccepted('Partially Accepted'),
  rejected('Rejected');

  const InspectionDecision(this.label);
  final String label;

  static InspectionDecision fromKey(String key) {
    return InspectionDecision.values.firstWhere(
      (d) => d.name == key,
      orElse: () => InspectionDecision.pending,
    );
  }
}

enum PackagingCondition {
  unchecked('Unchecked'),
  intact('Intact'),
  minorWear('Minor Wear'),
  damaged('Damaged');

  const PackagingCondition(this.label);
  final String label;

  static PackagingCondition fromKey(String key) {
    return PackagingCondition.values.firstWhere(
      (c) => c.name == key,
      orElse: () => PackagingCondition.unchecked,
    );
  }
}

enum ChecklistStatus {
  unchecked,
  pass,
  fail;

  static ChecklistStatus fromKey(String key) {
    return ChecklistStatus.values.firstWhere(
      (s) => s.name == key,
      orElse: () => ChecklistStatus.unchecked,
    );
  }
}

enum InventoryLotStatus { pendingPutaway, available }

enum WarehouseZoneType { staging, storage, quarantine }

enum MovementType { receiving, putaway, quarantine, issue, adjustment }

enum PurchaseOrderStatus {
  open('Open'),
  packingAcknowledged('Packing Acknowledged'),
  dispatched('Dispatched'),
  fulfilled('Fulfilled');

  const PurchaseOrderStatus(this.label);
  final String label;

  static PurchaseOrderStatus fromKey(String key) {
    return PurchaseOrderStatus.values.firstWhere(
      (s) => s.name == key,
      orElse: () => PurchaseOrderStatus.open,
    );
  }
}

enum BarcodeFormatType {
  code128('Code 128'),
  code39('Code 39'),
  ean13('EAN-13'),
  upcA('UPC-A'),
  qr('QR Code'),
  manual('Manual');

  const BarcodeFormatType(this.label);
  final String label;

  static BarcodeFormatType fromKey(String key) {
    return BarcodeFormatType.values.firstWhere(
      (f) => f.name == key,
      orElse: () => BarcodeFormatType.manual,
    );
  }
}

enum ScanSource {
  camera('Camera'),
  manual('Manual');

  const ScanSource(this.label);
  final String label;

  static ScanSource fromKey(String key) {
    return ScanSource.values.firstWhere(
      (s) => s.name == key,
      orElse: () => ScanSource.manual,
    );
  }
}

enum ScanLookupOutcome {
  matchedShipment('Matched Shipment'),
  matchedMaterial('Matched Material'),
  unknown('Unknown Identifier'),
  invalid('Invalid Barcode'),
  ambiguous('Ambiguous Match'),
  duplicateIgnored('Duplicate Scan'),
  unauthorized('Unauthorized Scope');

  const ScanLookupOutcome(this.label);
  final String label;

  static ScanLookupOutcome fromKey(String key) {
    return ScanLookupOutcome.values.firstWhere(
      (o) => o.name == key,
      orElse: () => ScanLookupOutcome.unknown,
    );
  }
}

class UserProfile {
  const UserProfile({
    required this.id,
    required this.name,
    required this.role,
    required this.title,
    required this.facilityId,
    required this.facilityName,
    required this.employeeCode,
    this.supplierId,
    this.isActive = true,
  });

  final String id;
  final String name;
  final UserRole role;
  final String title;
  final String facilityId;
  final String facilityName;
  final String employeeCode;
  final String? supplierId;
  final bool isActive;
}

class Supplier {
  const Supplier({
    required this.id,
    required this.code,
    required this.companyName,
    required this.contactName,
    required this.contactEmail,
    required this.contactPhone,
    required this.city,
    required this.state,
    required this.categories,
    required this.isActive,
    required this.onTimeRatePercent,
    required this.qualityAcceptancePercent,
    required this.totalDeliveries,
    required this.updatedAt,
    this.version = 1,
    this.syncStatus = SyncStatus.synced,
  });

  final String id;
  final String code;
  final String companyName;
  final String contactName;
  final String contactEmail;
  final String contactPhone;
  final String city;
  final String state;
  final List<String> categories;
  final bool isActive;
  final double onTimeRatePercent;
  final double qualityAcceptancePercent;
  final int totalDeliveries;
  final DateTime updatedAt;
  final int version;
  final SyncStatus syncStatus;
}

class MaterialItem {
  const MaterialItem({
    required this.id,
    required this.materialCode,
    required this.name,
    required this.category,
    required this.description,
    required this.specifications,
    required this.unitOfMeasurement,
    required this.supplierId,
    required this.expectedQuantity,
    required this.qrIdentifier,
    required this.packingInstructionId,
    required this.defaultLocationId,
    required this.facilityId,
    required this.updatedAt,
    this.version = 1,
    this.syncStatus = SyncStatus.synced,
  });

  final String id;
  final String materialCode;
  final String name;
  final String category;
  final String description;
  final String specifications;
  final String unitOfMeasurement;
  final String supplierId;
  final int expectedQuantity;
  final String qrIdentifier;
  final String packingInstructionId;
  final String defaultLocationId;
  final String facilityId;
  final DateTime updatedAt;
  final int version;
  final SyncStatus syncStatus;
}

class WarehouseLocation {
  const WarehouseLocation({
    required this.id,
    required this.facilityId,
    required this.code,
    required this.zoneType,
    required this.isActive,
    required this.updatedAt,
    this.capacityUnits,
    this.syncStatus = SyncStatus.synced,
  });

  final String id;
  final String facilityId;
  final String code;
  final WarehouseZoneType zoneType;
  final bool isActive;
  final int? capacityUnits;
  final DateTime updatedAt;
  final SyncStatus syncStatus;
}

class PackingInstruction {
  const PackingInstruction({
    required this.id,
    required this.code,
    required this.materialId,
    required this.title,
    required this.revision,
    required this.effectiveDate,
    required this.steps,
    required this.requiredMaterials,
    required this.handlingPrecautions,
    required this.stackingRestrictions,
    required this.transportRequirements,
    required this.documentRef,
    required this.photoCaption,
    required this.updatedAt,
    this.isActive = true,
    this.version = 1,
    this.syncStatus = SyncStatus.synced,
  });

  final String id;
  final String code;
  final String materialId;
  final String title;
  final String revision;
  final DateTime effectiveDate;
  final List<String> steps;
  final List<String> requiredMaterials;
  final List<String> handlingPrecautions;
  final String stackingRestrictions;
  final String transportRequirements;
  final String documentRef;
  final String photoCaption;
  final bool isActive;
  final int version;
  final DateTime updatedAt;
  final SyncStatus syncStatus;
}

class PackingAcknowledgement {
  const PackingAcknowledgement({
    required this.id,
    required this.eventId,
    required this.instructionId,
    required this.poId,
    required this.supplierId,
    required this.acknowledgedBy,
    required this.acknowledgedAt,
    required this.revisionAcknowledged,
    this.notes = '',
    this.syncStatus = SyncStatus.pendingCreate,
  });

  final String id;
  final String eventId;
  final String instructionId;
  final String poId;
  final String supplierId;
  final String acknowledgedBy;
  final DateTime acknowledgedAt;
  final String revisionAcknowledged;
  final String notes;
  final SyncStatus syncStatus;
}

class PurchaseOrder {
  const PurchaseOrder({
    required this.id,
    required this.poNumber,
    required this.supplierId,
    required this.facilityId,
    required this.facilityName,
    required this.materialId,
    required this.orderedQuantity,
    required this.unit,
    required this.requiredByDate,
    required this.issuedDate,
    required this.packingInstructionId,
    required this.status,
    required this.isUrgent,
    required this.updatedAt,
    this.version = 1,
    this.syncStatus = SyncStatus.synced,
  });

  final String id;
  final String poNumber;
  final String supplierId;
  final String facilityId;
  final String facilityName;
  final String materialId;
  final int orderedQuantity;
  final String unit;
  final DateTime requiredByDate;
  final DateTime issuedDate;
  final String packingInstructionId;
  final PurchaseOrderStatus status;
  final bool isUrgent;
  final DateTime updatedAt;
  final int version;
  final SyncStatus syncStatus;
}

class ShipmentCheckpoint {
  const ShipmentCheckpoint({
    required this.eventId,
    required this.shipmentId,
    required this.supplierId,
    required this.stage,
    required this.occurredAt,
    required this.actorName,
    required this.note,
    this.isDelayEvent = false,
  });

  final String eventId;
  final String shipmentId;
  final String supplierId;
  final ShipmentStage stage;
  final DateTime occurredAt;
  final String actorName;
  final String note;
  final bool isDelayEvent;
}

class Shipment {
  const Shipment({
    required this.id,
    required this.shipmentRef,
    required this.poId,
    required this.poNumber,
    required this.supplierId,
    required this.facilityId,
    required this.destinationFacility,
    required this.stage,
    required this.dispatchDate,
    required this.expectedDeliveryDate,
    required this.carrierName,
    required this.vehicleNumber,
    required this.driverName,
    required this.driverPhone,
    required this.materialId,
    required this.expectedQuantity,
    required this.dispatchedQuantity,
    required this.acceptedQuantity,
    required this.rejectedQuantity,
    required this.unit,
    required this.packageCount,
    required this.qrIdentifier,
    this.actualArrivalDate,
    this.dockBay,
    this.proofOfDeliveryRef,
    this.proofOfDeliveryNote,
    this.isDelayed = false,
    this.delayReason,
    this.checkpoints = const [],
    required this.updatedAt,
    this.version = 1,
    this.syncStatus = SyncStatus.synced,
  });

  final String id;
  final String shipmentRef;
  final String poId;
  final String poNumber;
  final String supplierId;
  final String facilityId;
  final String destinationFacility;
  final ShipmentStage stage;
  final DateTime dispatchDate;
  final DateTime expectedDeliveryDate;
  final DateTime? actualArrivalDate;
  final String carrierName;
  final String vehicleNumber;
  final String driverName;
  final String driverPhone;
  final String? dockBay;
  final String? proofOfDeliveryRef;
  final String? proofOfDeliveryNote;
  final bool isDelayed;
  final String? delayReason;
  final String materialId;
  final int expectedQuantity;
  final int dispatchedQuantity;
  final int acceptedQuantity;
  final int rejectedQuantity;
  final String unit;
  final int packageCount;
  final String qrIdentifier;
  final List<ShipmentCheckpoint> checkpoints;
  final DateTime updatedAt;
  final int version;
  final SyncStatus syncStatus;
}

class VehicleArrivalRecord {
  const VehicleArrivalRecord({
    required this.id,
    required this.shipmentId,
    required this.poId,
    required this.supplierId,
    required this.facilityId,
    required this.vehicleNumber,
    required this.driverName,
    required this.driverPhone,
    required this.dockBay,
    required this.gateInAt,
    required this.podRef,
    required this.recordedBy,
    required this.updatedAt,
    this.verificationStartedAt,
    this.verificationCompletedAt,
    this.gateExitAt,
    this.turnaroundMinutes,
    this.notes = '',
    this.version = 1,
    this.syncStatus = SyncStatus.pendingCreate,
  });

  final String id;
  final String shipmentId;
  final String poId;
  final String supplierId;
  final String facilityId;
  final String vehicleNumber;
  final String driverName;
  final String driverPhone;
  final String dockBay;
  final DateTime gateInAt;
  final DateTime? verificationStartedAt;
  final DateTime? verificationCompletedAt;
  final DateTime? gateExitAt;
  final int? turnaroundMinutes;
  final String podRef;
  final String notes;
  final String recordedBy;
  final DateTime updatedAt;
  final int version;
  final SyncStatus syncStatus;
}

class InspectionChecklistItem {
  const InspectionChecklistItem({
    required this.id,
    required this.label,
    required this.mandatory,
    this.status = ChecklistStatus.unchecked,
    this.remarks = '',
  });

  final String id;
  final String label;
  final bool mandatory;
  final ChecklistStatus status;
  final String remarks;
}

class InspectionEvidence {
  const InspectionEvidence({
    required this.id,
    required this.inspectionId,
    required this.localFilePath,
    required this.mimeType,
    required this.capturedBy,
    required this.capturedAt,
    this.caption = '',
    this.syncStatus = SyncStatus.pendingCreate,
  });

  final String id;
  final String inspectionId;
  final String localFilePath;
  final String mimeType;
  final String caption;
  final String capturedBy;
  final DateTime capturedAt;
  final SyncStatus syncStatus;
}

class InspectionRecord {
  const InspectionRecord({
    required this.id,
    required this.inspectionRef,
    required this.shipmentId,
    required this.shipmentRef,
    required this.materialId,
    required this.supplierId,
    required this.facilityId,
    required this.expectedQuantity,
    required this.receivedQuantity,
    required this.acceptedQuantity,
    required this.rejectedQuantity,
    required this.packagingCondition,
    required this.physicalDamageObserved,
    required this.specificationCompliant,
    required this.decision,
    required this.rejectionReason,
    required this.inspectorName,
    required this.createdAt,
    required this.checklist,
    this.inspectedAt,
    this.packingInstructionId = '',
    this.packingSnapshotJson = '{}',
    this.packingStandardCompliant = true,
    this.packingAbnormalities = '',
    this.physicalDamageReason = '',
    this.evidence = const [],
    this.version = 1,
    this.syncStatus = SyncStatus.synced,
  });

  final String id;
  final String inspectionRef;
  final String shipmentId;
  final String shipmentRef;
  final String materialId;
  final String supplierId;
  final String facilityId;
  final int expectedQuantity;
  final int receivedQuantity;
  final int acceptedQuantity;
  final int rejectedQuantity;
  final PackagingCondition packagingCondition;
  final bool physicalDamageObserved;
  final bool specificationCompliant;
  final InspectionDecision decision;
  final String rejectionReason;
  final String inspectorName;
  final DateTime createdAt;
  final DateTime? inspectedAt;
  final List<InspectionChecklistItem> checklist;
  final String packingInstructionId;
  final String packingSnapshotJson;
  final bool packingStandardCompliant;
  final String packingAbnormalities;
  final String physicalDamageReason;
  final List<InspectionEvidence> evidence;
  final int version;
  final SyncStatus syncStatus;
}

class InventoryLot {
  const InventoryLot({
    required this.id,
    required this.materialId,
    required this.shipmentId,
    required this.shipmentRef,
    required this.facilityId,
    required this.locationId,
    required this.locationCode,
    required this.quantity,
    required this.unit,
    required this.status,
    required this.updatedAt,
    this.discrepancyNote,
    this.version = 1,
  });

  final String id;
  final String materialId;
  final String shipmentId;
  final String shipmentRef;
  final String facilityId;
  final String locationId;
  final String locationCode;
  final int quantity;
  final String unit;
  final InventoryLotStatus status;
  final String? discrepancyNote;
  final DateTime updatedAt;
  final int version;
}

class QuarantineRecord {
  const QuarantineRecord({
    required this.id,
    required this.materialId,
    required this.shipmentId,
    required this.shipmentRef,
    required this.inspectionId,
    required this.supplierId,
    required this.facilityId,
    required this.quarantineZoneCode,
    required this.quantity,
    required this.unit,
    required this.reason,
    required this.dispositionStatus,
    required this.createdAt,
    this.version = 1,
  });

  final String id;
  final String materialId;
  final String shipmentId;
  final String shipmentRef;
  final String inspectionId;
  final String supplierId;
  final String facilityId;
  final String quarantineZoneCode;
  final int quantity;
  final String unit;
  final String reason;
  final String dispositionStatus;
  final DateTime createdAt;
  final int version;
}

class StockMovement {
  const StockMovement({
    required this.eventId,
    required this.materialId,
    required this.shipmentId,
    required this.shipmentRef,
    required this.facilityId,
    required this.fromLocationCode,
    required this.toLocationCode,
    required this.quantityDelta,
    required this.unit,
    required this.movementType,
    required this.performedBy,
    required this.occurredAt,
    required this.note,
    this.lotId,
    this.quarantineId,
  });

  final String eventId;
  final String materialId;
  final String shipmentId;
  final String shipmentRef;
  final String facilityId;
  final String fromLocationCode;
  final String toLocationCode;
  final int quantityDelta;
  final String unit;
  final MovementType movementType;
  final String performedBy;
  final DateTime occurredAt;
  final String note;
  final String? lotId;
  final String? quarantineId;
}

class AuditEvent {
  const AuditEvent({
    required this.id,
    required this.eventId,
    required this.occurredAt,
    required this.actorUid,
    required this.actorName,
    required this.actorRole,
    required this.facilityId,
    required this.action,
    required this.entityType,
    required this.entityId,
    required this.entityRef,
    required this.details,
    this.supplierId,
    this.syncStatus = SyncStatus.pendingCreate,
  });

  final String id;
  final String eventId;
  final DateTime occurredAt;
  final String actorUid;
  final String actorName;
  final UserRole actorRole;
  final String facilityId;
  final String? supplierId;
  final String action;
  final String entityType;
  final String entityId;
  final String entityRef;
  final String details;
  final SyncStatus syncStatus;
}

class ScanHistoryEntry {
  const ScanHistoryEntry({
    required this.id,
    required this.eventId,
    required this.rawValue,
    required this.format,
    required this.source,
    required this.outcome,
    required this.actorUid,
    required this.actorName,
    required this.facilityId,
    required this.scannedAt,
    this.matchedEntityType,
    this.matchedEntityId,
    this.matchedEntityRef,
    this.supplierId,
    this.notes = '',
  });

  final String id;
  final String eventId;
  final String rawValue;
  final BarcodeFormatType format;
  final ScanSource source;
  final ScanLookupOutcome outcome;
  final String? matchedEntityType;
  final String? matchedEntityId;
  final String? matchedEntityRef;
  final String actorUid;
  final String actorName;
  final String facilityId;
  final String? supplierId;
  final DateTime scannedAt;
  final String notes;
}

class BarcodeLookupResult {
  const BarcodeLookupResult({
    required this.outcome,
    required this.rawValue,
    required this.normalizedValue,
    required this.format,
    required this.source,
    required this.message,
    required this.scannedAt,
    this.shipment,
    this.material,
    this.purchaseOrder,
    this.supplier,
    this.packingInstruction,
    this.warehouseLocation,
  });

  final ScanLookupOutcome outcome;
  final String rawValue;
  final String normalizedValue;
  final BarcodeFormatType format;
  final ScanSource source;
  final String message;
  final DateTime scannedAt;
  final Shipment? shipment;
  final MaterialItem? material;
  final PurchaseOrder? purchaseOrder;
  final Supplier? supplier;
  final PackingInstruction? packingInstruction;
  final WarehouseLocation? warehouseLocation;

  bool get isMatch =>
      outcome == ScanLookupOutcome.matchedShipment ||
      outcome == ScanLookupOutcome.matchedMaterial;
}
