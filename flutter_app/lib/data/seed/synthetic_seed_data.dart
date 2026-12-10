import 'dart:convert';

import 'package:drift/drift.dart';

import '../../core/constants/app_roles.dart';
import '../../core/constants/storage_locations.dart';
import '../../database/app_database.dart';
import '../../domain/models/domain_models.dart';

class SyntheticSeedData {
  const SyntheticSeedData._();

  static final List<UserProfile> demoUsers = [
    const UserProfile(
      id: 'USR-001',
      name: 'Vikramaditya Nair',
      role: UserRole.administrator,
      title: 'Plant Materials Controller',
      facilityId: StorageLocations.defaultFacilityId,
      facilityName: StorageLocations.defaultFacilityName,
      employeeCode: 'AL-ADM-104',
    ),
    const UserProfile(
      id: 'USR-002',
      name: 'Senthil Kumar R.',
      role: UserRole.warehouseOperator,
      title: 'Senior Receiving Bay Operator',
      facilityId: StorageLocations.defaultFacilityId,
      facilityName: 'Ennore Receiving Hub (Dock 04)',
      employeeCode: 'AL-WHS-218',
    ),
    const UserProfile(
      id: 'USR-003',
      name: 'Ananya Deshmukh',
      role: UserRole.qualityInspector,
      title: 'Lead Incoming Quality Engineer',
      facilityId: StorageLocations.defaultFacilityId,
      facilityName: 'Ennore Metrology & QC Bay',
      employeeCode: 'AL-QA-309',
    ),
    const UserProfile(
      id: 'USR-004',
      name: 'Rajeshwari Menon',
      role: UserRole.procurementOfficer,
      title: 'Powertrain & Chassis Buyer',
      facilityId: StorageLocations.defaultFacilityId,
      facilityName: 'Chennai Corporate Procurement',
      employeeCode: 'AL-PRC-142',
    ),
    const UserProfile(
      id: 'USR-005',
      name: 'Arvind Subramanian',
      role: UserRole.supplier,
      title: 'Dispatch Coordinator (Demo Supplier)',
      facilityId: 'SUP-FAC-01',
      facilityName: 'Kaveri Precision Forgings Pvt Ltd',
      employeeCode: 'SUP-EXT-01',
      supplierId: 'SUP-01',
    ),
  ];

  static final List<Supplier> suppliers = [
    Supplier(
      id: 'SUP-01',
      code: 'VND-KPF-101',
      companyName: 'Kaveri Precision Forgings Pvt Ltd',
      contactName: 'Arvind Subramanian',
      contactEmail: 'dispatch.demo@kaveriforgings.example',
      contactPhone: '+91 98401 44120',
      city: 'Hosur',
      state: 'Tamil Nadu',
      categories: const ['Powertrain', 'Drivetrain'],
      isActive: true,
      onTimeRatePercent: 94.0,
      qualityAcceptancePercent: 97.4,
      totalDeliveries: 68,
      updatedAt: DateTime.utc(2026, 12, 1, 8, 0),
    ),
    Supplier(
      id: 'SUP-02',
      code: 'VND-DDC-108',
      companyName: 'Deccan Drivetrain Components Ltd',
      contactName: 'Prakash Kulkarni',
      contactEmail: 'logistics.demo@deccandrivetrain.example',
      contactPhone: '+91 98220 77410',
      city: 'Pune',
      state: 'Maharashtra',
      categories: const ['Drivetrain', 'Chassis'],
      isActive: true,
      onTimeRatePercent: 86.0,
      qualityAcceptancePercent: 92.8,
      totalDeliveries: 52,
      updatedAt: DateTime.utc(2026, 12, 1, 8, 0),
    ),
    Supplier(
      id: 'SUP-03',
      code: 'VND-VAC-115',
      companyName: 'Vindhya Alloy Castings Corp',
      contactName: 'Meera Iyer',
      contactEmail: 'qa.demo@vindhyacastings.example',
      contactPhone: '+91 99001 55390',
      city: 'Sriperumbudur',
      state: 'Tamil Nadu',
      categories: const ['Powertrain', 'Braking'],
      isActive: true,
      onTimeRatePercent: 91.0,
      qualityAcceptancePercent: 88.5,
      totalDeliveries: 39,
      updatedAt: DateTime.utc(2026, 12, 1, 8, 0),
    ),
    Supplier(
      id: 'SUP-04',
      code: 'VND-CBS-124',
      companyName: 'Coromandel Brake Systems Pvt Ltd',
      contactName: 'Karthik Venkataraman',
      contactEmail: 'orders.demo@coromandelbrake.example',
      contactPhone: '+91 94440 31802',
      city: 'Coimbatore',
      state: 'Tamil Nadu',
      categories: const ['Braking', 'Fasteners & Seals'],
      isActive: true,
      onTimeRatePercent: 97.0,
      qualityAcceptancePercent: 99.1,
      totalDeliveries: 84,
      updatedAt: DateTime.utc(2026, 12, 1, 8, 0),
    ),
    Supplier(
      id: 'SUP-05',
      code: 'VND-SFS-131',
      companyName: 'Sahyadri Fasteners & Seals Co',
      contactName: 'Nitin Joshi',
      contactEmail: 'support.demo@sahyadriseals.example',
      contactPhone: '+91 97650 88214',
      city: 'Nashik',
      state: 'Maharashtra',
      categories: const ['Fasteners & Seals'],
      isActive: false,
      onTimeRatePercent: 78.0,
      qualityAcceptancePercent: 85.0,
      totalDeliveries: 19,
      updatedAt: DateTime.utc(2026, 11, 20, 8, 0),
    ),
  ];

