export type UserRole =
  | 'administrator'
  | 'warehouse_operator'
  | 'quality_inspector'
  | 'procurement_officer'
  | 'supplier';

export type EmployeeModuleId =
  | 'home'
  | 'shipments'
  | 'scan'
  | 'inspections'
  | 'more'
  | 'materials'
  | 'suppliers'
  | 'packing'
  | 'warehouse'
  | 'reports'
  | 'notifications'
  | 'settings';

export type SupplierModuleId =
  | 'supplier_home'
  | 'supplier_orders'
  | 'supplier_shipments'
  | 'supplier_instructions'
  | 'supplier_profile';

export type ActiveScreenId = EmployeeModuleId | SupplierModuleId;

export type ShipmentStage =
  | 'Draft'
  | 'Packing'
  | 'Ready for Dispatch'
  | 'Dispatched'
  | 'In Transit'
  | 'Arrived'
  | 'Inspection Pending'
  | 'Partially Accepted'
  | 'Accepted'
  | 'Rejected'
  | 'Closed';

export type InspectionDecision = 'Pending' | 'Accepted' | 'Partially Accepted' | 'Rejected';

export type InventoryStatus = 'available' | 'pending_putaway' | 'quarantined';

export interface UserProfile {
  id: string;
  name: string;
  role: UserRole;
  title: string;
  facility: string;
  employeeCode: string;
  supplierId?: string;
}

export interface Supplier {
  id: string;
  code: string;
  companyName: string;
  contactName: string;
  contactEmail: string;
  contactPhone: string;
  city: string;
  state: string;
  categories: string[];
  status: 'Active' | 'Inactive';
  onTimeRatePercent: number;
  qualityAcceptancePercent: number;
  totalDeliveries: number;
}

export interface MaterialHistoryEntry {
  id: string;
  timestamp: string;
  event: string;
  actor: string;
  referenceId: string;
}

export interface Material {
  id: string;
  materialCode: string;
  name: string;
  category: 'Powertrain' | 'Drivetrain' | 'Chassis' | 'Braking' | 'Fasteners & Seals';
  description: string;
  specifications: string;
  unitOfMeasurement: 'PCS' | 'SETS' | 'KG' | 'BOXES';
  supplierId: string;
  expectedQuantity: number;
  qrIdentifier: string;
  packingInstructionId: string;
  defaultStorageLocation: string;
  history: MaterialHistoryEntry[];
}

export interface PurchaseOrder {
  id: string;
  poNumber: string;
  supplierId: string;
  facility: string;
  materialId: string;
  orderedQuantity: number;
  unit: string;
  requiredByDate: string;
  issuedDate: string;
  packingInstructionId: string;
  status: 'Open' | 'Packing Acknowledged' | 'Dispatched' | 'Fulfilled';
  priority: 'Standard' | 'Urgent';
}

export interface ShipmentItem {
  id: string;
  shipmentId: string;
  materialId: string;
  expectedQuantity: number;
  dispatchedQuantity: number;
  acceptedQuantity: number;
  rejectedQuantity: number;
  unit: string;
  packageCount: number;
  qrIdentifier: string;
}

export interface ShipmentStageEvent {
  stage: ShipmentStage;
  timestamp: string;
  actor: string;
  note: string;
}

export interface Shipment {
  id: string;
  shipmentRef: string;
  poId: string;
  poNumber: string;
  supplierId: string;
  destinationFacility: string;
  stage: ShipmentStage;
  dispatchDate: string;
  expectedDeliveryDate: string;
  actualArrivalDate?: string;
  carrierName: string;
  vehicleNumber: string;
  driverName: string;
  driverPhone: string;
  dockBay?: string;
  proofOfDeliveryRef?: string;
  proofOfDeliveryNote?: string;
  isDelayed: boolean;
  delayReason?: string;
  stageHistory: ShipmentStageEvent[];
  items: ShipmentItem[];
  documents: string[];
}

export interface PackingInstruction {
  id: string;
  code: string;
  materialId: string;
  title: string;
  version: string;
  effectiveDate: string;
  steps: string[];
  requiredMaterials: string[];
  handlingPrecautions: string[];
  stackingRestrictions: string;
  transportRequirements: string;
  photoUrl: string;
  photoCaption: string;
  documentRef: string;
}

export interface PackingAcknowledgement {
  id: string;
  instructionId: string;
  poId: string;
  supplierId: string;
  acknowledgedBy: string;
  acknowledgedAt: string;
  versionAcknowledged: string;
}

export interface InspectionChecklistItem {
  id: string;
  label: string;
  mandatory: boolean;
  status: 'Unchecked' | 'Pass' | 'Fail';
  remarks: string;
}

export interface Inspection {
  id: string;
  inspectionRef: string;
  shipmentId: string;
  shipmentRef: string;
  materialId: string;
  supplierId: string;
  expectedQuantity: number;
  receivedQuantity: number;
  acceptedQuantity: number;
  rejectedQuantity: number;
  packagingCondition: 'Intact' | 'Minor Wear' | 'Damaged' | 'Unchecked';
  physicalDamageObserved: boolean;
  specificationCompliant: boolean;
  decision: InspectionDecision;
  rejectionReason: string;
  inspectorName: string;
  inspectedAt?: string;
  createdAt: string;
  photoAttachmentRef?: string;
  photoAttachmentCaption?: string;
  checklist: InspectionChecklistItem[];
}

export interface InventoryRecord {
  id: string;
  materialId: string;
  shipmentId: string;
  shipmentRef: string;
  facility: string;
  storageLocation: string;
  quantity: number;
  unit: string;
  status: InventoryStatus;
  discrepancyNote?: string;
  updatedAt: string;
}

export interface StockMovement {
  id: string;
  materialId: string;
  shipmentRef: string;
  fromLocation: string;
  toLocation: string;
  quantity: number;
  unit: string;
  movementType: 'Receiving' | 'Putaway' | 'Quarantine' | 'Issue';
  performedBy: string;
  timestamp: string;
  note: string;
}

export interface AppNotification {
  id: string;
  title: string;
  message: string;
  category:
    | 'Delayed Shipment'
    | 'Incoming Material'
    | 'Inspection Pending'
    | 'Rejected Material'
    | 'Supplier Acknowledgement'
    | 'Approval Request';
  severity: 'info' | 'warning' | 'critical' | 'success';
  timestamp: string;
  isRead: boolean;
  targetRoles: UserRole[];
  supplierId?: string;
  relatedScreen: ActiveScreenId;
  relatedEntityId?: string;
}

export interface AuditEvent {
  id: string;
  timestamp: string;
  actorName: string;
  actorRole: UserRole;
  action: string;
  entityType: string;
  entityRef: string;
  details: string;
}

export interface RolePermissions {
  role: UserRole;
  label: string;
  description: string;
  allowedModules: EmployeeModuleId[];
  canRecordArrival: boolean;
  canReportDelay: boolean;
  canSubmitInspection: boolean;
  canAssignPutaway: boolean;
  canApproveAdjustments: boolean;
  canViewReports: boolean;
  canManageSuppliers: boolean;
}
