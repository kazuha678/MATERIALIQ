import '../../core/constants/app_roles.dart';
import '../models/domain_models.dart';

abstract interface class AuthRepository {
  UserProfile get currentSession;
  Stream<UserProfile> watchSession();
  Future<UserProfile> switchDemoRole(UserRole role, {String? supplierId});
}

abstract interface class MasterDataRepository {
  Future<void> seedIfEmpty();
  Stream<List<Supplier>> watchSuppliers(UserProfile actor);
  Stream<List<MaterialItem>> watchMaterials(UserProfile actor);
  Stream<List<WarehouseLocation>> watchStorageLocations(UserProfile actor);
}

abstract interface class ShipmentRepository {
  Future<void> seedIfEmpty();
  Stream<List<Shipment>> watchShipments(UserProfile actor);
  Stream<List<Shipment>> watchShipmentsForPo(UserProfile actor, String poId);
  Future<Shipment?> getShipmentById(UserProfile actor, String shipmentId);
  Future<Shipment?> lookupByQrCode(UserProfile actor, String qrCode);
  Future<Shipment> createShipment({
    required UserProfile actor,
    required String eventId,
    required Shipment shipment,
  });
  Future<Shipment> advanceShipmentStage({
    required UserProfile actor,
    required String eventId,
    required String shipmentId,
    required ShipmentStage nextStage,
    required String note,
  });
  Future<Shipment> reportShipmentDelay({
    required UserProfile actor,
    required String eventId,
    required String shipmentId,
    required String reason,
    required DateTime newExpectedDeliveryDate,
  });
  Future<void> recordDockArrival({
    required UserProfile actor,
    required String eventId,
    required String shipmentId,
    required String dockBay,
    required String podNote,
    DateTime? arrivalTime,
  });
  Future<Shipment> recordShipmentCheckpoint({
    required UserProfile actor,
    required String eventId,
    required String shipmentId,
    required String note,
  });
  Stream<List<VehicleArrivalRecord>> watchVehicleArrivals(UserProfile actor);
  Future<VehicleArrivalRecord?> getVehicleArrivalByShipmentId(
    UserProfile actor,
    String shipmentId,
  );
  Future<VehicleArrivalRecord> updateVehicleTatTimestamps({
    required UserProfile actor,
    required String eventId,
    required String shipmentId,
    DateTime? verificationStartedAt,
    DateTime? verificationCompletedAt,
    DateTime? gateExitAt,
    String? notes,
  });
}

abstract interface class InspectionRepository {
  Future<void> seedIfEmpty();
  Stream<List<InspectionRecord>> watchInspections(UserProfile actor);
  Future<InspectionRecord?> getInspectionById(
    UserProfile actor,
    String inspectionId,
  );
  Future<InspectionRecord> createOrOpenInspectionForShipment({
    required UserProfile actor,
    required String eventId,
    required String shipmentId,
  });
  Future<InspectionRecord> submitInspection({
    required UserProfile actor,
    required String eventId,
    required String inspectionId,
    required int receivedQuantity,
    required int acceptedQuantity,
    required int rejectedQuantity,
    required PackagingCondition packagingCondition,
    required bool physicalDamageObserved,
    required bool specificationCompliant,
    required InspectionDecision decision,
    required String rejectionReason,
    required List<InspectionChecklistItem> checklist,
    bool packingStandardCompliant = true,
    String packingAbnormalities = '',
  });
  Future<InspectionEvidence> addInspectionEvidence({
    required UserProfile actor,
    required String eventId,
    required String inspectionId,
    required String localFilePath,
    required String mimeType,
    String caption = '',
  });
  Stream<List<QuarantineRecord>> watchQuarantineRecords(UserProfile actor);
  Future<QuarantineRecord> assignQuarantineZoneAndDisposition({
    required UserProfile actor,
    required String eventId,
    required String quarantineId,
    required String quarantineZoneCode,
    required String dispositionStatus,
  });
}

abstract interface class WarehouseRepository {
  Stream<List<InventoryLot>> watchInventoryLots(UserProfile actor);
  Stream<List<QuarantineRecord>> watchQuarantineRecords(UserProfile actor);
  Stream<List<StockMovement>> watchStockMovements(UserProfile actor);
  Future<void> assignWarehousePutaway({
    required UserProfile actor,
    required String eventId,
    required String lotId,
    required String targetLocationId,
    required String operatorNote,
  });
}

abstract interface class PackingStandardsRepository {
  Future<void> seedIfEmpty();
  Stream<List<PackingInstruction>> watchPackingInstructions(
    UserProfile actor, {
    String? materialId,
    bool activeOnly = false,
  });
  Future<PackingInstruction?> getPackingInstructionById(
    UserProfile actor,
    String instructionId,
  );
  Future<PackingInstruction> upsertPackingInstruction({
    required UserProfile actor,
    required String eventId,
    required PackingInstruction instruction,
  });
  Stream<List<PackingAcknowledgement>> watchAcknowledgements(
    UserProfile actor, {
    String? poId,
    String? instructionId,
  });
  Future<PackingAcknowledgement> acknowledgePackingInstruction({
    required UserProfile actor,
    required String eventId,
    required String poId,
    required String instructionId,
    String notes = '',
  });
}

abstract interface class PurchaseOrderRepository {
  Future<void> seedIfEmpty();
  Stream<List<PurchaseOrder>> watchPurchaseOrders(
    UserProfile actor, {
    PurchaseOrderStatus? status,
    bool urgentOnly = false,
  });
  Future<PurchaseOrder?> getPurchaseOrderById(
    UserProfile actor,
    String poId,
  );
  Future<PurchaseOrder> createPurchaseOrder({
    required UserProfile actor,
    required String eventId,
    required PurchaseOrder purchaseOrder,
  });
  Future<PurchaseOrder> updatePurchaseOrderStatus({
    required UserProfile actor,
    required String eventId,
    required String poId,
    required PurchaseOrderStatus nextStatus,
  });
}

abstract interface class BarcodeLookupRepository {
  Future<BarcodeLookupResult> lookupAndRecordScan({
    required UserProfile actor,
    required String eventId,
    required String rawValue,
    required BarcodeFormatType format,
    required ScanSource source,
    bool bypassDuplicateCheck = false,
  });

  Stream<List<ScanHistoryEntry>> watchRecentScans(
    UserProfile actor, {
    int limit = 25,
  });
}

abstract interface class AuditRepository {
  Stream<List<AuditEvent>> watchAuditEvents(UserProfile actor);
  Future<void> recordAuditEvent(AuditEvent event);
}
