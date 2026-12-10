import { useMemo, useState } from 'react';
import {
  AlertTriangle,
  ArrowLeft,
  Building2,
  CheckCircle2,
  FileText,
  Package,
  Truck,
  Upload,
  UserCog,
} from 'lucide-react';
import { ConfirmationModal } from '../components/ConfirmationModal';
import { RoleSwitcherModal } from '../components/RoleSwitcherModal';
import { PoStatusBadge, ShipmentStageBadge } from '../components/StatusBadge';
import { validateSupplierDispatchForm } from '../domain/rules';
import { useAppState } from '../state/AppStateContext';
import type { PurchaseOrder } from '../types/domain';
import { formatDateTime, formatShortDate } from '../utils/format';

export function SupplierHomeScreen() {
  const {
    currentUser,
    suppliers,
    purchaseOrders,
    shipments,
    materials,
    visibleNotifications,
    navigateTo,
  } = useAppState();

  const supplierId = currentUser.supplierId ?? 'SUP-01';
  const supplier = suppliers.find((s) => s.id === supplierId);
  const myOrders = useMemo(
    () => purchaseOrders.filter((o) => o.supplierId === supplierId),
    [purchaseOrders, supplierId]
  );
  const myShipments = useMemo(
    () => shipments.filter((s) => s.supplierId === supplierId),
    [shipments, supplierId]
  );

  const openOrders = myOrders.filter((o) => o.status !== 'Dispatched' && o.status !== 'Fulfilled');

  return (
    <div className="space-y-6">
      <div className="border-b border-slate-200 pb-4">
        <p className="text-xs font-medium text-slate-500">
          External Supplier Portal · Scoped to {supplier?.code}
        </p>
        <h1 className="font-display text-2xl sm:text-3xl font-bold text-[#101C2C] mt-0.5">
          {supplier?.companyName ?? currentUser.facility}
        </h1>
      </div>

      <section className="grid grid-cols-2 lg:grid-cols-4 gap-3 sm:gap-4">
        <button
          type="button"
          onClick={() => navigateTo('supplier_orders')}
          className="bg-white border border-slate-200 rounded-lg p-4 text-left hover:border-slate-300 cursor-pointer"
        >
          <div className="text-xs text-slate-500">Assigned Open POs</div>
          <div className="text-2xl font-bold font-mono-tabular text-[#D97706] mt-1">
            {openOrders.length}
          </div>
          <div className="text-xs text-slate-500 mt-1">Requires ack or dispatch</div>
        </button>

        <button
          type="button"
          onClick={() => navigateTo('supplier_shipments')}
          className="bg-white border border-slate-200 rounded-lg p-4 text-left hover:border-slate-300 cursor-pointer"
        >
          <div className="text-xs text-slate-500">Your Active Shipments</div>
          <div className="text-2xl font-bold font-mono-tabular text-[#1D4ED8] mt-1">
            {myShipments.length}
          </div>
          <div className="text-xs text-slate-500 mt-1">Scoped to your company</div>
        </button>

        <div className="bg-white border border-slate-200 rounded-lg p-4">
          <div className="text-xs text-slate-500">On-Time Rating</div>
          <div className="text-2xl font-bold font-mono-tabular text-[#059669] mt-1">
            {supplier?.onTimeRatePercent ?? 0}%
          </div>
          <div className="text-xs text-slate-500 mt-1">Rolling demo metric</div>
        </div>

        <div className="bg-white border border-slate-200 rounded-lg p-4">
          <div className="text-xs text-slate-500">Discrepancy Alerts</div>
          <div className="text-2xl font-bold font-mono-tabular text-[#DC2626] mt-1">
            {visibleNotifications.filter((n) => n.severity === 'critical').length}
          </div>
          <div className="text-xs text-slate-500 mt-1">QC non-conformance notices</div>
        </div>
      </section>

      <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
        <section className="lg:col-span-7 bg-white border border-slate-200 rounded-lg overflow-hidden">
          <div className="px-4 py-3.5 border-b border-slate-200 flex items-center justify-between">
            <h2 className="text-sm font-semibold text-[#101C2C]">Assigned Purchase Orders</h2>
            <button
              type="button"
              onClick={() => navigateTo('supplier_orders')}
              className="text-xs font-medium text-[#1D4ED8] hover:underline cursor-pointer"
            >
              Manage all ({myOrders.length})
            </button>
          </div>
          <div className="divide-y divide-slate-100">
            {myOrders.map((po) => {
              const mat = materials.find((m) => m.id === po.materialId);
              return (
                <button
                  key={po.id}
                  type="button"
                  onClick={() => navigateTo('supplier_orders', po.id)}
                  className="w-full p-4 text-left hover:bg-slate-50 flex items-center justify-between gap-3 cursor-pointer"
                >
                  <div className="space-y-1 min-w-0">
                    <div className="flex flex-wrap items-center gap-2">
                      <span className="font-mono-tabular text-sm font-bold text-[#101C2C]">
                        {po.poNumber}
                      </span>
                      <PoStatusBadge status={po.status} />
                    </div>
                    <div className="text-sm font-medium text-slate-800 truncate">
                      {mat?.name} ·{' '}
                      <span className="font-mono-tabular">
                        {po.orderedQuantity} {po.unit}
                      </span>
                    </div>
                    <div className="text-xs text-slate-500">
                      Deliver to {po.facility} · Due {formatShortDate(po.requiredByDate)}
                    </div>
                  </div>
                </button>
              );
            })}
          </div>
        </section>

        <section className="lg:col-span-5 bg-white border border-slate-200 rounded-lg overflow-hidden">
          <div className="px-4 py-3.5 border-b border-slate-200">
            <h2 className="text-sm font-semibold text-[#101C2C]">
              Supplier Notifications &amp; Discrepancies
            </h2>
          </div>
          {visibleNotifications.length === 0 ? (
            <div className="p-6 text-center text-xs text-slate-500">
              No supplier alerts at this time.
            </div>
          ) : (
            <div className="divide-y divide-slate-100">
              {visibleNotifications.map((n) => (
                <div key={n.id} className="p-4 flex items-start gap-2.5 text-xs">
                  <AlertTriangle
                    className={`w-4 h-4 shrink-0 mt-0.5 ${
                      n.severity === 'critical' ? 'text-[#DC2626]' : 'text-[#D97706]'
                    }`}
                    aria-hidden="true"
                  />
                  <div className="space-y-0.5">
                    <div className="font-semibold text-[#101C2C]">{n.title}</div>
                    <p className="text-slate-600">{n.message}</p>
                    <div className="text-[11px] text-slate-400 font-mono-tabular">
                      {formatDateTime(n.timestamp)}
                    </div>
                  </div>
                </div>
              ))}
            </div>
          )}
        </section>
      </div>
    </div>
  );
}

