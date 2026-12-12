import '../core/constants/app_roles.dart';

class RoutePaths {
  const RoutePaths._();

  static const String splash = '/splash';

  // Employee routes
  static const String employeeHome = '/home';
  static const String shipments = '/shipments';
  static String shipmentDetail(String id) => '$shipments/$id';
  static const String scan = '/scan';
  static const String scanResult = '/scan/result';
  static const String inspections = '/inspections';
  static String inspectionDetail(String id) => '$inspections/$id';
  static const String more = '/more';
  static const String materials = '/materials';
  static const String suppliers = '/suppliers';
  static const String packing = '/packing';
  static const String warehouse = '/warehouse';
  static const String reports = '/reports';
  static const String notifications = '/notifications';
  static const String settings = '/settings';

  // Supplier portal routes
  static const String supplierHome = '/supplier';
  static const String supplierOrders = '/supplier/orders';
  static const String supplierShipments = '/supplier/shipments';
  static const String supplierInstructions = '/supplier/instructions';
  static const String supplierProfile = '/supplier/profile';

  static bool isSupplierPath(String path) =>
      path == supplierHome || path.startsWith('$supplierHome/');

  static EmployeeModuleId? employeeModuleForPath(String path) {
    if (path == shipments || path.startsWith('$shipments/')) {
      return EmployeeModuleId.shipments;
    }
    if (path == scan || path.startsWith('$scan/')) {
      return EmployeeModuleId.scan;
    }
    if (path == inspections || path.startsWith('$inspections/')) {
      return EmployeeModuleId.inspections;
    }
    return switch (path) {
      employeeHome => EmployeeModuleId.home,
      scan => EmployeeModuleId.scan,
      inspections => EmployeeModuleId.inspections,
      more => EmployeeModuleId.more,
      materials => EmployeeModuleId.materials,
      suppliers => EmployeeModuleId.suppliers,
      packing => EmployeeModuleId.packing,
      warehouse => EmployeeModuleId.warehouse,
      reports => EmployeeModuleId.reports,
      notifications => EmployeeModuleId.notifications,
      settings => EmployeeModuleId.settings,
      _ => null,
    };
  }
}
