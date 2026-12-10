import type {
  AppNotification,
  EmployeeModuleId,
  Inspection,
  InspectionChecklistItem,
  InspectionDecision,
  InventoryStatus,
  Material,
  RolePermissions,
  Shipment,
  ShipmentStage,
  Supplier,
  UserRole,
} from '../types/domain';

export const SHIPMENT_STAGE_ORDER: ShipmentStage[] = [
  'Draft',
  'Packing',
  'Ready for Dispatch',
  'Dispatched',
  'In Transit',
  'Arrived',
  'Inspection Pending',
  'Partially Accepted',
  'Accepted',
  'Rejected',
  'Closed',
];

export function getRolePermissions(role: UserRole): RolePermissions {
  switch (role) {
    case 'administrator':
      return {
        role,
        label: 'Administrator',
        description: 'Full plant oversight across receiving, QA, warehouse, suppliers, and analytics.',
        allowedModules: [
          'home',
          'shipments',
          'scan',
          'inspections',
          'more',
          'materials',
          'suppliers',
          'packing',
          'warehouse',
          'reports',
          'notifications',
          'settings',
        ],
        canRecordArrival: true,
        canReportDelay: true,
        canSubmitInspection: true,
        canAssignPutaway: true,
        canApproveAdjustments: true,
        canViewReports: true,
        canManageSuppliers: true,
      };
    case 'warehouse_operator':
      return {
        role,
        label: 'Warehouse Operator',
        description: 'Receiving bay intake, arrival logging, QR verification, and bin putaway.',
        allowedModules: [
          'home',
          'shipments',
          'scan',
          'inspections',
          'more',
          'materials',
          'packing',
          'warehouse',
          'notifications',
          'settings',
        ],
        canRecordArrival: true,
        canReportDelay: true,
        canSubmitInspection: false,
        canAssignPutaway: true,
        canApproveAdjustments: false,
        canViewReports: false,
        canManageSuppliers: false,
      };
    case 'quality_inspector':
      return {
        role,
        label: 'Quality Inspector',
        description: 'Incoming QC queue, mandatory specification checks, acceptance and quarantine.',
        allowedModules: [
          'home',
          'shipments',
          'scan',
          'inspections',
          'more',
          'materials',
          'packing',
          'warehouse',
          'reports',
          'notifications',
          'settings',
        ],
        canRecordArrival: false,
        canReportDelay: false,
        canSubmitInspection: true,
        canAssignPutaway: false,
        canApproveAdjustments: false,
        canViewReports: true,
        canManageSuppliers: false,
      };
    case 'procurement_officer':
      return {
        role,
        label: 'Procurement Officer',
        description: 'Supplier performance monitoring, PO fulfillment, delay escalation, and analytics.',
        allowedModules: [
          'home',
          'shipments',
          'scan',
          'inspections',
          'more',
          'materials',
          'suppliers',
          'packing',
          'reports',
          'notifications',
          'settings',
        ],
        canRecordArrival: false,
        canReportDelay: true,
        canSubmitInspection: false,
        canAssignPutaway: false,
        canApproveAdjustments: true,
        canViewReports: true,
        canManageSuppliers: true,
      };
    case 'supplier':
      return {
        role,
        label: 'Supplier',
        description: 'External supplier portal scoped strictly to assigned POs, packing rules, and dispatches.',
        allowedModules: [],
        canRecordArrival: false,
        canReportDelay: true,
        canSubmitInspection: false,
        canAssignPutaway: false,
        canApproveAdjustments: false,
        canViewReports: false,
        canManageSuppliers: false,
      };
  }
}

export function isModuleAllowedForRole(role: UserRole, moduleId: EmployeeModuleId): boolean {
  return getRolePermissions(role).allowedModules.includes(moduleId);
}

const VALID_STAGE_TRANSITIONS: Record<ShipmentStage, ShipmentStage[]> = {
  Draft: ['Packing', 'Ready for Dispatch'],
  Packing: ['Ready for Dispatch', 'Dispatched'],
  'Ready for Dispatch': ['Dispatched'],
  Dispatched: ['In Transit', 'Arrived'],
  'In Transit': ['Arrived'],
  Arrived: ['Inspection Pending'],
  'Inspection Pending': ['Accepted', 'Partially Accepted', 'Rejected'],
  'Partially Accepted': ['Closed'],
  Accepted: ['Closed'],
  Rejected: ['Closed'],
  Closed: [],
};

export function canTransitionShipmentStage(from: ShipmentStage, to: ShipmentStage): boolean {
  return VALID_STAGE_TRANSITIONS[from]?.includes(to) ?? false;
}

export interface InspectionValidationResult {
  valid: boolean;
  errors: string[];
}

