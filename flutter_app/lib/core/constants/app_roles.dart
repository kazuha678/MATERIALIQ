enum UserRole {
  administrator('administrator'),
  warehouseOperator('warehouse_operator'),
  qualityInspector('quality_inspector'),
  procurementOfficer('procurement_officer'),
  supplier('supplier');

  const UserRole(this.storageKey);
  final String storageKey;

  static UserRole fromKey(String key) {
    return UserRole.values.firstWhere(
      (r) => r.storageKey == key,
      orElse: () => UserRole.warehouseOperator,
    );
  }
}

enum EmployeeModuleId {
  home,
  shipments,
  scan,
  inspections,
  more,
  materials,
  suppliers,
  packing,
  warehouse,
  reports,
  notifications,
  settings,
}

enum SupplierModuleId {
  supplierHome,
  supplierOrders,
  supplierShipments,
  supplierInstructions,
  supplierProfile,
}

class RolePermissions {
  const RolePermissions({
    required this.role,
    required this.label,
    required this.description,
    required this.allowedModules,
    required this.canRecordArrival,
    required this.canReportDelay,
    required this.canSubmitInspection,
    required this.canAssignPutaway,
    required this.canApproveAdjustments,
    required this.canViewReports,
    required this.canManageSuppliers,
    required this.canViewInternalWarehouse,
    required this.canViewInternalAudit,
    required this.canViewInternalQuarantine,
    required this.canAcknowledgePacking,
    required this.canSubmitSupplierDispatch,
  });

  final UserRole role;
  final String label;
  final String description;
  final Set<EmployeeModuleId> allowedModules;
  final bool canRecordArrival;
  final bool canReportDelay;
  final bool canSubmitInspection;
  final bool canAssignPutaway;
  final bool canApproveAdjustments;
  final bool canViewReports;
  final bool canManageSuppliers;

  // Explicit internal-record barriers for backend/repository security
  final bool canViewInternalWarehouse;
  final bool canViewInternalAudit;
  final bool canViewInternalQuarantine;

  // Supplier-scoped capabilities
  final bool canAcknowledgePacking;
  final bool canSubmitSupplierDispatch;

  bool isModuleAllowed(EmployeeModuleId moduleId) {
    return allowedModules.contains(moduleId);
  }
}

RolePermissions getRolePermissions(UserRole role) {
  switch (role) {
    case UserRole.administrator:
      return const RolePermissions(
        role: UserRole.administrator,
        label: 'Administrator',
        description:
            'Full plant oversight across receiving, QA, warehouse, suppliers, and analytics.',
        allowedModules: {
          EmployeeModuleId.home,
          EmployeeModuleId.shipments,
          EmployeeModuleId.scan,
          EmployeeModuleId.inspections,
          EmployeeModuleId.more,
          EmployeeModuleId.materials,
          EmployeeModuleId.suppliers,
          EmployeeModuleId.packing,
          EmployeeModuleId.warehouse,
          EmployeeModuleId.reports,
          EmployeeModuleId.notifications,
          EmployeeModuleId.settings,
        },
        canRecordArrival: true,
        canReportDelay: true,
        canSubmitInspection: true,
        canAssignPutaway: true,
        canApproveAdjustments: true,
        canViewReports: true,
        canManageSuppliers: true,
        canViewInternalWarehouse: true,
        canViewInternalAudit: true,
        canViewInternalQuarantine: true,
        canAcknowledgePacking: false,
        canSubmitSupplierDispatch: false,
      );
    case UserRole.warehouseOperator:
      return const RolePermissions(
        role: UserRole.warehouseOperator,
        label: 'Warehouse Operator',
        description:
            'Receiving bay intake, arrival logging, QR verification, and bin putaway.',
        allowedModules: {
          EmployeeModuleId.home,
          EmployeeModuleId.shipments,
          EmployeeModuleId.scan,
          EmployeeModuleId.inspections,
          EmployeeModuleId.more,
          EmployeeModuleId.materials,
          EmployeeModuleId.packing,
          EmployeeModuleId.warehouse,
          EmployeeModuleId.notifications,
          EmployeeModuleId.settings,
        },
        canRecordArrival: true,
        canReportDelay: true,
        canSubmitInspection: false,
        canAssignPutaway: true,
        canApproveAdjustments: false,
        canViewReports: false,
        canManageSuppliers: false,
        canViewInternalWarehouse: true,
        canViewInternalAudit: true,
        canViewInternalQuarantine: true,
        canAcknowledgePacking: false,
        canSubmitSupplierDispatch: false,
      );
    case UserRole.qualityInspector:
      return const RolePermissions(
        role: UserRole.qualityInspector,
        label: 'Quality Inspector',
        description:
            'Incoming QC queue, mandatory specification checks, acceptance and quarantine.',
        allowedModules: {
          EmployeeModuleId.home,
          EmployeeModuleId.shipments,
          EmployeeModuleId.scan,
          EmployeeModuleId.inspections,
          EmployeeModuleId.more,
          EmployeeModuleId.materials,
          EmployeeModuleId.packing,
          EmployeeModuleId.warehouse,
          EmployeeModuleId.reports,
          EmployeeModuleId.notifications,
          EmployeeModuleId.settings,
        },
        canRecordArrival: false,
        canReportDelay: false,
        canSubmitInspection: true,
        canAssignPutaway: false,
        canApproveAdjustments: false,
        canViewReports: true,
        canManageSuppliers: false,
        canViewInternalWarehouse: true,
        canViewInternalAudit: true,
        canViewInternalQuarantine: true,
        canAcknowledgePacking: false,
        canSubmitSupplierDispatch: false,
      );
    case UserRole.procurementOfficer:
      return const RolePermissions(
        role: UserRole.procurementOfficer,
        label: 'Procurement Officer',
        description:
            'Supplier performance monitoring, PO fulfillment, delay escalation, and analytics.',
        allowedModules: {
          EmployeeModuleId.home,
          EmployeeModuleId.shipments,
          EmployeeModuleId.scan,
          EmployeeModuleId.inspections,
          EmployeeModuleId.more,
          EmployeeModuleId.materials,
          EmployeeModuleId.suppliers,
          EmployeeModuleId.packing,
          EmployeeModuleId.reports,
          EmployeeModuleId.notifications,
          EmployeeModuleId.settings,
        },
        canRecordArrival: false,
        canReportDelay: true,
        canSubmitInspection: false,
        canAssignPutaway: false,
        canApproveAdjustments: true,
        canViewReports: true,
        canManageSuppliers: true,
        canViewInternalWarehouse: false,
        canViewInternalAudit: true,
        canViewInternalQuarantine: false,
        canAcknowledgePacking: false,
        canSubmitSupplierDispatch: false,
      );
    case UserRole.supplier:
      return const RolePermissions(
        role: UserRole.supplier,
        label: 'Supplier',
        description:
            'External supplier portal scoped strictly to assigned POs, packing rules, and dispatches.',
        allowedModules: <EmployeeModuleId>{},
        canRecordArrival: false,
        canReportDelay: true,
        canSubmitInspection: false,
        canAssignPutaway: false,
        canApproveAdjustments: false,
        canViewReports: false,
        canManageSuppliers: false,
        canViewInternalWarehouse: false,
        canViewInternalAudit: false,
        canViewInternalQuarantine: false,
        canAcknowledgePacking: true,
        canSubmitSupplierDispatch: true,
      );
  }
}