export function SupplierOrdersScreen() {
  const {
    currentUser,
    purchaseOrders,
    materials,
    packingInstructions,
    acknowledgements,
    selectedEntityId,
    setSelectedEntityId,
    acknowledgePackingInstruction,
    submitSupplierDispatch,
    navigateTo,
  } = useAppState();

  const supplierId = currentUser.supplierId ?? 'SUP-01';
  const myOrders = useMemo(
    () => purchaseOrders.filter((o) => o.supplierId === supplierId),
    [purchaseOrders, supplierId]
  );

  const selectedPo = useMemo(
    () => myOrders.find((o) => o.id === selectedEntityId) ?? null,
    [myOrders, selectedEntityId]
  );

  if (selectedPo) {
    const material = materials.find((m) => m.id === selectedPo.materialId);
    const packing = packingInstructions.find((p) => p.id === selectedPo.packingInstructionId);
    const isAcked = acknowledgements.some(
      (a) => a.poId === selectedPo.id && a.instructionId === selectedPo.packingInstructionId
    );

    return (
      <SupplierOrderWorkflowDetail
        po={selectedPo}
        materialName={material?.name ?? ''}
        materialCode={material?.materialCode ?? ''}
        packing={packing}
        isAcked={isAcked}
        onBack={() => setSelectedEntityId(null)}
        onAcknowledge={() => {
          if (packing) acknowledgePackingInstruction(packing.id, selectedPo.id);
        }}
        onSubmitDispatch={(payload) => {
          const res = submitSupplierDispatch(selectedPo.id, payload);
          if (res.ok && res.shipmentId) {
            navigateTo('supplier_shipments', res.shipmentId);
          }
          return res;
        }}
      />
    );
  }

  return (
    <div className="space-y-5">
      <div>
        <h1 className="font-display text-2xl font-bold text-[#101C2C]">Assigned Purchase Orders</h1>
        <p className="text-xs text-slate-500 mt-0.5">
          Acknowledge packing instructions, prepare shipments, and submit dispatch manifests
        </p>
      </div>

      {myOrders.length === 0 ? (
        <div className="bg-white border border-slate-200 rounded-lg p-10 text-center space-y-2">
          <FileText className="w-8 h-8 text-slate-300 mx-auto" aria-hidden="true" />
          <div className="text-sm font-semibold text-[#101C2C]">No assigned purchase orders</div>
        </div>
      ) : (
        <div className="bg-white border border-slate-200 rounded-lg divide-y divide-slate-100">
          {myOrders.map((po) => {
            const mat = materials.find((m) => m.id === po.materialId);
            return (
              <div
                key={po.id}
                className="p-4 flex flex-col sm:flex-row sm:items-center justify-between gap-3"
              >
                <div className="space-y-1">
                  <div className="flex flex-wrap items-center gap-2">
                    <span className="font-mono-tabular text-sm font-bold text-[#101C2C]">
                      {po.poNumber}
                    </span>
                    <PoStatusBadge status={po.status} />
                    {po.priority === 'Urgent' && (
                      <span className="text-xs font-semibold text-[#DC2626]">Urgent</span>
                    )}
                  </div>
                  <div className="text-sm font-medium text-slate-800">
                    {mat?.name} ({mat?.materialCode})
                  </div>
                  <div className="text-xs text-slate-500 font-mono-tabular">
                    Qty: {po.orderedQuantity} {po.unit} · Due {formatShortDate(po.requiredByDate)} ·{' '}
                    {po.facility}
                  </div>
                </div>

                <button
                  type="button"
                  onClick={() => setSelectedEntityId(po.id)}
                  className="min-h-[44px] px-4 py-2 bg-[#101C2C] hover:bg-[#1E2E46] text-white text-xs font-medium rounded shrink-0 cursor-pointer"
                >
                  {po.status === 'Dispatched' ? 'View Order' : 'Prepare & Dispatch'}
                </button>
              </div>
            );
          })}
        </div>
      )}
    </div>
  );
}

