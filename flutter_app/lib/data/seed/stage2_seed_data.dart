import 'dart:convert';

import 'package:drift/drift.dart';

import '../../core/constants/storage_locations.dart';
import '../../database/app_database.dart';
import '../../domain/models/domain_models.dart';

class Stage2SeedData {
  const Stage2SeedData._();

  static final List<PackingInstruction> packingInstructions = [
    PackingInstruction(
      id: 'PKG-01',
      code: 'SOP-PKG-PT-01',
      materialId: 'MAT-101',
      title: 'Forged Crankshaft VCI Export & Domestic Crate Standard',
      revision: 'Rev 3.2',
      effectiveDate: DateTime.utc(2026, 10, 15),
      steps: const [
        'Clean machined journals with moisture-free solvent and verify zero surface oxidation.',
        'Wrap each crankshaft individually in 120-micron amber VCI anti-corrosion poly film and heat-seal ends.',
        'Place wrapped shafts into notched hardwood dunnage cradles inside steel-reinforced ISPM-15 timber crates (max 4 units per crate).',
        'Secure top retaining battens with galvanized steel strapping and affix weatherproof QR barcode placard on two adjacent sides.',
      ],
      requiredMaterials: const [
        '120-micron Amber VCI Film',
        'ISPM-15 Steel-Reinforced Timber Crate (1200x800mm)',
        'Desiccant Silica Gel Packs (4 x 250g per crate)',
        '19mm Galvanized Steel Strapping',
      ],
      handlingPrecautions: const [
        'Lift only via certified forklift pockets; never sling directly around machined bearing journals.',
        'Maintain dry covered storage throughout transit; zero exposure to rain or standing moisture.',
      ],
      stackingRestrictions:
          'Maximum 2 crates high in warehouse storage; 1 high inside closed container transit.',
      transportRequirements:
          'Covered rigid-body truck with ratchet tie-down straps every 1.5m; air-ride preferred.',
      documentRef: 'DOC-STD-PT-4402-R3.2.pdf',
      photoCaption:
          'Approved 4-unit VCI-wrapped crankshaft crate configuration with steel corner brackets.',
      isActive: true,
      updatedAt: DateTime.utc(2026, 10, 15, 9, 0),
    ),
    PackingInstruction(
      id: 'PKG-02',
      code: 'SOP-PKG-DT-02',
      materialId: 'MAT-102',
      title: 'Heavy Rear Axle Banjo Housing Steel Rack Securing Standard',
      revision: 'Rev 2.4',
      effectiveDate: DateTime.utc(2026, 9, 1),
      steps: const [
        'Cap axle spindle threads with high-impact yellow LDPE thread protectors.',
        'Seat axle housings onto returnable blue steel stillage racks with high-density EVA foam cradles.',
        'Lock upper retaining crossbars with spring-loaded safety pins before loading.',
        'Attach lot traceability tag and QR manifest sheet inside waterproof pouch on rack front post.',
      ],
      requiredMaterials: const [
        'Returnable Steel Stillage Rack (Type AL-AX-02)',
        'High-Density Cross-Linked EVA Foam Dividers',
        'LDPE Spindle Thread Protectors',
      ],
      handlingPrecautions: const [
        'Center of gravity is offset toward differential bowl; engage forks fully beneath base channels.',
        'Inspect foam cradles for wear before loading to prevent metal-to-metal contact.',
      ],
      stackingRestrictions:
          'Stack up to 3 returnable stillages when corner locking pins are fully engaged.',
      transportRequirements:
          'Flatbed with tarpaulin enclosure or curtain-sider trailer; cross-chock bottom stillage.',
      documentRef: 'DOC-STD-DT-7120-R2.4.pdf',
      photoCaption:
          'Returnable steel stillage rack loaded with EVA foam separators for axle housings.',
      isActive: true,
      updatedAt: DateTime.utc(2026, 9, 1, 9, 0),
    ),
    PackingInstruction(
      id: 'PKG-03',
      code: 'SOP-PKG-DT-03',
      materialId: 'MAT-103',
      title: 'Precision Transmission Flange Partitioned Tray Packaging',
      revision: 'Rev 1.8',
      effectiveDate: DateTime.utc(2026, 11, 1),
      steps: const [
        'Dip splined bore in light rust-preventive oil and place into VCI-lined corrugated compartment.',
        'Use 10-cell die-cut PP honeycomb dividers so machined faces never contact adjacent parts.',
        'Limit gross carton weight to 22 kg for ergonomic manual inspection handling.',
      ],
      requiredMaterials: const [
        '5-Ply Heavy Duty Corrugated Carton',
        'PP Honeycomb 10-Cell Divider Grid',
        'VCI Liner Bag',
      ],
      handlingPrecautions: const [
        'Protect ground spline teeth from impact; reject any tray showing crushed corner walls.',
      ],
      stackingRestrictions:
          'Maximum 4 cartons high on standard Euro pallet; stretch-wrap 5 layers.',
      transportRequirements:
          'Closed box truck; palletized and corner-board reinforced.',
      documentRef: 'DOC-STD-DT-3315-R1.8.pdf',
      photoCaption:
          'Precision machined transmission input flange reference inspection standard.',
      isActive: true,
      updatedAt: DateTime.utc(2026, 11, 1, 9, 0),
    ),
    PackingInstruction(
      id: 'PKG-04',
      code: 'SOP-PKG-BR-04',
      materialId: 'MAT-104',
      title: 'Pneumatic Brake Chamber Caged Pallet Standard',
      revision: 'Rev 2.0',
      effectiveDate: DateTime.utc(2026, 8, 20),
      steps: const [
        'Verify caging bolt is engaged and air ports are sealed with red dust plugs.',
        'Arrange 12 units per layer on thermoformed HDPE tray with cardboard interlayer.',
        'Strap pallet load with PET strapping and apply barcode manifest.',
      ],
      requiredMaterials: const [
        'Dust Plugs (M16)',
        'Thermoformed HDPE Support Trays',
        '16mm PET Strapping',
      ],
      handlingPrecautions: const [
        'Do not drop or rest weight on push-rod threads.',
      ],
      stackingRestrictions:
          'Maximum 2 pallets high; keep away from heat sources > 55C.',
      transportRequirements:
          'Standard dry van / closed container transport.',
      documentRef: 'DOC-STD-BR-5090-R2.0.pdf',
      photoCaption:
          'High-bay receiving and palletized storage standard for braking assemblies.',
      isActive: true,
      updatedAt: DateTime.utc(2026, 8, 20, 9, 0),
    ),
  ];