export function validateInspectionSubmission(params: {
  checklist: InspectionChecklistItem[];
  packagingCondition: Inspection['packagingCondition'];
  decision: InspectionDecision;
  expectedQuantity: number;
  receivedQuantity: number;
  acceptedQuantity: number;
  rejectedQuantity: number;
  rejectionReason: string;
}): InspectionValidationResult {
  const errors: string[] = [];

  if (params.decision === 'Pending') {
    errors.push('Select an inspection decision (Accepted, Partially Accepted, or Rejected).');
  }

  if (params.packagingCondition === 'Unchecked') {
    errors.push('Record packaging condition before submitting inspection.');
  }

  const incompleteMandatory = params.checklist.filter(
    (item) => item.mandatory && item.status === 'Unchecked'
  );
  if (incompleteMandatory.length > 0) {
    errors.push(
      `Complete all mandatory checklist checks (${incompleteMandatory.length} remaining).`
    );
  }

  if (params.receivedQuantity < 0 || params.acceptedQuantity < 0 || params.rejectedQuantity < 0) {
    errors.push('Quantities cannot be negative.');
  }

  if (params.acceptedQuantity + params.rejectedQuantity !== params.receivedQuantity) {
    errors.push(
      `Accepted (${params.acceptedQuantity}) + Rejected (${params.rejectedQuantity}) must equal Received Quantity (${params.receivedQuantity}).`
    );
  }

  if (params.decision === 'Accepted') {
    const failedMandatory = params.checklist.some(
      (item) => item.mandatory && item.status === 'Fail'
    );
    if (failedMandatory) {
      errors.push('Cannot mark full Acceptance while a mandatory check is set to Fail.');
    }
    if (params.rejectedQuantity > 0) {
      errors.push('Full Acceptance requires rejected quantity to be 0.');
    }
    if (params.acceptedQuantity <= 0) {
      errors.push('Accepted quantity must be greater than 0.');
    }
  }

  if (params.decision === 'Partially Accepted') {
    if (params.acceptedQuantity <= 0 || params.rejectedQuantity <= 0) {
      errors.push('Partial Acceptance requires both accepted and rejected quantities > 0.');
    }
    if (!params.rejectionReason.trim()) {
      errors.push('Provide a discrepancy or rejection reason for Partial Acceptance.');
    }
  }

  if (params.decision === 'Rejected') {
    if (params.acceptedQuantity !== 0) {
      errors.push('Rejected shipments must have 0 accepted quantity.');
    }
    if (params.rejectedQuantity <= 0) {
      errors.push('Rejected quantity must be greater than 0.');
    }
    if (!params.rejectionReason.trim()) {
      errors.push('Rejection reason is mandatory when rejecting a shipment.');
    }
  }

  return {
    valid: errors.length === 0,
    errors,
  };
}

export interface SupplierDispatchValidationInput {
  isPackingAcknowledged: boolean;
  dispatchedQuantity: number;
  orderedQuantity: number;
  packageCount: number;
  carrierName: string;
  vehicleNumber: string;
  driverName: string;
  driverPhone: string;
  expectedDeliveryDate: string;
}

export function validateSupplierDispatchForm(
  input: SupplierDispatchValidationInput
): InspectionValidationResult {
  const errors: string[] = [];

  if (!input.isPackingAcknowledged) {
    errors.push('Acknowledge the active packing instructions before submitting dispatch.');
  }
  if (!Number.isFinite(input.dispatchedQuantity) || input.dispatchedQuantity <= 0) {
    errors.push('Dispatched quantity must be greater than 0.');
  }
  if (input.dispatchedQuantity > input.orderedQuantity * 1.1) {
    errors.push('Dispatched quantity cannot exceed ordered quantity by more than 10%.');
  }
  if (!Number.isFinite(input.packageCount) || input.packageCount <= 0) {
    errors.push('Package or pallet count must be at least 1.');
  }
  if (!input.carrierName.trim()) {
    errors.push('Transporter / carrier name is required.');
  }
  if (!input.vehicleNumber.trim() || input.vehicleNumber.trim().length < 5) {
    errors.push('Valid vehicle registration number is required.');
  }
  if (!input.driverName.trim()) {
    errors.push('Driver full name is required.');
  }
  if (!input.driverPhone.trim() || input.driverPhone.trim().length < 8) {
    errors.push('Valid driver contact number is required.');
  }
  if (!input.expectedDeliveryDate.trim()) {
    errors.push('Expected delivery date is required.');
  }

  return {
    valid: errors.length === 0,
    errors,
  };
}

export interface InventoryAllocation {
  status: InventoryStatus;
  quantity: number;
  isAvailableStock: boolean;
}

export function computeInventoryAllocations(params: {
  decision: InspectionDecision;
  acceptedQuantity: number;
  rejectedQuantity: number;
}): InventoryAllocation[] {
  const allocations: InventoryAllocation[] = [];

  if (
    (params.decision === 'Accepted' || params.decision === 'Partially Accepted') &&
    params.acceptedQuantity > 0
  ) {
    allocations.push({
      status: 'pending_putaway',
      quantity: params.acceptedQuantity,
      isAvailableStock: false,
    });
  }

  if (
    (params.decision === 'Rejected' || params.decision === 'Partially Accepted') &&
    params.rejectedQuantity > 0
  ) {
    allocations.push({
      status: 'quarantined',
      quantity: params.rejectedQuantity,
      isAvailableStock: false,
    });
  }

  return allocations;
}