function SupplierOrderWorkflowDetail({
  po,
  materialName,
  materialCode,
  packing,
  isAcked,
  onBack,
  onAcknowledge,
  onSubmitDispatch,
}: {
  po: PurchaseOrder;
  materialName: string;
  materialCode: string;
  packing: ReturnType<typeof useAppState>['packingInstructions'][number] | undefined;
  isAcked: boolean;
  onBack: () => void;
  onAcknowledge: () => void;
  onSubmitDispatch: (payload: {
    dispatchedQuantity: number;
    packageCount: number;
    carrierName: string;
    vehicleNumber: string;
    driverName: string;
    driverPhone: string;
    expectedDeliveryDate: string;
    documentName: string;
  }) => { ok: boolean; errors: string[] };
}) {
  const [dispatchedQty, setDispatchedQty] = useState(po.orderedQuantity);
  const [packageCount, setPackageCount] = useState(Math.max(1, Math.ceil(po.orderedQuantity / 4)));
  const [carrierName, setCarrierName] = useState('Kaveri Express Cargo');
  const [vehicleNumber, setVehicleNumber] = useState('TN-70-BM-2219');
  const [driverName, setDriverName] = useState('Selvam V.');
  const [driverPhone, setDriverPhone] = useState('+91 94431 70211');
  const [expectedDate, setExpectedDate] = useState(po.requiredByDate);
  const [documentName, setDocumentName] = useState(`PackingList-${po.poNumber}.pdf`);
  const [errors, setErrors] = useState<string[]>([]);
  const [confirmOpen, setConfirmOpen] = useState(false);

  const alreadyDispatched = po.status === 'Dispatched' || po.status === 'Fulfilled';

  const handleReviewDispatch = () => {
    const check = validateSupplierDispatchForm({
      isPackingAcknowledged: isAcked,
      dispatchedQuantity: dispatchedQty,
      orderedQuantity: po.orderedQuantity,
      packageCount,
      carrierName,
      vehicleNumber,
      driverName,
      driverPhone,
      expectedDeliveryDate: expectedDate,
    });
    if (!check.valid) {
      setErrors(check.errors);
      return;
    }
    setErrors([]);
    setConfirmOpen(true);
  };

  return (
    <div className="space-y-5">
      <div className="flex items-center justify-between">
        <button
          type="button"
          onClick={onBack}
          className="min-h-[44px] px-3 py-2 bg-white border border-slate-200 rounded text-xs font-medium text-[#101C2C] hover:bg-slate-50 inline-flex items-center gap-2 cursor-pointer"
        >
          <ArrowLeft className="w-4 h-4" aria-hidden="true" />
          <span>Back to Assigned Orders</span>
        </button>
        <PoStatusBadge status={po.status} />
      </div>

      {/* PO Summary */}
      <section className="bg-white border border-slate-200 rounded-lg p-5 space-y-2">
        <div className="text-xs font-mono-tabular text-slate-500">
          {po.poNumber} · Required by {formatShortDate(po.requiredByDate)}
        </div>
        <h1 className="font-display text-xl font-bold text-[#101C2C]">
          {materialName} ({materialCode})
        </h1>
        <p className="text-xs text-slate-600">
          Ordered Quantity:{' '}
          <span className="font-mono-tabular font-semibold text-[#101C2C]">
            {po.orderedQuantity} {po.unit}
          </span>{' '}
          · Destination: {po.facility}
        </p>
      </section>

      <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
        {/* Step 1: Packing Instructions & Acknowledgement */}
        <section className="lg:col-span-6 bg-white border border-slate-200 rounded-lg p-5 space-y-4">
          <div className="flex items-center justify-between gap-2">
            <h2 className="text-sm font-semibold text-[#101C2C]">
              1. Packing Instructions &amp; Acknowledgement
            </h2>
            {isAcked && (
              <span className="inline-flex items-center gap-1 text-xs font-semibold text-[#059669]">
                <CheckCircle2 className="w-4 h-4" aria-hidden="true" />
                <span>Acknowledged</span>
              </span>
            )}
          </div>

          {packing && (
            <div className="space-y-3 text-xs">
              <div className="font-semibold text-[#101C2C]">
                {packing.code} ({packing.version}) — {packing.title}
              </div>
              <img
                src={packing.photoUrl}
                alt={packing.photoCaption}
                referrerPolicy="no-referrer"
                className="w-full aspect-[4/3] object-cover rounded border border-slate-200 bg-slate-100"
              />
              <ol className="space-y-1.5 text-slate-700">
                {packing.steps.map((s, idx) => (
                  <li key={s}>
                    <span className="font-mono-tabular font-semibold">0{idx + 1}.</span> {s}
                  </li>
                ))}
              </ol>
              <div className="p-3 bg-slate-50 border border-slate-200 rounded space-y-1">
                <div>
                  <span className="font-semibold text-[#101C2C]">Stacking:</span>{' '}
                  {packing.stackingRestrictions}
                </div>
                <div>
                  <span className="font-semibold text-[#101C2C]">Transport:</span>{' '}
                  {packing.transportRequirements}
                </div>
              </div>
            </div>
          )}

          {!isAcked && !alreadyDispatched && (
            <button
              type="button"
              onClick={onAcknowledge}
              className="w-full min-h-[48px] bg-[#101C2C] hover:bg-[#1E2E46] text-white text-xs font-semibold rounded inline-flex items-center justify-center gap-2 cursor-pointer"
            >
              <Package className="w-4 h-4" aria-hidden="true" />
              <span>Acknowledge Packing Instructions ({packing?.version})</span>
            </button>
          )}
        </section>

        {/* Step 2: Shipment Preparation & Dispatch Submission */}
        <section className="lg:col-span-6 bg-white border border-slate-200 rounded-lg p-5 space-y-4">
          <h2 className="text-sm font-semibold text-[#101C2C]">
            2. Prepare Shipment &amp; Submit Dispatch
          </h2>

          {alreadyDispatched ? (
            <div className="bg-[#ECFDF5] border border-[#A7F3D0] rounded p-4 text-xs text-[#065F46] space-y-1">
              <div className="font-semibold">Shipment Already Dispatched</div>
              <p>
                This purchase order has been dispatched. Track status updates in the Shipments tab.
              </p>
            </div>
          ) : (
            <div className="space-y-3">
              {!isAcked && (
                <div className="bg-[#FFFBEB] border border-[#FDE68A] rounded p-3 text-xs text-[#92400E]">
                  Acknowledge packing instructions on the left before submitting dispatch.
                </div>
              )}

              <div className="grid grid-cols-2 gap-3">
                <div>
                  <label
                    htmlFor="sup-dispatch-qty"
                    className="block text-xs font-medium text-slate-700 mb-1"
                  >
                    Material Quantity ({po.unit}) *
                  </label>
                  <input
                    id="sup-dispatch-qty"
                    type="number"
                    min={1}
                    value={dispatchedQty}
                    onChange={(e) => setDispatchedQty(Number(e.target.value))}
                    className="w-full min-h-[44px] px-3 text-sm font-mono-tabular border border-slate-300 rounded"
                  />
                </div>
                <div>
                  <label
                    htmlFor="sup-pkg-count"
                    className="block text-xs font-medium text-slate-700 mb-1"
                  >
                    Package / Crate Count *
                  </label>
                  <input
                    id="sup-pkg-count"
                    type="number"
                    min={1}
                    value={packageCount}
                    onChange={(e) => setPackageCount(Number(e.target.value))}
                    className="w-full min-h-[44px] px-3 text-sm font-mono-tabular border border-slate-300 rounded"
                  />
                </div>
              </div>

              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                <div>
                  <label
                    htmlFor="sup-carrier"
                    className="block text-xs font-medium text-slate-700 mb-1"
                  >
                    Transporter / Carrier *
                  </label>
                  <input
                    id="sup-carrier"
                    type="text"
                    value={carrierName}
                    onChange={(e) => setCarrierName(e.target.value)}
                    className="w-full min-h-[44px] px-3 text-sm border border-slate-300 rounded"
                  />
                </div>
                <div>
                  <label
                    htmlFor="sup-vehicle"
                    className="block text-xs font-medium text-slate-700 mb-1"
                  >
                    Vehicle Registration No. *
                  </label>
                  <input
                    id="sup-vehicle"
                    type="text"
                    value={vehicleNumber}
                    onChange={(e) => setVehicleNumber(e.target.value)}
                    className="w-full min-h-[44px] px-3 text-sm font-mono-tabular border border-slate-300 rounded"
                  />
                </div>
              </div>

              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                <div>
                  <label
                    htmlFor="sup-driver"
                    className="block text-xs font-medium text-slate-700 mb-1"
                  >
                    Driver Full Name *
                  </label>
                  <input
                    id="sup-driver"
                    type="text"
                    value={driverName}
                    onChange={(e) => setDriverName(e.target.value)}
                    className="w-full min-h-[44px] px-3 text-sm border border-slate-300 rounded"
                  />
                </div>
                <div>
                  <label
                    htmlFor="sup-phone"
                    className="block text-xs font-medium text-slate-700 mb-1"
                  >
                    Driver Contact Phone *
                  </label>
                  <input
                    id="sup-phone"
                    type="text"
                    value={driverPhone}
                    onChange={(e) => setDriverPhone(e.target.value)}
                    className="w-full min-h-[44px] px-3 text-sm font-mono-tabular border border-slate-300 rounded"
                  />
                </div>
              </div>

              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                <div>
                  <label
                    htmlFor="sup-eta"
                    className="block text-xs font-medium text-slate-700 mb-1"
                  >
                    Expected Delivery Date *
                  </label>
                  <input
                    id="sup-eta"
                    type="date"
                    value={expectedDate}
                    onChange={(e) => setExpectedDate(e.target.value)}
                    className="w-full min-h-[44px] px-3 text-sm border border-slate-300 rounded"
                  />
                </div>
                <div>
                  <label
                    htmlFor="sup-doc"
                    className="block text-xs font-medium text-slate-700 mb-1"
                  >
                    Document Placeholder (Simulated Upload)
                  </label>
                  <div className="flex items-center gap-2">
                    <input
                      id="sup-doc"
                      type="text"
                      value={documentName}
                      onChange={(e) => setDocumentName(e.target.value)}
                      className="w-full min-h-[44px] px-3 text-xs font-mono-tabular border border-slate-300 rounded"
                    />
                    <span
                      className="min-h-[44px] px-2.5 bg-slate-100 border border-slate-200 rounded flex items-center text-slate-500 shrink-0"
                      title="Simulated document attachment"
                    >
                      <Upload className="w-4 h-4" aria-hidden="true" />
                    </span>
                  </div>
                </div>
              </div>

              {errors.length > 0 && (
                <div
                  role="alert"
                  className="bg-[#FEF2F2] border border-[#FECACA] rounded p-3 text-xs text-[#991B1B] space-y-1"
                >
                  <div className="font-semibold">Dispatch validation errors:</div>
                  <ul className="list-disc pl-4 space-y-0.5">
                    {errors.map((err) => (
                      <li key={err}>{err}</li>
                    ))}
                  </ul>
                </div>
              )}

              <button
                type="button"
                onClick={handleReviewDispatch}
                className="w-full min-h-[48px] bg-[#059669] hover:bg-[#047857] text-white text-sm font-semibold rounded inline-flex items-center justify-center gap-2 cursor-pointer"
              >
                <Truck className="w-4 h-4" aria-hidden="true" />
                <span>Submit Dispatch &amp; Generate ASN</span>
              </button>
            </div>
          )}
        </section>
      </div>

      <ConfirmationModal
        open={confirmOpen}
        title="Confirm Shipment Dispatch"
        description={`Transmit Advance Shipping Notice (ASN) for ${po.poNumber} to ${po.facility}?`}
        confirmLabel="Confirm Dispatch"
        variant="success"
        details={[
          { label: 'Quantity', value: `${dispatchedQty} ${po.unit} (${packageCount} pkgs)` },
          { label: 'Vehicle', value: vehicleNumber.toUpperCase() },
          { label: 'Carrier', value: carrierName },
        ]}
        onCancel={() => setConfirmOpen(false)}
        onConfirm={() => {
          const res = onSubmitDispatch({
            dispatchedQuantity: dispatchedQty,
            packageCount,
            carrierName,
            vehicleNumber,
            driverName,
            driverPhone,
            expectedDeliveryDate: expectedDate,
            documentName,
          });
          setConfirmOpen(false);
          if (!res.ok) setErrors(res.errors);
        }}
      />
    </div>
  );
}

