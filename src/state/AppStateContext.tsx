import React, { createContext, useContext, useMemo, useState } from 'react';
import {
  DEMO_USERS,
  INITIAL_ACKNOWLEDGEMENTS,
  INITIAL_AUDIT_EVENTS,
  INITIAL_INSPECTIONS,
  INITIAL_INVENTORY,
  INITIAL_MATERIALS,
  INITIAL_MOVEMENTS,
  INITIAL_NOTIFICATIONS,
  INITIAL_PACKING_INSTRUCTIONS,
  INITIAL_PURCHASE_ORDERS,
  INITIAL_SHIPMENTS,
  INITIAL_SUPPLIERS,
} from '../data/mockData';
import {
  computeInventoryAllocations,
  filterNotificationsForUser,
  getRolePermissions,
  validateInspectionSubmission,
  validateSupplierDispatchForm,
} from '../domain/rules';
import type {
  ActiveScreenId,
  AppNotification,
  AuditEvent,
  Inspection,
  InspectionChecklistItem,
  InspectionDecision,
  InventoryRecord,
  Material,
  PackingAcknowledgement,
  PackingInstruction,
  PurchaseOrder,
  RolePermissions,
  Shipment,
  StockMovement,
  Supplier,
  UserProfile,
  UserRole,
} from '../types/domain';

interface AppContextValue {
  currentUser: UserProfile;
  permissions: RolePermissions;
  activeScreen: ActiveScreenId;
  setActiveScreen: (screen: ActiveScreenId) => void;
  selectedEntityId: string | null;
  setSelectedEntityId: (id: string | null) => void;
  navigateTo: (screen: ActiveScreenId, entityId?: string | null) => void;
  switchRole: (role: UserRole, supplierId?: string) => void;

  suppliers: Supplier[];
  materials: Material[];
  purchaseOrders: PurchaseOrder[];
  shipments: Shipment[];
  packingInstructions: PackingInstruction[];
  acknowledgements: PackingAcknowledgement[];
  inspections: Inspection[];
  inventory: InventoryRecord[];
  movements: StockMovement[];
  notifications: AppNotification[];
  visibleNotifications: AppNotification[];
  unreadNotificationCount: number;
  auditEvents: AuditEvent[];

  bannerFeedback: { type: 'success' | 'error' | 'info'; message: string } | null;
  clearBannerFeedback: () => void;

  acknowledgePackingInstruction: (instructionId: string, poId: string) => void;
  submitSupplierDispatch: (
    poId: string,
    payload: {
      dispatchedQuantity: number;
      packageCount: number;
      carrierName: string;
      vehicleNumber: string;
      driverName: string;
      driverPhone: string;
      expectedDeliveryDate: string;
      documentName: string;
    }
  ) => { ok: boolean; errors: string[]; shipmentId?: string };
  recordShipmentArrival: (shipmentId: string, dockBay: string, podNote: string) => void;
  reportShipmentDelay: (shipmentId: string, reason: string, newEta: string) => void;
  submitQualityInspection: (
    inspectionId: string,
    payload: {
      receivedQuantity: number;
      acceptedQuantity: number;
      rejectedQuantity: number;
      packagingCondition: Inspection['packagingCondition'];
      physicalDamageObserved: boolean;
      specificationCompliant: boolean;
      decision: InspectionDecision;
      rejectionReason: string;
      checklist: InspectionChecklistItem[];
      photoNote?: string;
    }
  ) => { ok: boolean; errors: string[] };
  assignWarehousePutaway: (inventoryId: string, binLocation: string, operatorNote: string) => void;
  markNotificationRead: (id: string) => void;
  markAllNotificationsRead: () => void;
  resetDemoData: () => void;
}

const AppStateContext = createContext<AppContextValue | null>(null);