  static final List<PurchaseOrder> purchaseOrders = [
    PurchaseOrder(
      id: 'PO-2026-7730',
      poNumber: 'PO-AL-2026-7730',
      supplierId: 'SUP-01',
      facilityId: StorageLocations.defaultFacilityId,
      facilityName: StorageLocations.defaultFacilityName,
      materialId: 'MAT-101',
      orderedQuantity: 40,
      unit: 'PCS',
      requiredByDate: DateTime.utc(2026, 12, 4),
      issuedDate: DateTime.utc(2026, 11, 25),
      packingInstructionId: 'PKG-01',
      status: PurchaseOrderStatus.open,
      isUrgent: true,
      updatedAt: DateTime.utc(2026, 11, 25, 9, 0),
    ),
    PurchaseOrder(
      id: 'PO-2026-7734',
      poNumber: 'PO-AL-2026-7734',
      supplierId: 'SUP-01',
      facilityId: 'FAC-HSR-02',
      facilityName: 'Hosur Chassis Plant (Plant 2)',
      materialId: 'MAT-103',
      orderedQuantity: 60,
      unit: 'PCS',
      requiredByDate: DateTime.utc(2026, 12, 6),
      issuedDate: DateTime.utc(2026, 11, 27),
      packingInstructionId: 'PKG-03',
      status: PurchaseOrderStatus.packingAcknowledged,
      isUrgent: false,
      updatedAt: DateTime.utc(2026, 11, 28, 10, 0),
    ),
    PurchaseOrder(
      id: 'PO-2026-7718',
      poNumber: 'PO-AL-2026-7718',
      supplierId: 'SUP-02',
      facilityId: StorageLocations.defaultFacilityId,
      facilityName: StorageLocations.defaultFacilityName,
      materialId: 'MAT-102',
      orderedQuantity: 18,
      unit: 'PCS',
      requiredByDate: DateTime.utc(2026, 12, 1),
      issuedDate: DateTime.utc(2026, 11, 19),
      packingInstructionId: 'PKG-02',
      status: PurchaseOrderStatus.dispatched,
      isUrgent: true,
      updatedAt: DateTime.utc(2026, 11, 27, 8, 0),
    ),
    PurchaseOrder(
      id: 'PO-2026-7721',
      poNumber: 'PO-AL-2026-7721',
      supplierId: 'SUP-04',
      facilityId: StorageLocations.defaultFacilityId,
      facilityName: StorageLocations.defaultFacilityName,
      materialId: 'MAT-104',
      orderedQuantity: 120,
      unit: 'SETS',
      requiredByDate: DateTime.utc(2026, 12, 2),
      issuedDate: DateTime.utc(2026, 11, 21),
      packingInstructionId: 'PKG-04',
      status: PurchaseOrderStatus.dispatched,
      isUrgent: false,
      updatedAt: DateTime.utc(2026, 11, 30, 7, 30),
    ),
  ];

