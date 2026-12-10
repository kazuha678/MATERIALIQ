import 'package:drift/drift.dart';

import '../../core/constants/storage_locations.dart';
import '../../database/app_database.dart';
import '../../domain/models/domain_models.dart';

class Stage3SeedData {
  const Stage3SeedData._();

  static final List<Shipment> shipments = [
    Shipment(
      id: 'SHP-01',
      shipmentRef: 'SHP-2026-0898',
      poId: 'PO-2026-7721',
      poNumber: 'PO-AL-2026-7721',
      supplierId: 'SUP-04',
      facilityId: StorageLocations.defaultFacilityId,
      destinationFacility: StorageLocations.defaultFacilityName,
      stage: ShipmentStage.inTransit,
      dispatchDate: DateTime.utc(2026, 11, 30, 7, 30),
      expectedDeliveryDate: DateTime.utc(2026, 12, 1, 15, 0),
      carrierName: 'Southern Freight Lines',
      vehicleNumber: 'TN-38-CQ-9104',
      driverName: 'Manikandan S.',
      driverPhone: '+91 98422 61209',
      materialId: 'MAT-104',
      expectedQuantity: 120,
      dispatchedQuantity: 120,
      acceptedQuantity: 0,
      rejectedQuantity: 0,
      unit: 'SETS',
      packageCount: 10,
      qrIdentifier: 'QR-SHP-0898-MAT104',
      updatedAt: DateTime.utc(2026, 11, 30, 13, 15),
    ),
    Shipment(
      id: 'SHP-02',
      shipmentRef: 'SHP-2026-0894',
      poId: 'PO-2026-7718',
      poNumber: 'PO-AL-2026-7718',
      supplierId: 'SUP-02',
      facilityId: StorageLocations.defaultFacilityId,
      destinationFacility: StorageLocations.defaultFacilityName,
      stage: ShipmentStage.inspectionPending,
      dispatchDate: DateTime.utc(2026, 11, 27, 8, 0),
      expectedDeliveryDate: DateTime.utc(2026, 11, 30, 14, 0),
      actualArrivalDate: DateTime.utc(2026, 12, 1, 8, 40),
      carrierName: 'WestCoast Heavy Logistics',
      vehicleNumber: 'MH-12-TR-4480',
      driverName: 'Suresh Patil',
      driverPhone: '+91 98230 19842',
      dockBay: 'Dock 02',
      proofOfDeliveryRef: 'POD-ENN-894',
      proofOfDeliveryNote:
          'Received 3 steel stillages; slight tarpaulin scuff on Stillage #3.',
      isDelayed: true,
      delayReason: 'Highway congestion near Krishnagiri; arrived 18 hours past ETA.',
      materialId: 'MAT-102',
      expectedQuantity: 18,
      dispatchedQuantity: 18,
      acceptedQuantity: 0,
      rejectedQuantity: 0,
      unit: 'PCS',
      packageCount: 3,
      qrIdentifier: 'QR-SHP-0894-MAT102',
      updatedAt: DateTime.utc(2026, 12, 1, 8, 50),
    ),
  ];

  static final List<ShipmentCheckpoint> checkpoints = [
    ShipmentCheckpoint(
      eventId: 'EVT-SEED-CHK-01',
      shipmentId: 'SHP-01',
      supplierId: 'SUP-04',
      stage: ShipmentStage.draft,
      occurredAt: DateTime.utc(2026, 11, 29, 11, 0),
      actorName: 'Karthik Venkataraman',
      note: 'ASN created from PO-AL-2026-7721',
    ),
    ShipmentCheckpoint(
      eventId: 'EVT-SEED-CHK-02',
      shipmentId: 'SHP-01',
      supplierId: 'SUP-04',
      stage: ShipmentStage.packing,
      occurredAt: DateTime.utc(2026, 11, 29, 14, 20),
      actorName: 'Karthik Venkataraman',
      note: 'Palletized per SOP-PKG-BR-04',
    ),
    ShipmentCheckpoint(
      eventId: 'EVT-SEED-CHK-03',
      shipmentId: 'SHP-01',
      supplierId: 'SUP-04',
      stage: ShipmentStage.readyForDispatch,
      occurredAt: DateTime.utc(2026, 11, 30, 6, 45),
      actorName: 'Karthik Venkataraman',
      note: 'QR manifests affixed',
    ),
    ShipmentCheckpoint(
      eventId: 'EVT-SEED-CHK-04',
      shipmentId: 'SHP-01',
      supplierId: 'SUP-04',
      stage: ShipmentStage.dispatched,
      occurredAt: DateTime.utc(2026, 11, 30, 7, 30),
      actorName: 'Karthik Venkataraman',
      note: 'Departed Coimbatore plant',
    ),
    ShipmentCheckpoint(
      eventId: 'EVT-SEED-CHK-05',
      shipmentId: 'SHP-01',
      supplierId: 'SUP-04',
      stage: ShipmentStage.inTransit,
      occurredAt: DateTime.utc(2026, 11, 30, 13, 15),
      actorName: 'Southern Freight Lines',
      note: 'Stage checkpoint: Salem Toll Plaza',
    ),
    ShipmentCheckpoint(
      eventId: 'EVT-SEED-CHK-06',
      shipmentId: 'SHP-02',
      supplierId: 'SUP-02',
      stage: ShipmentStage.dispatched,
      occurredAt: DateTime.utc(2026, 11, 27, 8, 0),
      actorName: 'Prakash Kulkarni',
      note: 'Dispatched from Pune',
    ),
    ShipmentCheckpoint(
      eventId: 'EVT-SEED-CHK-07',
      shipmentId: 'SHP-02',
      supplierId: 'SUP-02',
      stage: ShipmentStage.inTransit,
      occurredAt: DateTime.utc(2026, 11, 29, 18, 0),
      actorName: 'WestCoast Heavy Logistics',
      note: 'Delay flagged near Krishnagiri',
      isDelayEvent: true,
    ),
    ShipmentCheckpoint(
      eventId: 'EVT-SEED-CHK-08',
      shipmentId: 'SHP-02',
      supplierId: 'SUP-02',
      stage: ShipmentStage.arrived,
      occurredAt: DateTime.utc(2026, 12, 1, 8, 40),
      actorName: 'Senthil Kumar R.',
      note: 'Unloaded at Ennore Dock 02',
    ),
    ShipmentCheckpoint(
      eventId: 'EVT-SEED-CHK-09',
      shipmentId: 'SHP-02',
      supplierId: 'SUP-02',
      stage: ShipmentStage.inspectionPending,
      occurredAt: DateTime.utc(2026, 12, 1, 8, 50),
      actorName: 'Senthil Kumar R.',
      note: 'Routed to Incoming QC Bay',
    ),
  ];