  static final List<WarehouseLocation> warehouseLocations = [
    WarehouseLocation(
      id: 'LOC-STG-01',
      facilityId: StorageLocations.defaultFacilityId,
      code: StorageLocations.stagingBay,
      zoneType: WarehouseZoneType.staging,
      isActive: true,
      capacityUnits: 500,
      updatedAt: DateTime.utc(2026, 11, 1),
    ),
    WarehouseLocation(
      id: 'LOC-A1-02',
      facilityId: StorageLocations.defaultFacilityId,
      code: 'BAY-A1 / RACK-04 / BIN-02',
      zoneType: WarehouseZoneType.storage,
      isActive: true,
      capacityUnits: 120,
      updatedAt: DateTime.utc(2026, 11, 1),
    ),
    WarehouseLocation(
      id: 'LOC-A2-04',
      facilityId: StorageLocations.defaultFacilityId,
      code: 'BAY-A2 / RACK-03 / BIN-04',
      zoneType: WarehouseZoneType.storage,
      isActive: true,
      capacityUnits: 120,
      updatedAt: DateTime.utc(2026, 11, 1),
    ),
    WarehouseLocation(
      id: 'LOC-A3-05',
      facilityId: StorageLocations.defaultFacilityId,
      code: 'BAY-A3 / RACK-07 / BIN-05',
      zoneType: WarehouseZoneType.storage,
      isActive: true,
      capacityUnits: 150,
      updatedAt: DateTime.utc(2026, 11, 1),
    ),
    WarehouseLocation(
      id: 'LOC-B2-01',
      facilityId: StorageLocations.defaultFacilityId,
      code: 'BAY-B2 / RACK-01 / BIN-01',
      zoneType: WarehouseZoneType.storage,
      isActive: true,
      capacityUnits: 80,
      updatedAt: DateTime.utc(2026, 11, 1),
    ),
    WarehouseLocation(
      id: 'LOC-C1-08',
      facilityId: StorageLocations.defaultFacilityId,
      code: 'BAY-C1 / RACK-02 / BIN-08',
      zoneType: WarehouseZoneType.storage,
      isActive: true,
      capacityUnits: 250,
      updatedAt: DateTime.utc(2026, 11, 1),
    ),
    WarehouseLocation(
      id: 'LOC-Q1',
      facilityId: StorageLocations.defaultFacilityId,
      code: StorageLocations.quarantineZoneQ1,
      zoneType: WarehouseZoneType.quarantine,
      isActive: true,
      capacityUnits: 100,
      updatedAt: DateTime.utc(2026, 11, 1),
    ),
    WarehouseLocation(
      id: 'LOC-Q2',
      facilityId: StorageLocations.defaultFacilityId,
      code: StorageLocations.quarantineZoneQ2,
      zoneType: WarehouseZoneType.quarantine,
      isActive: true,
      capacityUnits: 100,
      updatedAt: DateTime.utc(2026, 11, 1),
    ),
  ];