export interface DashboardSummary {
  incomingCount: number;
  inTransitCount: number;
  awaitingInspectionCount: number;
  acceptedCount: number;
  rejectedCount: number;
  delayedCount: number;
  pendingPutawayCount: number;
}

export function computeDashboardSummary(
  shipments: Shipment[],
  inspections: Inspection[],
  pendingPutawayRecordsCount: number
): DashboardSummary {
  return {
    incomingCount: shipments.filter((s) =>
      ['Dispatched', 'In Transit', 'Arrived'].includes(s.stage)
    ).length,
    inTransitCount: shipments.filter((s) => s.stage === 'In Transit' || s.stage === 'Dispatched')
      .length,
    awaitingInspectionCount: inspections.filter((i) => i.decision === 'Pending').length,
    acceptedCount: shipments.filter(
      (s) => s.stage === 'Accepted' || s.stage === 'Partially Accepted' || s.stage === 'Closed'
    ).length,
    rejectedCount: shipments.filter((s) => s.stage === 'Rejected').length,
    delayedCount: shipments.filter((s) => s.isDelayed && s.stage !== 'Closed').length,
    pendingPutawayCount: pendingPutawayRecordsCount,
  };
}

export function filterShipments(
  shipments: Shipment[],
  options: {
    query?: string;
    stage?: ShipmentStage | 'ALL';
    onlyDelayed?: boolean;
    supplierId?: string;
  }
): Shipment[] {
  const q = (options.query ?? '').trim().toLowerCase();
  return shipments.filter((shipment) => {
    if (options.supplierId && shipment.supplierId !== options.supplierId) return false;
    if (options.stage && options.stage !== 'ALL' && shipment.stage !== options.stage) return false;
    if (options.onlyDelayed && !shipment.isDelayed) return false;
    if (!q) return true;
    return (
      shipment.shipmentRef.toLowerCase().includes(q) ||
      shipment.poNumber.toLowerCase().includes(q) ||
      shipment.destinationFacility.toLowerCase().includes(q) ||
      shipment.carrierName.toLowerCase().includes(q) ||
      shipment.vehicleNumber.toLowerCase().includes(q)
    );
  });
}

export function filterMaterials(
  materials: Material[],
  options: {
    query?: string;
    category?: Material['category'] | 'ALL';
    sortBy?: 'code' | 'name' | 'quantity';
  }
): Material[] {
  const q = (options.query ?? '').trim().toLowerCase();
  const filtered = materials.filter((mat) => {
    if (options.category && options.category !== 'ALL' && mat.category !== options.category) {
      return false;
    }
    if (!q) return true;
    return (
      mat.materialCode.toLowerCase().includes(q) ||
      mat.name.toLowerCase().includes(q) ||
      mat.qrIdentifier.toLowerCase().includes(q) ||
      mat.defaultStorageLocation.toLowerCase().includes(q)
    );
  });

  const sortBy = options.sortBy ?? 'code';
  return [...filtered].sort((a, b) => {
    if (sortBy === 'name') return a.name.localeCompare(b.name);
    if (sortBy === 'quantity') return b.expectedQuantity - a.expectedQuantity;
    return a.materialCode.localeCompare(b.materialCode);
  });
}

export function filterNotificationsForUser(
  notifications: AppNotification[],
  role: UserRole,
  supplierId?: string
): AppNotification[] {
  return notifications.filter((n) => {
    if (!n.targetRoles.includes(role)) return false;
    if (role === 'supplier' && supplierId && n.supplierId && n.supplierId !== supplierId) {
      return false;
    }
    return true;
  });
}

export function computeAnalyticsMetrics(
  shipments: Shipment[],
  inspections: Inspection[],
  suppliers: Supplier[]
) {
  const totalShipments = shipments.length || 1;
  const onTimeShipments = shipments.filter((s) => !s.isDelayed).length;
  const onTimeRate = Math.round((onTimeShipments / totalShipments) * 100);

  const completedInspections = inspections.filter((i) => i.decision !== 'Pending');
  const totalInspectedUnits = completedInspections.reduce(
    (sum, i) => sum + i.receivedQuantity,
    0
  );
  const totalRejectedUnits = completedInspections.reduce(
    (sum, i) => sum + i.rejectedQuantity,
    0
  );
  const rejectionRate =
    totalInspectedUnits > 0
      ? Number(((totalRejectedUnits / totalInspectedUnits) * 100).toFixed(1))
      : 0;

  const discrepancyCount = completedInspections.filter(
    (i) => i.expectedQuantity !== i.receivedQuantity || i.rejectedQuantity > 0
  ).length;

  const delayedCount = shipments.filter((s) => s.isDelayed).length;

  const activeSuppliers = suppliers.filter((s) => s.status === 'Active');

  return {
    onTimeRate,
    rejectionRate,
    avgInspectionTurnaroundHrs: 3.4,
    delayedCount,
    discrepancyCount,
    totalCompletedInspections: completedInspections.length,
    activeSupplierCount: activeSuppliers.length,
  };
}