export function SupplierShipmentsScreen() {
  const { currentUser, shipments, materials, selectedEntityId, setSelectedEntityId } = useAppState();
  const supplierId = currentUser.supplierId ?? 'SUP-01';
  const myShipments = useMemo(
    () => shipments.filter((s) => s.supplierId === supplierId),
    [shipments, supplierId]
  );

  const active = myShipments.find((s) => s.id === selectedEntityId) ?? null;

  if (active) {
    return (
      <div className="space-y-5">
        <button
          type="button"
          onClick={() => setSelectedEntityId(null)}
          className="min-h-[44px] px-3 py-2 bg-white border border-slate-200 rounded text-xs font-medium text-[#101C2C] inline-flex items-center gap-2 cursor-pointer"
        >
          <ArrowLeft className="w-4 h-4" aria-hidden="true" />
          <span>Back to Your Shipments</span>
        </button>

        <section className="bg-white border border-slate-200 rounded-lg p-5 space-y-4">
          <div className="flex flex-wrap items-center justify-between gap-2 border-b border-slate-100 pb-3">
            <div>
              <h1 className="font-display text-xl font-bold font-mono-tabular text-[#101C2C]">
                {active.shipmentRef}
              </h1>
              <p className="text-xs text-slate-500">
                PO {active.poNumber} · To {active.destinationFacility}
              </p>
            </div>
            <ShipmentStageBadge stage={active.stage} isDelayed={active.isDelayed} />
          </div>

          <div className="grid grid-cols-2 sm:grid-cols-3 gap-3 text-xs">
            <div>
              <div className="text-slate-500">Carrier</div>
              <div className="font-semibold text-[#101C2C]">{active.carrierName}</div>
            </div>
            <div>
              <div className="text-slate-500">Vehicle</div>
              <div className="font-mono-tabular font-semibold text-[#101C2C]">
                {active.vehicleNumber}
              </div>
            </div>
            <div>
              <div className="text-slate-500">POD / Dock</div>
              <div className="font-mono-tabular font-semibold text-[#101C2C]">
                {active.proofOfDeliveryRef ?? 'Pending arrival'}
              </div>
            </div>
          </div>

          <div className="pt-3 border-t border-slate-100 space-y-2">
            <h2 className="text-xs font-semibold text-[#101C2C]">Status History</h2>
            <ol className="space-y-2.5">
              {[...active.stageHistory].reverse().map((ev, idx) => (
                <li key={`${ev.stage}-${idx}`} className="text-xs flex items-start gap-2.5">
                  <div className="w-2 h-2 rounded-full bg-[#101C2C] mt-1.5 shrink-0" />
                  <div>
                    <div className="font-semibold text-[#101C2C]">{ev.stage}</div>
                    <div className="text-slate-600">{ev.note}</div>
                    <div className="text-[11px] text-slate-400 font-mono-tabular">
                      {formatDateTime(ev.timestamp)}
                    </div>
                  </div>
                </li>
              ))}
            </ol>
          </div>
        </section>
      </div>
    );
  }

  return (
    <div className="space-y-5">
      <div>
        <h1 className="font-display text-2xl font-bold text-[#101C2C]">Your Dispatched Shipments</h1>
        <p className="text-xs text-slate-500 mt-0.5">
          Showing only shipments belonging to your supplier account ({myShipments.length} records)
        </p>
      </div>

      {myShipments.length === 0 ? (
        <div className="bg-white border border-slate-200 rounded-lg p-10 text-center space-y-2">
          <Truck className="w-8 h-8 text-slate-300 mx-auto" aria-hidden="true" />
          <div className="text-sm font-semibold text-[#101C2C]">No shipments dispatched yet</div>
        </div>
      ) : (
        <div className="bg-white border border-slate-200 rounded-lg divide-y divide-slate-100">
          {myShipments.map((s) => {
            const item = s.items[0];
            const mat = materials.find((m) => m.id === item?.materialId);
            return (
              <button
                key={s.id}
                type="button"
                onClick={() => setSelectedEntityId(s.id)}
                className="w-full p-4 text-left hover:bg-slate-50 flex flex-col sm:flex-row sm:items-center justify-between gap-2 cursor-pointer"
              >
                <div className="space-y-1">
                  <div className="flex items-center gap-2">
                    <span className="font-mono-tabular text-sm font-bold text-[#101C2C]">
                      {s.shipmentRef}
                    </span>
                    <ShipmentStageBadge stage={s.stage} isDelayed={s.isDelayed} />
                  </div>
                  <div className="text-sm font-medium text-slate-800">
                    {mat?.name} · {item?.dispatchedQuantity} {item?.unit}
                  </div>
                  <div className="text-xs text-slate-500 font-mono-tabular">
                    {s.poNumber} · {s.vehicleNumber}
                  </div>
                </div>
                <div className="text-xs text-slate-500 font-mono-tabular">
                  ETA {formatShortDate(s.expectedDeliveryDate)}
                </div>
              </button>
            );
          })}
        </div>
      )}
    </div>
  );
}