export function AppStateProvider({ children }: { children: React.ReactNode }) {
  const [currentUser, setCurrentUser] = useState<UserProfile>(DEMO_USERS[0]);
  const [activeScreen, setActiveScreen] = useState<ActiveScreenId>('home');
  const [selectedEntityId, setSelectedEntityId] = useState<string | null>(null);

  const [suppliers, setSuppliers] = useState<Supplier[]>(INITIAL_SUPPLIERS);
  const [materials, setMaterials] = useState<Material[]>(INITIAL_MATERIALS);
  const [purchaseOrders, setPurchaseOrders] = useState<PurchaseOrder[]>(INITIAL_PURCHASE_ORDERS);
  const [shipments, setShipments] = useState<Shipment[]>(INITIAL_SHIPMENTS);
  const [packingInstructions] = useState<PackingInstruction[]>(INITIAL_PACKING_INSTRUCTIONS);
  const [acknowledgements, setAcknowledgements] =
    useState<PackingAcknowledgement[]>(INITIAL_ACKNOWLEDGEMENTS);
  const [inspections, setInspections] = useState<Inspection[]>(INITIAL_INSPECTIONS);
  const [inventory, setInventory] = useState<InventoryRecord[]>(INITIAL_INVENTORY);
  const [movements, setMovements] = useState<StockMovement[]>(INITIAL_MOVEMENTS);
  const [notifications, setNotifications] = useState<AppNotification[]>(INITIAL_NOTIFICATIONS);
  const [auditEvents, setAuditEvents] = useState<AuditEvent[]>(INITIAL_AUDIT_EVENTS);

  const [bannerFeedback, setBannerFeedback] = useState<{
    type: 'success' | 'error' | 'info';
    message: string;
  } | null>(null);

  const permissions = useMemo(() => getRolePermissions(currentUser.role), [currentUser.role]);

  const visibleNotifications = useMemo(
    () => filterNotificationsForUser(notifications, currentUser.role, currentUser.supplierId),
    [notifications, currentUser.role, currentUser.supplierId]
  );

  const unreadNotificationCount = useMemo(
    () => visibleNotifications.filter((n) => !n.isRead).length,
    [visibleNotifications]
  );

  const navigateTo = (screen: ActiveScreenId, entityId: string | null = null) => {
    setSelectedEntityId(entityId);
    setActiveScreen(screen);
  };

  const pushAudit = (
    action: string,
    entityType: string,
    entityRef: string,
    details: string,
    actor = currentUser
  ) => {
    const evt: AuditEvent = {
      id: `AUD-${Date.now().toString().slice(-5)}`,
      timestamp: new Date().toISOString(),
      actorName: actor.name,
      actorRole: actor.role,
      action,
      entityType,
      entityRef,
      details,
    };
    setAuditEvents((prev) => [evt, ...prev]);
  };

  const pushNotification = (notif: Omit<AppNotification, 'id' | 'timestamp' | 'isRead'>) => {
    const entry: AppNotification = {
      ...notif,
      id: `NTF-${Date.now().toString().slice(-5)}`,
      timestamp: new Date().toISOString(),
      isRead: false,
    };
    setNotifications((prev) => [entry, ...prev]);
  };

  const switchRole = (role: UserRole, supplierId?: string) => {
    const baseUser = DEMO_USERS.find((u) => u.role === role) ?? DEMO_USERS[0];
    let nextUser = baseUser;
    if (role === 'supplier' && supplierId) {
      const sup = suppliers.find((s) => s.id === supplierId);
      if (sup) {
        nextUser = {
          ...baseUser,
          name: sup.contactName,
          facility: sup.companyName,
          supplierId: sup.id,
        };
      }
    }
    setCurrentUser(nextUser);
    setSelectedEntityId(null);
    setActiveScreen(role === 'supplier' ? 'supplier_home' : 'home');
    setBannerFeedback({
      type: 'info',
      message: `Switched demo session to ${nextUser.name} (${getRolePermissions(role).label}).`,
    });
  };

  const acknowledgePackingInstruction = (instructionId: string, poId: string) => {
    const instr = packingInstructions.find((p) => p.id === instructionId);
    const po = purchaseOrders.find((o) => o.id === poId);
    if (!instr || !po) return;

    const already = acknowledgements.some(
      (a) => a.instructionId === instructionId && a.poId === poId
    );
    if (!already) {
      const ack: PackingAcknowledgement = {
        id: `ACK-${Date.now().toString().slice(-4)}`,
        instructionId,
        poId,
        supplierId: po.supplierId,
        acknowledgedBy: currentUser.name,
        acknowledgedAt: new Date().toISOString(),
        versionAcknowledged: instr.version,
      };
      setAcknowledgements((prev) => [ack, ...prev]);
    }

    setPurchaseOrders((prev) =>
      prev.map((o) => (o.id === poId && o.status === 'Open' ? { ...o, status: 'Packing Acknowledged' } : o))
    );

    pushAudit(
      'ACKNOWLEDGE_PACKING',
      'PackingInstruction',
      `${instr.code} (${instr.version})`,
      `Supplier acknowledged packing instructions for ${po.poNumber}.`
    );

    pushNotification({
      title: `Packing Spec Acknowledged for ${po.poNumber}`,
      message: `${currentUser.facility} confirmed ${instr.code} (${instr.version}).`,
      category: 'Supplier Acknowledgement',
      severity: 'success',
      targetRoles: ['administrator', 'procurement_officer'],
      relatedScreen: 'packing',
      relatedEntityId: instr.id,
    });

    setBannerFeedback({
      type: 'success',
      message: `Packing instruction ${instr.code} (${instr.version}) acknowledged for ${po.poNumber}.`,
    });
  };

  const submitSupplierDispatch: AppContextValue['submitSupplierDispatch'] = (poId, payload) => {
    const po = purchaseOrders.find((o) => o.id === poId);
    if (!po) {
      return { ok: false, errors: ['Purchase order not found.'] };
    }
    const isPackingAcknowledged = acknowledgements.some(
      (a) => a.poId === po.id && a.instructionId === po.packingInstructionId
    );

    const validation = validateSupplierDispatchForm({
      isPackingAcknowledged,
      dispatchedQuantity: payload.dispatchedQuantity,
      orderedQuantity: po.orderedQuantity,
      packageCount: payload.packageCount,
      carrierName: payload.carrierName,
      vehicleNumber: payload.vehicleNumber,
      driverName: payload.driverName,
      driverPhone: payload.driverPhone,
      expectedDeliveryDate: payload.expectedDeliveryDate,
    });

    if (!validation.valid) {
      return { ok: false, errors: validation.errors };
    }

    const material = materials.find((m) => m.id === po.materialId);
    const nowIso = new Date().toISOString();
    const newShipmentId = `SHP-${Date.now().toString().slice(-4)}`;
    const newShipmentRef = `SHP-2026-${Math.floor(900 + Math.random() * 90)}`;

    const newShipment: Shipment = {
      id: newShipmentId,
      shipmentRef: newShipmentRef,
      poId: po.id,
      poNumber: po.poNumber,
      supplierId: po.supplierId,
      destinationFacility: po.facility,
      stage: 'Dispatched',
      dispatchDate: nowIso,
      expectedDeliveryDate: `${payload.expectedDeliveryDate}T14:00:00Z`,
      carrierName: payload.carrierName.trim(),
      vehicleNumber: payload.vehicleNumber.trim().toUpperCase(),
      driverName: payload.driverName.trim(),
      driverPhone: payload.driverPhone.trim(),
      isDelayed: false,
      documents: [
        payload.documentName.trim() || `ASN-${newShipmentRef}.pdf`,
        `E-WayBill-${newShipmentRef.split('-').pop() ?? '001'}.pdf`,
      ],
      items: [
        {
          id: `SI-${Date.now().toString().slice(-4)}`,
          shipmentId: newShipmentId,
          materialId: po.materialId,
          expectedQuantity: po.orderedQuantity,
          dispatchedQuantity: payload.dispatchedQuantity,
          acceptedQuantity: 0,
          rejectedQuantity: 0,
          unit: po.unit,
          packageCount: payload.packageCount,
          qrIdentifier: material?.qrIdentifier ?? `QR-${newShipmentRef}`,
        },
      ],
      stageHistory: [
        { stage: 'Draft', timestamp: nowIso, actor: currentUser.name, note: `Created from ${po.poNumber}` },
        { stage: 'Packing', timestamp: nowIso, actor: currentUser.name, note: `Packed in ${payload.packageCount} units` },
        { stage: 'Ready for Dispatch', timestamp: nowIso, actor: currentUser.name, note: 'QR & packing docs verified' },
        {
          stage: 'Dispatched',
          timestamp: nowIso,
          actor: currentUser.name,
          note: `Dispatched via ${payload.carrierName} (${payload.vehicleNumber.toUpperCase()})`,
        },
      ],
    };

    setShipments((prev) => [newShipment, ...prev]);
    setPurchaseOrders((prev) =>
      prev.map((o) => (o.id === po.id ? { ...o, status: 'Dispatched' } : o))
    );

    pushAudit(
      'SUBMIT_DISPATCH',
      'Shipment',
      newShipmentRef,
      `Dispatched ${payload.dispatchedQuantity} ${po.unit} against ${po.poNumber} via ${payload.vehicleNumber.toUpperCase()}.`
    );

    pushNotification({
      title: `New Dispatch: ${newShipmentRef}`,
      message: `${currentUser.facility} dispatched ${payload.dispatchedQuantity} ${po.unit} (${material?.name ?? po.materialId}) to ${po.facility}.`,
      category: 'Incoming Material',
      severity: 'info',
      targetRoles: ['administrator', 'warehouse_operator', 'procurement_officer'],
      relatedScreen: 'shipments',
      relatedEntityId: newShipmentId,
    });

    setBannerFeedback({
      type: 'success',
      message: `Shipment ${newShipmentRef} dispatched to ${po.facility}.`,
    });

    return { ok: true, errors: [], shipmentId: newShipmentId };
  };

  const recordShipmentArrival = (shipmentId: string, dockBay: string, podNote: string) => {
    const shipment = shipments.find((s) => s.id === shipmentId);
    if (!shipment) return;

    const nowIso = new Date().toISOString();
    const refSuffix = shipment.shipmentRef.split('-').pop() ?? '001';
    const podRef = `POD-2026-${refSuffix}`;

    setShipments((prev) =>
      prev.map((s) =>
        s.id === shipmentId
          ? {
              ...s,
              stage: 'Inspection Pending',
              actualArrivalDate: nowIso,
              dockBay,
              proofOfDeliveryRef: podRef,
              proofOfDeliveryNote: podNote.trim() || `Received intact at ${dockBay}.`,
              stageHistory: [
                ...s.stageHistory,
                {
                  stage: 'Arrived',
                  timestamp: nowIso,
                  actor: currentUser.name,
                  note: `Logged arrival at ${dockBay} (${podRef})`,
                },
                {
                  stage: 'Inspection Pending',
                  timestamp: nowIso,
                  actor: currentUser.name,
                  note: 'Handed over to Incoming QC Queue',
                },
              ],
            }
          : s
      )
    );

    const item = shipment.items[0];
    const newInspectionId = `INS-2026-${Math.floor(420 + Math.random() * 80)}`;
    const newInspection: Inspection = {
      id: newInspectionId,
      inspectionRef: newInspectionId,
      shipmentId: shipment.id,
      shipmentRef: shipment.shipmentRef,
      materialId: item?.materialId ?? 'MAT-101',
      supplierId: shipment.supplierId,
      expectedQuantity: item?.expectedQuantity ?? 0,
      receivedQuantity: item?.dispatchedQuantity ?? 0,
      acceptedQuantity: 0,
      rejectedQuantity: 0,
      packagingCondition: 'Unchecked',
      physicalDamageObserved: false,
      specificationCompliant: true,
      decision: 'Pending',
      rejectionReason: '',
      inspectorName: 'Ananya Deshmukh',
      createdAt: nowIso,
      checklist: [
        { id: 'CHK-01', label: 'Physical piece count matches ASN & PO manifest', mandatory: true, status: 'Unchecked', remarks: '' },
        { id: 'CHK-02', label: 'Packaging conforms to active SOP & protective seals intact', mandatory: true, status: 'Unchecked', remarks: '' },
        { id: 'CHK-03', label: 'Zero corrosion, impact dents, or machining damage', mandatory: true, status: 'Unchecked', remarks: '' },
        { id: 'CHK-04', label: 'Material test / dimensional certificate verified', mandatory: true, status: 'Unchecked', remarks: '' },
        { id: 'CHK-05', label: 'QR traceability placard legible on all packages', mandatory: false, status: 'Unchecked', remarks: '' },
      ],
    };

    setInspections((prev) => [newInspection, ...prev]);

    pushAudit(
      'RECORD_ARRIVAL',
      'Shipment',
      shipment.shipmentRef,
      `Recorded arrival at ${dockBay} (${podRef}) and queued ${newInspectionId}.`
    );

    pushNotification({
      title: `QC Inspection Required: ${shipment.shipmentRef}`,
      message: `${shipment.shipmentRef} arrived at ${dockBay} and is waiting in the Quality Inspection queue.`,
      category: 'Inspection Pending',
      severity: 'warning',
      targetRoles: ['administrator', 'quality_inspector'],
      relatedScreen: 'inspections',
      relatedEntityId: newInspectionId,
    });

    setBannerFeedback({
      type: 'success',
      message: `Arrival logged for ${shipment.shipmentRef} at ${dockBay}. Inspection ${newInspectionId} created.`,
    });
  };

  const reportShipmentDelay = (shipmentId: string, reason: string, newEta: string) => {
    const shipment = shipments.find((s) => s.id === shipmentId);
    if (!shipment) return;

    setShipments((prev) =>
      prev.map((s) =>
        s.id === shipmentId
          ? {
              ...s,
              isDelayed: true,
              delayReason: reason.trim(),
              expectedDeliveryDate: newEta ? `${newEta}T16:00:00Z` : s.expectedDeliveryDate,
              stageHistory: [
                ...s.stageHistory,
                {
                  stage: s.stage,
                  timestamp: new Date().toISOString(),
                  actor: currentUser.name,
                  note: `Delay reported: ${reason.trim()}`,
                },
              ],
            }
          : s
      )
    );

    pushAudit('REPORT_DELAY', 'Shipment', shipment.shipmentRef, reason.trim());

    pushNotification({
      title: `Transit Delay Alert: ${shipment.shipmentRef}`,
      message: `${reason.trim()} (Revised ETA: ${newEta || 'TBD'}).`,
      category: 'Delayed Shipment',
      severity: 'critical',
      targetRoles: ['administrator', 'warehouse_operator', 'procurement_officer'],
      relatedScreen: 'shipments',
      relatedEntityId: shipment.id,
    });

    setBannerFeedback({
      type: 'info',
      message: `Delay logged on ${shipment.shipmentRef} and stakeholders notified.`,
    });
  };

  const submitQualityInspection: AppContextValue['submitQualityInspection'] = (
    inspectionId,
    payload
  ) => {
    const insp = inspections.find((i) => i.id === inspectionId);
    if (!insp) return { ok: false, errors: ['Inspection record not found.'] };

    const validation = validateInspectionSubmission({
      checklist: payload.checklist,
      packagingCondition: payload.packagingCondition,
      decision: payload.decision,
      expectedQuantity: insp.expectedQuantity,
      receivedQuantity: payload.receivedQuantity,
      acceptedQuantity: payload.acceptedQuantity,
      rejectedQuantity: payload.rejectedQuantity,
      rejectionReason: payload.rejectionReason,
    });

    if (!validation.valid) {
      return { ok: false, errors: validation.errors };
    }

    const nowIso = new Date().toISOString();
    const shipment = shipments.find((s) => s.id === insp.shipmentId);
    const material = materials.find((m) => m.id === insp.materialId);

    setInspections((prev) =>
      prev.map((i) =>
        i.id === inspectionId
          ? {
              ...i,
              receivedQuantity: payload.receivedQuantity,
              acceptedQuantity: payload.acceptedQuantity,
              rejectedQuantity: payload.rejectedQuantity,
              packagingCondition: payload.packagingCondition,
              physicalDamageObserved: payload.physicalDamageObserved,
              specificationCompliant: payload.specificationCompliant,
              decision: payload.decision,
              rejectionReason: payload.rejectionReason.trim(),
              inspectorName: currentUser.name,
              inspectedAt: nowIso,
              checklist: payload.checklist,
              photoAttachmentCaption: payload.photoNote || i.photoAttachmentCaption,
            }
          : i
      )
    );

    if (shipment) {
      const nextStage =
        payload.decision === 'Accepted'
          ? 'Accepted'
          : payload.decision === 'Partially Accepted'
          ? 'Partially Accepted'
          : 'Rejected';

      setShipments((prev) =>
        prev.map((s) =>
          s.id === shipment.id
            ? {
                ...s,
                stage: nextStage,
                items: s.items.map((it) =>
                  it.materialId === insp.materialId
                    ? {
                        ...it,
                        acceptedQuantity: payload.acceptedQuantity,
                        rejectedQuantity: payload.rejectedQuantity,
                      }
                    : it
                ),
                stageHistory: [
                  ...s.stageHistory,
                  {
                    stage: nextStage,
                    timestamp: nowIso,
                    actor: currentUser.name,
                    note: `${payload.decision}: ${payload.acceptedQuantity} accepted, ${payload.rejectedQuantity} rejected.${
                      payload.rejectionReason ? ` Reason: ${payload.rejectionReason}` : ''
                    }`,
                  },
                ],
              }
            : s
        )
      );
    }

    const allocations = computeInventoryAllocations({
      decision: payload.decision,
      acceptedQuantity: payload.acceptedQuantity,
      rejectedQuantity: payload.rejectedQuantity,
    });

    const newInvRecords: InventoryRecord[] = allocations.map((alloc, idx) => ({
      id: `INV-${Date.now().toString().slice(-4)}-${idx}`,
      materialId: insp.materialId,
      shipmentId: insp.shipmentId,
      shipmentRef: insp.shipmentRef,
      facility: shipment?.destinationFacility ?? 'Ennore Receiving Hub (Plant 1)',
      storageLocation:
        alloc.status === 'quarantined'
          ? 'QUARANTINE-ZONE-Q1'
          : 'Unassigned — Staging Bay',
      quantity: alloc.quantity,
      unit: material?.unitOfMeasurement ?? 'PCS',
      status: alloc.status,
      discrepancyNote:
        alloc.status === 'quarantined'
          ? payload.rejectionReason.trim()
          : payload.rejectedQuantity > 0
          ? `${payload.rejectedQuantity} units isolated in Quarantine.`
          : undefined,
      updatedAt: nowIso,
    }));

    if (newInvRecords.length > 0) {
      setInventory((prev) => [...newInvRecords, ...prev]);
    }

    const quarantineAlloc = allocations.find((a) => a.status === 'quarantined');
    if (quarantineAlloc) {
      setMovements((prev) => [
        {
          id: `MOV-${Date.now().toString().slice(-4)}`,
          materialId: insp.materialId,
          shipmentRef: insp.shipmentRef,
          fromLocation: shipment?.dockBay ?? 'QC-HOLD-BAY',
          toLocation: 'QUARANTINE-ZONE-Q1',
          quantity: quarantineAlloc.quantity,
          unit: material?.unitOfMeasurement ?? 'PCS',
          movementType: 'Quarantine',
          performedBy: currentUser.name,
          timestamp: nowIso,
          note: payload.rejectionReason.trim(),
        },
        ...prev,
      ]);
    }

    if (material) {
      setMaterials((prev) =>
        prev.map((m) =>
          m.id === material.id
            ? {
                ...m,
                history: [
                  {
                    id: `MH-${Date.now().toString().slice(-4)}`,
                    timestamp: nowIso,
                    event: `QC ${payload.decision} (${payload.acceptedQuantity} accepted / ${payload.rejectedQuantity} rejected)`,
                    actor: currentUser.name,
                    referenceId: insp.inspectionRef,
                  },
                  ...m.history,
                ],
              }
            : m
        )
      );
    }

    pushAudit(
      'SUBMIT_INSPECTION',
      'Inspection',
      insp.inspectionRef,
      `${payload.decision} for ${insp.shipmentRef}: ${payload.acceptedQuantity} accepted, ${payload.rejectedQuantity} rejected.`
    );

    if (payload.decision === 'Accepted' || payload.decision === 'Partially Accepted') {
      pushNotification({
        title: `Ready for Warehouse Putaway: ${insp.shipmentRef}`,
        message: `${payload.acceptedQuantity} ${material?.unitOfMeasurement ?? 'PCS'} of ${material?.name ?? insp.materialId} cleared QC and await bin assignment.`,
        category: 'Incoming Material',
        severity: 'success',
        targetRoles: ['administrator', 'warehouse_operator'],
        relatedScreen: 'warehouse',
      });
    }

    if (payload.decision === 'Rejected' || payload.decision === 'Partially Accepted') {
      pushNotification({
        title: `Material ${payload.decision}: ${insp.shipmentRef}`,
        message: `${payload.rejectedQuantity} ${material?.unitOfMeasurement ?? 'PCS'} moved to Quarantine. Reason: ${payload.rejectionReason.trim()}`,
        category: 'Rejected Material',
        severity: 'critical',
        targetRoles: ['administrator', 'procurement_officer', 'supplier'],
        supplierId: insp.supplierId,
        relatedScreen: 'inspections',
        relatedEntityId: insp.id,
      });
    }

    setBannerFeedback({
      type: 'success',
      message: `Inspection ${insp.inspectionRef} finalized as ${payload.decision}.`,
    });

    return { ok: true, errors: [] };
  };

  const assignWarehousePutaway = (
    inventoryId: string,
    binLocation: string,
    operatorNote: string
  ) => {
    const rec = inventory.find((r) => r.id === inventoryId);
    if (!rec || rec.status !== 'pending_putaway') return;

    const nowIso = new Date().toISOString();
    const material = materials.find((m) => m.id === rec.materialId);

    setInventory((prev) =>
      prev.map((r) =>
        r.id === inventoryId
          ? {
              ...r,
              status: 'available',
              storageLocation: binLocation,
              updatedAt: nowIso,
            }
          : r
      )
    );

    setShipments((prev) =>
      prev.map((s) =>
        s.id === rec.shipmentId && (s.stage === 'Accepted' || s.stage === 'Partially Accepted')
          ? {
              ...s,
              stage: 'Closed',
              stageHistory: [
                ...s.stageHistory,
                {
                  stage: 'Closed',
                  timestamp: nowIso,
                  actor: currentUser.name,
                  note: `Putaway completed to ${binLocation}`,
                },
              ],
            }
          : s
      )
    );

    setMovements((prev) => [
      {
        id: `MOV-${Date.now().toString().slice(-4)}`,
        materialId: rec.materialId,
        shipmentRef: rec.shipmentRef,
        fromLocation: rec.storageLocation,
        toLocation: binLocation,
        quantity: rec.quantity,
        unit: rec.unit,
        movementType: 'Putaway',
        performedBy: currentUser.name,
        timestamp: nowIso,
        note: operatorNote.trim() || `Assigned verified stock to ${binLocation}.`,
      },
      ...prev,
    ]);

    if (material) {
      setMaterials((prev) =>
        prev.map((m) =>
          m.id === material.id
            ? {
                ...m,
                defaultStorageLocation: binLocation,
                history: [
                  {
                    id: `MH-${Date.now().toString().slice(-4)}`,
                    timestamp: nowIso,
                    event: `Putaway completed (${rec.quantity} ${rec.unit} to ${binLocation})`,
                    actor: currentUser.name,
                    referenceId: rec.shipmentRef,
                  },
                  ...m.history,
                ],
              }
            : m
        )
      );
    }

    pushAudit(
      'ASSIGN_PUTAWAY',
      'Inventory',
      rec.shipmentRef,
      `Assigned ${rec.quantity} ${rec.unit} to ${binLocation}.`
    );

    setBannerFeedback({
      type: 'success',
      message: `Putaway confirmed: ${rec.quantity} ${rec.unit} stored in ${binLocation}.`,
    });
  };

  const markNotificationRead = (id: string) => {
    setNotifications((prev) => prev.map((n) => (n.id === id ? { ...n, isRead: true } : n)));
  };

  const markAllNotificationsRead = () => {
    setNotifications((prev) =>
      prev.map((n) => (n.targetRoles.includes(currentUser.role) ? { ...n, isRead: true } : n))
    );
  };

  const resetDemoData = () => {
    setSuppliers(INITIAL_SUPPLIERS);
    setMaterials(INITIAL_MATERIALS);
    setPurchaseOrders(INITIAL_PURCHASE_ORDERS);
    setShipments(INITIAL_SHIPMENTS);
    setAcknowledgements(INITIAL_ACKNOWLEDGEMENTS);
    setInspections(INITIAL_INSPECTIONS);
    setInventory(INITIAL_INVENTORY);
    setMovements(INITIAL_MOVEMENTS);
    setNotifications(INITIAL_NOTIFICATIONS);
    setAuditEvents(INITIAL_AUDIT_EVENTS);
    setBannerFeedback({
      type: 'info',
      message: 'Prototype dataset reset to initial demonstration state.',
    });
  };

  return (
    <AppStateContext.Provider
      value={{
        currentUser,
        permissions,
        activeScreen,
        setActiveScreen,
        selectedEntityId,
        setSelectedEntityId,
        navigateTo,
        switchRole,
        suppliers,
        materials,
        purchaseOrders,
        shipments,
        packingInstructions,
        acknowledgements,
        inspections,
        inventory,
        movements,
        notifications,
        visibleNotifications,
        unreadNotificationCount,
        auditEvents,
        bannerFeedback,
        clearBannerFeedback: () => setBannerFeedback(null),
        acknowledgePackingInstruction,
        submitSupplierDispatch,
        recordShipmentArrival,
        reportShipmentDelay,
        submitQualityInspection,
        assignWarehousePutaway,
        markNotificationRead,
        markAllNotificationsRead,
        resetDemoData,
      }}
    >
      {children}
    </AppStateContext.Provider>
  );
}

export function useAppState(): AppContextValue {
  const ctx = useContext(AppStateContext);
  if (!ctx) throw new Error('useAppState must be used inside AppStateProvider');
  return ctx;
}