  static final List<MaterialItem> materials = [
    MaterialItem(
      id: 'MAT-101',
      materialCode: 'AL-PT-4402',
      name: '6-Cylinder Forged Steel Crankshaft',
      category: 'Powertrain',
      description:
          'Induction-hardened micro-alloy steel crankshaft for heavy commercial diesel engines.',
      specifications:
          '42CrMo4 Forged Alloy · Hardness 54-58 HRC · Runout <= 0.02mm · VCI Protected',
      unitOfMeasurement: 'PCS',
      supplierId: 'SUP-01',
      expectedQuantity: 40,
      qrIdentifier: 'QR-MAT-ALPT4402-2026',
      packingInstructionId: 'PKG-01',
      defaultLocationId: 'LOC-A1-02',
      facilityId: StorageLocations.defaultFacilityId,
      updatedAt: DateTime.utc(2026, 11, 28, 9, 15),
    ),
    MaterialItem(
      id: 'MAT-102',
      materialCode: 'AL-DT-7120',
      name: 'Heavy Rear Axle Banjo Housing',
      category: 'Drivetrain',
      description:
          'Precision CNC-machined cast nodular iron rear axle housing for heavy haulage trucks.',
      specifications:
          'EN-GJS-500-7 · Flange flatness 0.05mm · Shot-blasted + Anti-rust primer',
      unitOfMeasurement: 'PCS',
      supplierId: 'SUP-02',
      expectedQuantity: 18,
      qrIdentifier: 'QR-MAT-ALDT7120-2026',
      packingInstructionId: 'PKG-02',
      defaultLocationId: 'LOC-B2-01',
      facilityId: StorageLocations.defaultFacilityId,
      updatedAt: DateTime.utc(2026, 11, 29, 16, 10),
    ),
    MaterialItem(
      id: 'MAT-103',
      materialCode: 'AL-DT-3315',
      name: '9-Speed Transmission Input Flange',
      category: 'Drivetrain',
      description:
          'Spline-broached alloy steel input shaft coupling flange for heavy-duty gearbox assembly.',
      specifications:
          '20MnCr5 Case-hardened · 1.2mm case depth · Spline tolerance DIN 5480',
      unitOfMeasurement: 'PCS',
      supplierId: 'SUP-01',
      expectedQuantity: 60,
      qrIdentifier: 'QR-MAT-ALDT3315-2026',
      packingInstructionId: 'PKG-03',
      defaultLocationId: 'LOC-A3-05',
      facilityId: StorageLocations.defaultFacilityId,
      updatedAt: DateTime.utc(2026, 11, 30, 11, 20),
    ),
    MaterialItem(
      id: 'MAT-104',
      materialCode: 'AL-BR-5090',
      name: 'Pneumatic S-Cam Brake Chamber Assembly',
      category: 'Braking',
      description:
          'Dual-diaphragm spring brake actuator assembly for tandem axle commercial chassis.',
      specifications:
          'Type 24/30 · Operating pressure 8.5 bar · Salt-spray tested 480 hrs',
      unitOfMeasurement: 'SETS',
      supplierId: 'SUP-04',
      expectedQuantity: 120,
      qrIdentifier: 'QR-MAT-ALBR5090-2026',
      packingInstructionId: 'PKG-04',
      defaultLocationId: 'LOC-C1-08',
      facilityId: StorageLocations.defaultFacilityId,
      updatedAt: DateTime.utc(2026, 11, 27, 10, 5),
    ),
    MaterialItem(
      id: 'MAT-105',
      materialCode: 'AL-PT-2180',
      name: 'High-Pressure Cast Exhaust Manifold',
      category: 'Powertrain',
      description:
          'High-silicon molybdenum ductile iron exhaust manifold for heavy diesel platform.',
      specifications:
          'SiMo 5.1 Ductile Iron · Leak test 2.5 bar pneumatic · Ultrasonic tested',
      unitOfMeasurement: 'PCS',
      supplierId: 'SUP-03',
      expectedQuantity: 45,
      qrIdentifier: 'QR-MAT-ALPT2180-2026',
      packingInstructionId: 'PKG-01',
      defaultLocationId: 'LOC-A2-04',
      facilityId: StorageLocations.defaultFacilityId,
      updatedAt: DateTime.utc(2026, 11, 26, 15, 30),
    ),
  ];