  static final List<VehicleArrivalRecord> vehicleArrivals = [
    VehicleArrivalRecord(
      id: 'ARR-02',
      shipmentId: 'SHP-02',
      poId: 'PO-2026-7718',
      supplierId: 'SUP-02',
      facilityId: StorageLocations.defaultFacilityId,
      vehicleNumber: 'MH-12-TR-4480',
      driverName: 'Suresh Patil',
      driverPhone: '+91 98230 19842',
      dockBay: 'Dock 02',
      gateInAt: DateTime.utc(2026, 12, 1, 8, 40),
      verificationStartedAt: DateTime.utc(2026, 12, 1, 8, 50),
      podRef: 'POD-ENN-894',
      notes: 'Received 3 steel stillages; slight tarpaulin scuff on Stillage #3.',
      recordedBy: 'Senthil Kumar R.',
      updatedAt: DateTime.utc(2026, 12, 1, 8, 50),
      syncStatus: SyncStatus.synced,
    ),
  ];

  static List<ShipmentsTableCompanion> shipmentCompanions() => shipments
      .map(
        (s) => ShipmentsTableCompanion.insert(
          id: s.id,
          shipmentRef: s.shipmentRef,
          poId: s.poId,
          poNumber: s.poNumber,
          supplierId: s.supplierId,
          facilityId: s.facilityId,
          destinationFacility: s.destinationFacility,
          stage: Value(s.stage.name),
          dispatchDate: s.dispatchDate,
          expectedDeliveryDate: s.expectedDeliveryDate,
          actualArrivalDate: Value(s.actualArrivalDate),
          carrierName: s.carrierName,
          vehicleNumber: s.vehicleNumber,
          driverName: s.driverName,
          driverPhone: s.driverPhone,
          dockBay: Value(s.dockBay),
          proofOfDeliveryRef: Value(s.proofOfDeliveryRef),
          proofOfDeliveryNote: Value(s.proofOfDeliveryNote),
          isDelayed: Value(s.isDelayed),
          delayReason: Value(s.delayReason),
          materialId: s.materialId,
          expectedQuantity: s.expectedQuantity,
          dispatchedQuantity: s.dispatchedQuantity,
          acceptedQuantity: Value(s.acceptedQuantity),
          rejectedQuantity: Value(s.rejectedQuantity),
          unit: s.unit,
          packageCount: s.packageCount,
          qrIdentifier: s.qrIdentifier,
          version: Value(s.version),
          updatedAt: s.updatedAt,
          syncStatus: Value(s.syncStatus.key),
        ),
      )
      .toList();

  static List<ShipmentCheckpointsTableCompanion> checkpointCompanions() =>
      checkpoints
          .map(
            (c) => ShipmentCheckpointsTableCompanion.insert(
              eventId: c.eventId,
              shipmentId: c.shipmentId,
              supplierId: c.supplierId,
              stage: c.stage.name,
              occurredAt: c.occurredAt,
              actorName: c.actorName,
              note: c.note,
              isDelayEvent: Value(c.isDelayEvent),
            ),
          )
          .toList();

  static List<VehicleArrivalsTableCompanion> vehicleArrivalCompanions() =>
      vehicleArrivals
          .map(
            (v) => VehicleArrivalsTableCompanion.insert(
              id: v.id,
              shipmentId: v.shipmentId,
              poId: v.poId,
              supplierId: v.supplierId,
              facilityId: v.facilityId,
              vehicleNumber: v.vehicleNumber,
              driverName: v.driverName,
              driverPhone: v.driverPhone,
              dockBay: v.dockBay,
              gateInAt: v.gateInAt,
              verificationStartedAt: Value(v.verificationStartedAt),
              verificationCompletedAt: Value(v.verificationCompletedAt),
              gateExitAt: Value(v.gateExitAt),
              turnaroundMinutes: Value(v.turnaroundMinutes),
              podRef: v.podRef,
              notes: Value(v.notes),
              recordedBy: v.recordedBy,
              version: Value(v.version),
              updatedAt: v.updatedAt,
              syncStatus: Value(v.syncStatus.key),
            ),
          )
          .toList();
}
