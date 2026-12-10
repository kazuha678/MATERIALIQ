import test from 'node:test';
import assert from 'node:assert/strict';
import {
  canTransitionShipmentStage,
  computeInventoryAllocations,
  getRolePermissions,
  isModuleAllowedForRole,
  validateInspectionSubmission,
  validateSupplierDispatchForm,
} from './rules';
import type { InspectionChecklistItem } from '../types/domain';

const sampleChecklist: InspectionChecklistItem[] = [
  { id: 'c1', label: 'Quantity verified', mandatory: true, status: 'Pass', remarks: '' },
  { id: 'c2', label: 'Packaging intact', mandatory: true, status: 'Pass', remarks: '' },
  { id: 'c3', label: 'Dimension spot check', mandatory: false, status: 'Unchecked', remarks: '' },
];

test('role permissions enforce module scoping', () => {
  assert.equal(isModuleAllowedForRole('warehouse_operator', 'warehouse'), true);
  assert.equal(isModuleAllowedForRole('warehouse_operator', 'reports'), false);
  assert.equal(isModuleAllowedForRole('quality_inspector', 'inspections'), true);
  assert.equal(getRolePermissions('quality_inspector').canSubmitInspection, true);
  assert.equal(getRolePermissions('warehouse_operator').canSubmitInspection, false);
  assert.equal(getRolePermissions('supplier').allowedModules.length, 0);
});

test('shipment stage state machine blocks invalid jumps', () => {
  assert.equal(canTransitionShipmentStage('Dispatched', 'Arrived'), true);
  assert.equal(canTransitionShipmentStage('Arrived', 'Inspection Pending'), true);
  assert.equal(canTransitionShipmentStage('Draft', 'Accepted'), false);
  assert.equal(canTransitionShipmentStage('Closed', 'Arrived'), false);
});

test('inspection validation blocks incomplete mandatory checks and missing rejection reason', () => {
  const incompleteChecklist: InspectionChecklistItem[] = [
    { id: 'c1', label: 'Quantity verified', mandatory: true, status: 'Unchecked', remarks: '' },
  ];
  const res1 = validateInspectionSubmission({
    checklist: incompleteChecklist,
    packagingCondition: 'Intact',
    decision: 'Accepted',
    expectedQuantity: 20,
    receivedQuantity: 20,
    acceptedQuantity: 20,
    rejectedQuantity: 0,
    rejectionReason: '',
  });
  assert.equal(res1.valid, false);

  const res2 = validateInspectionSubmission({
    checklist: sampleChecklist,
    packagingCondition: 'Damaged',
    decision: 'Rejected',
    expectedQuantity: 20,
    receivedQuantity: 20,
    acceptedQuantity: 0,
    rejectedQuantity: 20,
    rejectionReason: '',
  });
  assert.equal(res2.valid, false);

  const res3 = validateInspectionSubmission({
    checklist: sampleChecklist,
    packagingCondition: 'Minor Wear',
    decision: 'Partially Accepted',
    expectedQuantity: 20,
    receivedQuantity: 20,
    acceptedQuantity: 16,
    rejectedQuantity: 4,
    rejectionReason: '4 units showed flange scoring',
  });
  assert.equal(res3.valid, true);
});

test('supplier dispatch requires packing acknowledgement and transporter fields', () => {
  const unacked = validateSupplierDispatchForm({
    isPackingAcknowledged: false,
    dispatchedQuantity: 40,
    orderedQuantity: 40,
    packageCount: 4,
    carrierName: 'Southern Freight Lines',
    vehicleNumber: 'TN-04-AB-4821',
    driverName: 'R. Murugan',
    driverPhone: '9840012345',
    expectedDeliveryDate: '2026-12-03',
  });
  assert.equal(unacked.valid, false);

  const valid = validateSupplierDispatchForm({
    isPackingAcknowledged: true,
    dispatchedQuantity: 40,
    orderedQuantity: 40,
    packageCount: 4,
    carrierName: 'Southern Freight Lines',
    vehicleNumber: 'TN-04-AB-4821',
    driverName: 'R. Murugan',
    driverPhone: '9840012345',
    expectedDeliveryDate: '2026-12-03',
  });
  assert.equal(valid.valid, true);
});

test('rejected or unverified inventory never allocates directly to available stock', () => {
  const partialAlloc = computeInventoryAllocations({
    decision: 'Partially Accepted',
    acceptedQuantity: 18,
    rejectedQuantity: 2,
  });
  assert.equal(partialAlloc.length, 2);
  assert.equal(partialAlloc[0].status, 'pending_putaway');
  assert.equal(partialAlloc[0].isAvailableStock, false);
  assert.equal(partialAlloc[1].status, 'quarantined');
  assert.equal(partialAlloc[1].isAvailableStock, false);
});