  static final List<AuditEvent> initialAuditEvents = [
    AuditEvent(
      id: 'AUD-01',
      eventId: 'EVT-SEED-AUD-01',
      occurredAt: DateTime.utc(2026, 12, 1, 8, 50),
      actorUid: 'USR-002',
      actorName: 'Senthil Kumar R.',
      actorRole: UserRole.warehouseOperator,
      facilityId: StorageLocations.defaultFacilityId,
      supplierId: 'SUP-02',
      action: 'RECORD_ARRIVAL',
      entityType: 'Shipment',
      entityId: 'SHP-02',
      entityRef: 'SHP-2026-0894',
      details:
          'Logged arrival at Dock 02 (POD-ENN-894) and created QC task INS-2026-0415.',
      syncStatus: SyncStatus.synced,
    ),
    AuditEvent(
      id: 'AUD-02',
      eventId: 'EVT-SEED-AUD-02',
      occurredAt: DateTime.utc(2026, 11, 30, 12, 0),
      actorUid: 'USR-002',
      actorName: 'Senthil Kumar R.',
      actorRole: UserRole.warehouseOperator,
      facilityId: StorageLocations.defaultFacilityId,
      supplierId: 'SUP-01',
      action: 'ASSIGN_PUTAWAY',
      entityType: 'Inventory',
      entityId: 'INV-02',
      entityRef: 'SHP-2026-0891',
      details: 'Stored 54 PCS of AL-DT-3315 into BAY-A3 / RACK-07 / BIN-05.',
      syncStatus: SyncStatus.synced,
    ),
    AuditEvent(
      id: 'AUD-03',
      eventId: 'EVT-SEED-AUD-03',
      occurredAt: DateTime.utc(2026, 11, 30, 11, 20),
      actorUid: 'USR-003',
      actorName: 'Ananya Deshmukh',
      actorRole: UserRole.qualityInspector,
      facilityId: StorageLocations.defaultFacilityId,
      supplierId: 'SUP-01',
      action: 'SUBMIT_INSPECTION',
      entityType: 'Inspection',
      entityId: 'INS-2026-0411',
      entityRef: 'INS-2026-0411',
      details: 'Partially Accepted SHP-2026-0891: 54 Accepted, 6 Quarantined.',
      syncStatus: SyncStatus.synced,
    ),
  ];

  static List<UsersTableCompanion> userCompanions() => demoUsers
      .map(
        (u) => UsersTableCompanion.insert(
          id: u.id,
          employeeCode: u.employeeCode,
          name: u.name,
          role: u.role.storageKey,
          title: u.title,
          facilityId: u.facilityId,
          facilityName: u.facilityName,
          supplierId: Value(u.supplierId),
          isActive: Value(u.isActive),
          updatedAt: DateTime.utc(2026, 12, 1),
        ),
      )
      .toList();

  static List<SuppliersTableCompanion> supplierCompanions() => suppliers
      .map(
        (s) => SuppliersTableCompanion.insert(
          id: s.id,
          code: s.code,
          companyName: s.companyName,
          contactName: s.contactName,
          contactEmail: s.contactEmail,
          contactPhone: s.contactPhone,
          city: s.city,
          state: s.state,
          categoriesJson: jsonEncode(s.categories),
          isActive: Value(s.isActive),
          onTimeRatePercent: s.onTimeRatePercent,
          qualityAcceptancePercent: s.qualityAcceptancePercent,
          totalDeliveries: s.totalDeliveries,
          version: Value(s.version),
          updatedAt: s.updatedAt,
        ),
      )
      .toList();

  static List<MaterialsTableCompanion> materialCompanions() => materials
      .map(
        (m) => MaterialsTableCompanion.insert(
          id: m.id,
          materialCode: m.materialCode,
          name: m.name,
          category: m.category,
          description: m.description,
          specifications: m.specifications,
          unitOfMeasurement: m.unitOfMeasurement,
          supplierId: m.supplierId,
          expectedQuantity: m.expectedQuantity,
          qrIdentifier: m.qrIdentifier,
          packingInstructionId: m.packingInstructionId,
          defaultLocationId: m.defaultLocationId,
          facilityId: m.facilityId,
          version: Value(m.version),
          updatedAt: m.updatedAt,
        ),
      )
      .toList();

  static List<WarehouseLocationsTableCompanion> locationCompanions() =>
      warehouseLocations
          .map(
            (l) => WarehouseLocationsTableCompanion.insert(
              id: l.id,
              facilityId: l.facilityId,
              code: l.code,
              zoneType: l.zoneType.name,
              isActive: Value(l.isActive),
              capacityUnits: Value(l.capacityUnits),
              updatedAt: l.updatedAt,
            ),
          )
          .toList();

  static List<AuditEventsTableCompanion> auditCompanions() =>
      initialAuditEvents
          .map(
            (a) => AuditEventsTableCompanion.insert(
              id: a.id,
              eventId: a.eventId,
              occurredAt: a.occurredAt,
              actorUid: a.actorUid,
              actorName: a.actorName,
              actorRole: a.actorRole.storageKey,
              facilityId: a.facilityId,
              supplierId: Value(a.supplierId),
              action: a.action,
              entityType: a.entityType,
              entityId: a.entityId,
              entityRef: a.entityRef,
              details: a.details,
              syncStatus: Value(a.syncStatus.key),
            ),
          )
          .toList();
}