export function SupplierProfileScreen() {
  const { currentUser, suppliers, visibleNotifications } = useAppState();
  const [roleModalOpen, setRoleModalOpen] = useState(false);

  const supplierId = currentUser.supplierId ?? 'SUP-01';
  const supplier = suppliers.find((s) => s.id === supplierId);

  return (
    <div className="space-y-5">
      <div>
        <h1 className="font-display text-2xl font-bold text-[#101C2C]">Supplier Profile</h1>
        <p className="text-xs text-slate-500 mt-0.5">
          Simulated external vendor session and account scope
        </p>
      </div>

      {supplier && (
        <section className="bg-white border border-slate-200 rounded-lg p-5 space-y-4">
          <div className="flex items-start justify-between gap-3 border-b border-slate-100 pb-4">
            <div className="flex items-center gap-3">
              <div className="w-11 h-11 rounded bg-[#101C2C] text-white flex items-center justify-center shrink-0">
                <Building2 className="w-5 h-5" aria-hidden="true" />
              </div>
              <div>
                <h2 className="font-display text-lg font-bold text-[#101C2C]">
                  {supplier.companyName}
                </h2>
                <p className="text-xs text-slate-500 font-mono-tabular">
                  {supplier.code} · {supplier.city}, {supplier.state}
                </p>
              </div>
            </div>
            <button
              type="button"
              onClick={() => setRoleModalOpen(true)}
              className="min-h-[42px] px-3.5 py-2 bg-[#101C2C] text-white text-xs font-medium rounded inline-flex items-center gap-1.5 cursor-pointer"
            >
              <UserCog className="w-4 h-4" aria-hidden="true" />
              <span>Switch Role</span>
            </button>
          </div>

          <dl className="grid grid-cols-1 sm:grid-cols-2 gap-3 text-xs">
            <div className="p-3 bg-slate-50 border border-slate-200 rounded">
              <dt className="text-slate-500">Contact Person</dt>
              <dd className="font-semibold text-[#101C2C] mt-0.5">{supplier.contactName}</dd>
            </div>
            <div className="p-3 bg-slate-50 border border-slate-200 rounded">
              <dt className="text-slate-500">Email &amp; Phone</dt>
              <dd className="font-semibold text-[#101C2C] mt-0.5">
                {supplier.contactEmail} · {supplier.contactPhone}
              </dd>
            </div>
          </dl>
        </section>
      )}

      <section className="bg-white border border-slate-200 rounded-lg overflow-hidden">
        <div className="px-5 py-3.5 border-b border-slate-200">
          <h2 className="text-sm font-semibold text-[#101C2C]">
            Discrepancy &amp; Compliance Notifications ({visibleNotifications.length})
          </h2>
        </div>
        <div className="divide-y divide-slate-100">
          {visibleNotifications.map((n) => (
            <div key={n.id} className="p-4 text-xs space-y-1">
              <div className="font-semibold text-[#101C2C]">{n.title}</div>
              <div className="text-slate-600">{n.message}</div>
              <div className="text-[11px] text-slate-400 font-mono-tabular">
                {formatDateTime(n.timestamp)}
              </div>
            </div>
          ))}
        </div>
      </section>

      <RoleSwitcherModal open={roleModalOpen} onClose={() => setRoleModalOpen(false)} />
    </div>
  );
}