  static final List<PackingAcknowledgement> initialAcknowledgements = [
    PackingAcknowledgement(
      id: 'ACK-01',
      eventId: 'EVT-SEED-ACK-01',
      instructionId: 'PKG-02',
      poId: 'PO-2026-7718',
      supplierId: 'SUP-02',
      acknowledgedBy: 'Prakash Kulkarni',
      acknowledgedAt: DateTime.utc(2026, 11, 26, 8, 45),
      revisionAcknowledged: 'Rev 2.4',
      notes: 'Stillage racks inspected and EVA dividers verified.',
      syncStatus: SyncStatus.synced,
    ),
    PackingAcknowledgement(
      id: 'ACK-02',
      eventId: 'EVT-SEED-ACK-02',
      instructionId: 'PKG-04',
      poId: 'PO-2026-7721',
      supplierId: 'SUP-04',
      acknowledgedBy: 'Karthik Venkataraman',
      acknowledgedAt: DateTime.utc(2026, 11, 28, 10, 15),
      revisionAcknowledged: 'Rev 2.0',
      notes: 'Caging bolts and dust plugs confirmed.',
      syncStatus: SyncStatus.synced,
    ),
    PackingAcknowledgement(
      id: 'ACK-03',
      eventId: 'EVT-SEED-ACK-03',
      instructionId: 'PKG-03',
      poId: 'PO-2026-7734',
      supplierId: 'SUP-01',
      acknowledgedBy: 'Arvind Subramanian',
      acknowledgedAt: DateTime.utc(2026, 11, 28, 14, 0),
      revisionAcknowledged: 'Rev 1.8',
      notes: 'Honeycomb dividers staged for flange lot.',
      syncStatus: SyncStatus.synced,
    ),
  ];

  static List<PackingInstructionsTableCompanion> packingInstructionCompanions() =>
      packingInstructions
          .map(
            (p) => PackingInstructionsTableCompanion.insert(
              id: p.id,
              code: p.code,
              materialId: p.materialId,
              title: p.title,
              revision: p.revision,
              effectiveDate: p.effectiveDate,
              stepsJson: jsonEncode(p.steps),
              requiredMaterialsJson: jsonEncode(p.requiredMaterials),
              handlingPrecautionsJson: jsonEncode(p.handlingPrecautions),
              stackingRestrictions: p.stackingRestrictions,
              transportRequirements: p.transportRequirements,
              documentRef: p.documentRef,
              photoCaption: p.photoCaption,
              isActive: Value(p.isActive),
              version: Value(p.version),
              updatedAt: p.updatedAt,
              syncStatus: Value(p.syncStatus.key),
            ),
          )
          .toList();

  static List<PurchaseOrdersTableCompanion> purchaseOrderCompanions() =>
      purchaseOrders
          .map(
            (po) => PurchaseOrdersTableCompanion.insert(
              id: po.id,
              poNumber: po.poNumber,
              supplierId: po.supplierId,
              facilityId: po.facilityId,
              facilityName: po.facilityName,
              materialId: po.materialId,
              orderedQuantity: po.orderedQuantity,
              unit: po.unit,
              requiredByDate: po.requiredByDate,
              issuedDate: po.issuedDate,
              packingInstructionId: po.packingInstructionId,
              status: Value(po.status.name),
              isUrgent: Value(po.isUrgent),
              version: Value(po.version),
              updatedAt: po.updatedAt,
              syncStatus: Value(po.syncStatus.key),
            ),
          )
          .toList();

  static List<PackingAcknowledgementsTableCompanion> acknowledgementCompanions() =>
      initialAcknowledgements
          .map(
            (a) => PackingAcknowledgementsTableCompanion.insert(
              id: a.id,
              eventId: a.eventId,
              instructionId: a.instructionId,
              poId: a.poId,
              supplierId: a.supplierId,
              acknowledgedBy: a.acknowledgedBy,
              acknowledgedAt: a.acknowledgedAt,
              revisionAcknowledged: a.revisionAcknowledged,
              notes: Value(a.notes),
              syncStatus: Value(a.syncStatus.key),
            ),
          )
          .toList();
}
