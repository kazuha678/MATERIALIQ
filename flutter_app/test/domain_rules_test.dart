import 'package:flutter_test/flutter_test.dart';
import 'package:materialiq/core/constants/app_roles.dart';
import 'package:materialiq/core/constants/storage_locations.dart';
import 'package:materialiq/core/errors/app_exception.dart';
import 'package:materialiq/domain/models/domain_models.dart';
import 'package:materialiq/domain/rules/materialiq_rules.dart';
import 'package:materialiq/router/app_router.dart';
import 'package:materialiq/router/route_paths.dart';

void main() {
  UserProfile makeUser(UserRole role, {String? supplierId}) {
    return UserProfile(
      id: 'TEST-${role.storageKey}',
      name: 'Test ${role.name}',
      role: role,
      title: 'Test Title',
      facilityId: StorageLocations.defaultFacilityId,
      facilityName: StorageLocations.defaultFacilityName,
      employeeCode: 'TEST-001',
      supplierId: supplierId,
    );
  }

  group('1. Role Permissions & Route Guards (All 5 Roles)', () {
    test('enforces capability matrix across all five roles', () {
      final admin = getRolePermissions(UserRole.administrator);
      expect(admin.canRecordArrival, isTrue);
      expect(admin.canSubmitInspection, isTrue);
      expect(admin.canAssignPutaway, isTrue);
      expect(admin.canViewReports, isTrue);
      expect(admin.canManageSuppliers, isTrue);
      expect(admin.canViewInternalWarehouse, isTrue);
      expect(admin.canViewInternalAudit, isTrue);
      expect(admin.canViewInternalQuarantine, isTrue);
      expect(admin.canSubmitSupplierDispatch, isFalse);

      final warehouse = getRolePermissions(UserRole.warehouseOperator);
      expect(warehouse.canRecordArrival, isTrue);
      expect(warehouse.canAssignPutaway, isTrue);
      expect(warehouse.canSubmitInspection, isFalse);
      expect(warehouse.canViewReports, isFalse);
      expect(warehouse.canManageSuppliers, isFalse);

      final qc = getRolePermissions(UserRole.qualityInspector);
      expect(qc.canSubmitInspection, isTrue);
      expect(qc.canRecordArrival, isFalse);
      expect(qc.canAssignPutaway, isFalse);
      expect(qc.canViewInternalQuarantine, isTrue);

      final procurement = getRolePermissions(UserRole.procurementOfficer);
      expect(procurement.canManageSuppliers, isTrue);
      expect(procurement.canViewReports, isTrue);
      expect(procurement.canViewInternalWarehouse, isFalse);
      expect(procurement.canViewInternalQuarantine, isFalse);

      final supplier = getRolePermissions(UserRole.supplier);
      expect(supplier.allowedModules, isEmpty);
      expect(supplier.canAcknowledgePacking, isTrue);
      expect(supplier.canSubmitSupplierDispatch, isTrue);
      expect(supplier.canViewInternalWarehouse, isFalse);
      expect(supplier.canViewInternalAudit, isFalse);
      expect(supplier.canViewInternalQuarantine, isFalse);
      expect(supplier.canSubmitInspection, isFalse);
    });

    test('RoleSecurityGuard blocks suppliers from internal ops & foreign supplier data', () {
      final supplier1 = makeUser(UserRole.supplier, supplierId: 'SUP-01');
      final admin = makeUser(UserRole.administrator);

      expect(
        () => RoleSecurityGuard.assertEmployee(supplier1, 'warehouse putaway'),
        throwsA(isA<UnauthorizedRoleException>()),
      );
      expect(
        () => RoleSecurityGuard.assertSupplierOwnership(supplier1, 'SUP-02'),
        throwsA(isA<SupplierScopeViolationException>()),
      );
      expect(
        () => RoleSecurityGuard.assertSupplierOwnership(supplier1, 'SUP-01'),
        returnsNormally,
      );
      expect(
        () => RoleSecurityGuard.assertSupplierOwnership(admin, 'SUP-02'),
        returnsNormally,
      );
    });

    test('GoRouter redirect enforces supplier portal isolation & employee module barriers', () {
      final supplier = makeUser(UserRole.supplier, supplierId: 'SUP-01');
      final warehouseOp = makeUser(UserRole.warehouseOperator);
      final procurement = makeUser(UserRole.procurementOfficer);

      // Supplier cannot access employee routes
      expect(
        evaluateRouteRedirect(supplier, RoutePaths.warehouse),
        equals(RoutePaths.supplierHome),
      );
      expect(
        evaluateRouteRedirect(supplier, RoutePaths.employeeHome),
        equals(RoutePaths.supplierHome),
      );
      expect(
        evaluateRouteRedirect(supplier, RoutePaths.supplierOrders),
        isNull,
      );

      // Employees cannot open supplier routes
      expect(
        evaluateRouteRedirect(warehouseOp, RoutePaths.supplierHome),
        equals(RoutePaths.employeeHome),
      );
      // Warehouse operator cannot view Reports or Suppliers
      expect(
        evaluateRouteRedirect(warehouseOp, RoutePaths.reports),
        equals(RoutePaths.employeeHome),
      );
      expect(
        evaluateRouteRedirect(warehouseOp, RoutePaths.suppliers),
        equals(RoutePaths.employeeHome),
      );
      // Procurement officer cannot open Warehouse
      expect(
        evaluateRouteRedirect(procurement, RoutePaths.warehouse),
        equals(RoutePaths.employeeHome),
      );
    });
  });

  group('2. Shipment Stage Transitions', () {
    test('permits valid lifecycle progression and blocks illegal jumps', () {
      expect(
        canTransitionShipmentStage(
          ShipmentStage.draft,
          ShipmentStage.packing,
        ),
        isTrue,
      );
      expect(
        canTransitionShipmentStage(
          ShipmentStage.packing,
          ShipmentStage.dispatched,
        ),
        isTrue,
      );
      expect(
        canTransitionShipmentStage(
          ShipmentStage.dispatched,
          ShipmentStage.inTransit,
        ),
        isTrue,
      );
      expect(
        canTransitionShipmentStage(
          ShipmentStage.inTransit,
          ShipmentStage.arrived,
        ),
        isTrue,
      );
      expect(
        canTransitionShipmentStage(
          ShipmentStage.arrived,
          ShipmentStage.inspectionPending,
        ),
        isTrue,
      );
      expect(
        canTransitionShipmentStage(
          ShipmentStage.inspectionPending,
          ShipmentStage.partiallyAccepted,
        ),
        isTrue,
      );
      expect(
        canTransitionShipmentStage(
          ShipmentStage.partiallyAccepted,
          ShipmentStage.closed,
        ),
        isTrue,
      );

      // Illegal skips: cannot jump from Dispatched directly to Accepted without Arrival & QC
      expect(
        canTransitionShipmentStage(
          ShipmentStage.dispatched,
          ShipmentStage.accepted,
        ),
        isFalse,
      );
      expect(
        canTransitionShipmentStage(
          ShipmentStage.arrived,
          ShipmentStage.closed,
        ),
        isFalse,
      );
      expect(
        () => assertValidStageTransition(
          ShipmentStage.closed,
          ShipmentStage.dispatched,
        ),
        throwsA(isA<InvalidStateTransitionException>()),
      );
    });
  });

  group('3. Supplier Dispatch Validation', () {
    test('requires packing acknowledgement, valid quantity bounds, and transport details', () {
      final invalid = validateSupplierDispatchForm(
        isPackingAcknowledged: false,
        dispatchedQuantity: 50,
        orderedQuantity: 40,
        packageCount: 0,
        carrierName: '',
        vehicleNumber: 'TN',
        driverName: '',
        driverPhone: '123',
        expectedDeliveryDate: '',
      );

      expect(invalid.valid, isFalse);
      expect(invalid.errors.length, greaterThanOrEqualTo(7));

      final valid = validateSupplierDispatchForm(
        isPackingAcknowledged: true,
        dispatchedQuantity: 40,
        orderedQuantity: 40,
        packageCount: 4,
        carrierName: 'Southern Freight Carriers',
        vehicleNumber: 'TN-22-CQ-4812',
        driverName: 'Murugan S.',
        driverPhone: '+91 98400 11223',
        expectedDeliveryDate: '2026-12-03',
      );
      expect(valid.valid, isTrue);
      expect(valid.errors, isEmpty);
    });
  });

  group('4 & 5. Mandatory Inspection Validation & Partial Acceptance', () {
    List<InspectionChecklistItem> buildChecklist({
      ChecklistStatus mandatoryStatus = ChecklistStatus.pass,
    }) {
      return [
        InspectionChecklistItem(
          id: 'CHK-1',
          label: 'Material test certificate verified',
          mandatory: true,
          status: mandatoryStatus,
        ),
        InspectionChecklistItem(
          id: 'CHK-2',
          label: 'Dimensional inspection within tolerance',
          mandatory: true,
          status: mandatoryStatus,
        ),
        const InspectionChecklistItem(
          id: 'CHK-3',
          label: 'Outer pallet stretch wrap intact',
          mandatory: false,
          status: ChecklistStatus.unchecked,
        ),
      ];
    }

    test('blocks submission if mandatory checks or packaging condition are incomplete', () {
      final res = validateInspectionSubmission(
        checklist: buildChecklist(mandatoryStatus: ChecklistStatus.unchecked),
        packagingCondition: PackagingCondition.unchecked,
        decision: InspectionDecision.accepted,
        expectedQuantity: 40,
        receivedQuantity: 40,
        acceptedQuantity: 40,
        rejectedQuantity: 0,
        rejectionReason: '',
        specificationCompliant: true,
      );

      expect(res.valid, isFalse);
      expect(res.errors, contains(contains('packaging condition')));
      expect(res.errors, contains(contains('mandatory checklist')));
    });

    test('blocks full acceptance when a mandatory check failed or quantity mismatch exists', () {
      final res = validateInspectionSubmission(
        checklist: buildChecklist(mandatoryStatus: ChecklistStatus.fail),
        packagingCondition: PackagingCondition.damaged,
        decision: InspectionDecision.accepted,
        expectedQuantity: 40,
        receivedQuantity: 40,
        acceptedQuantity: 35,
        rejectedQuantity: 0,
        rejectionReason: '',
        specificationCompliant: true,
      );

      expect(res.valid, isFalse);
      expect(res.errors, contains(contains('must equal Received Quantity')));
      expect(res.errors, contains(contains('mandatory check is set to Fail')));
    });

    test('validates partial acceptance and requires discrepancy reason', () {
      final missingReason = validateInspectionSubmission(
        checklist: buildChecklist(mandatoryStatus: ChecklistStatus.pass),
        packagingCondition: PackagingCondition.minorWear,
        decision: InspectionDecision.partiallyAccepted,
        expectedQuantity: 60,
        receivedQuantity: 60,
        acceptedQuantity: 54,
        rejectedQuantity: 6,
        rejectionReason: '   ',
        specificationCompliant: true,
      );
      expect(missingReason.valid, isFalse);

      final validPartial = validateInspectionSubmission(
        checklist: buildChecklist(mandatoryStatus: ChecklistStatus.pass),
        packagingCondition: PackagingCondition.minorWear,
        decision: InspectionDecision.partiallyAccepted,
        expectedQuantity: 60,
        receivedQuantity: 60,
        acceptedQuantity: 54,
        rejectedQuantity: 6,
        rejectionReason: '6 units corroded due to torn VCI liner.',
        specificationCompliant: true,
      );
      expect(validPartial.valid, isTrue);
    });

    test(
      'rejects received quantity above expected or dispatched quantity and allows within-bound quantities',
      () {
        final overExpected = validateInspectionSubmission(
          checklist: buildChecklist(),
          packagingCondition: PackagingCondition.intact,
          decision: InspectionDecision.partiallyAccepted,
          expectedQuantity: 40,
          dispatchedQuantity: 40,
          receivedQuantity: 42,
          acceptedQuantity: 40,
          rejectedQuantity: 2,
          rejectionReason: '2 extra units arrived with the consignment.',
          specificationCompliant: true,
        );
        expect(overExpected.valid, isFalse);
        expect(
          overExpected.errors,
          contains(contains('cannot exceed expected quantity')),
        );

        final overDispatched = validateInspectionSubmission(
          checklist: buildChecklist(),
          packagingCondition: PackagingCondition.intact,
          decision: InspectionDecision.partiallyAccepted,
          expectedQuantity: 40,
          dispatchedQuantity: 30,
          receivedQuantity: 32,
          acceptedQuantity: 30,
          rejectedQuantity: 2,
          rejectionReason: '2 extra units arrived with the consignment.',
          specificationCompliant: true,
        );
        expect(overDispatched.valid, isFalse);
        expect(
          overDispatched.errors,
          contains(contains('cannot exceed dispatched quantity')),
        );

        final withinBounds = validateInspectionSubmission(
          checklist: buildChecklist(),
          packagingCondition: PackagingCondition.intact,
          decision: InspectionDecision.accepted,
          expectedQuantity: 40,
          dispatchedQuantity: 40,
          receivedQuantity: 40,
          acceptedQuantity: 40,
          rejectedQuantity: 0,
          rejectionReason: '',
          specificationCompliant: true,
        );
        expect(withinBounds.valid, isTrue);
        expect(withinBounds.errors, isEmpty);
      },
    );

    test(
      'blocks full acceptance unless material specifications are compliant but preserves partial acceptance',
      () {
        final nonCompliantAccept = validateInspectionSubmission(
          checklist: buildChecklist(),
          packagingCondition: PackagingCondition.intact,
          decision: InspectionDecision.accepted,
          expectedQuantity: 40,
          dispatchedQuantity: 40,
          receivedQuantity: 40,
          acceptedQuantity: 40,
          rejectedQuantity: 0,
          rejectionReason: '',
          specificationCompliant: false,
        );
        expect(nonCompliantAccept.valid, isFalse);
        expect(
          nonCompliantAccept.errors,
          contains(contains('specifications are not compliant')),
        );

        final nonCompliantPartial = validateInspectionSubmission(
          checklist: buildChecklist(),
          packagingCondition: PackagingCondition.minorWear,
          decision: InspectionDecision.partiallyAccepted,
          expectedQuantity: 40,
          dispatchedQuantity: 40,
          receivedQuantity: 40,
          acceptedQuantity: 36,
          rejectedQuantity: 4,
          rejectionReason: '4 units outside dimensional tolerance.',
          specificationCompliant: false,
        );
        expect(nonCompliantPartial.valid, isTrue);
        expect(nonCompliantPartial.errors, isEmpty);
      },
    );
  });

  group('6. Rejected Stock Segregation & Allocations', () {
    test('splits partial acceptance into pending putaway and quarantine without marking available', () {
      final allocations = computeInventoryAllocations(
        decision: InspectionDecision.partiallyAccepted,
        acceptedQuantity: 54,
        rejectedQuantity: 6,
      );

      expect(allocations.length, equals(2));
      expect(allocations[0], isA<PendingPutawayAllocation>());
      expect(allocations[0].quantity, equals(54));
      expect(allocations[0].isAvailableStock, isFalse);

      expect(allocations[1], isA<QuarantineAllocation>());
      expect(allocations[1].quantity, equals(6));
      expect(allocations[1].isAvailableStock, isFalse);
    });

    test('full rejection produces only quarantine allocation and zero putaway stock', () {
      final allocations = computeInventoryAllocations(
        decision: InspectionDecision.rejected,
        acceptedQuantity: 0,
        rejectedQuantity: 45,
      );

      expect(allocations.length, equals(1));
      expect(allocations.single, isA<QuarantineAllocation>());
      expect(allocations.single.quantity, equals(45));
      expect(allocations.single.isAvailableStock, isFalse);
    });
  });

  group('7 & 8. Duplicate Ledger Prevention & Warehouse Putaway Validation', () {
    test('blocks duplicate StockMovement eventIds', () {
      final guard = StockMovementLedgerGuard();
      final move = StockMovement(
        eventId: 'EVT-PUTAWAY-001',
        materialId: 'MAT-101',
        shipmentId: 'SHP-01',
        shipmentRef: 'SHP-2026-0895',
        facilityId: StorageLocations.defaultFacilityId,
        fromLocationCode: StorageLocations.stagingBay,
        toLocationCode: 'BAY-A1 / RACK-04 / BIN-02',
        quantityDelta: 40,
        unit: 'PCS',
        movementType: MovementType.putaway,
        performedBy: 'Senthil Kumar R.',
        occurredAt: DateTime.utc(2026, 12, 1, 9, 0),
        note: 'Initial putaway',
      );

      guard.recordOrThrow(move);
      expect(guard.hasEvent('EVT-PUTAWAY-001'), isTrue);
      expect(
        () => guard.recordOrThrow(move),
        throwsA(isA<DuplicateEventException>()),
      );
    });

    test('rejects putaway into quarantine/staging zones, inactive bins, or already available lots', () {
      final pendingLot = InventoryLot(
        id: 'INV-01',
        materialId: 'MAT-101',
        shipmentId: 'SHP-01',
        shipmentRef: 'SHP-2026-0895',
        facilityId: StorageLocations.defaultFacilityId,
        locationId: 'LOC-STG-01',
        locationCode: StorageLocations.stagingBay,
        quantity: 40,
        unit: 'PCS',
        status: InventoryLotStatus.pendingPutaway,
        updatedAt: DateTime.utc(2026, 12, 1),
      );

      final quarantineBin = WarehouseLocation(
        id: 'LOC-Q1',
        facilityId: StorageLocations.defaultFacilityId,
        code: StorageLocations.quarantineZoneQ1,
        zoneType: WarehouseZoneType.quarantine,
        isActive: true,
        updatedAt: DateTime.utc(2026, 12, 1),
      );

      final inactiveStorageBin = WarehouseLocation(
        id: 'LOC-A9-01',
        facilityId: StorageLocations.defaultFacilityId,
        code: 'BAY-A9 / RACK-01 / BIN-01',
        zoneType: WarehouseZoneType.storage,
        isActive: false,
        updatedAt: DateTime.utc(2026, 12, 1),
      );

      final validBin = WarehouseLocation(
        id: 'LOC-A1-02',
        facilityId: StorageLocations.defaultFacilityId,
        code: 'BAY-A1 / RACK-04 / BIN-02',
        zoneType: WarehouseZoneType.storage,
        isActive: true,
        updatedAt: DateTime.utc(2026, 12, 1),
      );

      final qCheck = validateWarehousePutaway(
        lot: pendingLot,
        targetLocation: quarantineBin,
        facilityId: StorageLocations.defaultFacilityId,
      );
      expect(qCheck.valid, isFalse);

      final inactiveCheck = validateWarehousePutaway(
        lot: pendingLot,
        targetLocation: inactiveStorageBin,
        facilityId: StorageLocations.defaultFacilityId,
      );
      expect(inactiveCheck.valid, isFalse);

      final okCheck = validateWarehousePutaway(
        lot: pendingLot,
        targetLocation: validBin,
        facilityId: StorageLocations.defaultFacilityId,
      );
      expect(okCheck.valid, isTrue);
    });
  });
}
