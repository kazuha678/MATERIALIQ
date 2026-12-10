import { useMemo, useState } from 'react';
import {
  AlertTriangle,
  ArrowLeft,
  CheckCircle2,
  ClipboardCheck,
  FileText,
  Info,
  Search,
  Truck,
} from 'lucide-react';
import { ConfirmationModal } from '../components/ConfirmationModal';
import { ShipmentStageBadge } from '../components/StatusBadge';
import { SHIPMENT_STAGE_ORDER, filterShipments } from '../domain/rules';
import { useAppState } from '../state/AppStateContext';
import type { ShipmentStage } from '../types/domain';
import { formatDateTime, formatShortDate } from '../utils/format';

export function ShipmentsScreen() {
  const {
    shipments,
    suppliers,
    materials,
    inspections,
    permissions,
    selectedEntityId,
    setSelectedEntityId,
    navigateTo,
    recordShipmentArrival,
    reportShipmentDelay,
  } = useAppState();

  const [query, setQuery] = useState('');
  const [stageFilter, setStageFilter] = useState<ShipmentStage | 'ALL'>('ALL');
  const [onlyDelayed, setOnlyDelayed] = useState(false);

  const [dockBay, setDockBay] = useState('Dock 02');
  const [podNote, setPodNote] = useState('');
  const [arrivalConfirmOpen, setArrivalConfirmOpen] = useState(false);

  const [delayModalOpen, setDelayModalOpen] = useState(false);
  const [delayReason, setDelayReason] = useState('');
  const [delayEta, setDelayEta] = useState('2026-12-03');
  const [delayError, setDelayError] = useState('');

  const filtered = useMemo(
    () =>
      filterShipments(shipments, {
        query,
        stage: stageFilter,
        onlyDelayed,
      }),
    [shipments, query, stageFilter, onlyDelayed]
  );

  const activeShipment = useMemo(
    () => shipments.find((s) => s.id === selectedEntityId) ?? null,
    [shipments, selectedEntityId]
  );

  if (activeShipment) {
    const supplier = suppliers.find((s) => s.id === activeShipment.supplierId);
    const linkedInspection = inspections.find((i) => i.shipmentId === activeShipment.id);
    const canLogArrival =
      permissions.canRecordArrival &&
      ['Dispatched', 'In Transit', 'Arrived'].includes(activeShipment.stage);

    return (
      <div className="space-y-5">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <button
            type="button"
            onClick={() => setSelectedEntityId(null)}
            className="min-h-[44px] px-3 py-2 bg-white border border-slate-200 rounded text-xs font-medium text-[#101C2C] hover:bg-slate-50 inline-flex items-center gap-2 cursor-pointer"
          >
            <ArrowLeft className="w-4 h-4" aria-hidden="true" />
            <span>All Shipments</span>
          </button>

          <div className="flex flex-wrap items-center gap-2">
            {permissions.canReportDelay &&
              activeShipment.stage !== 'Closed' &&
              activeShipment.stage !== 'Rejected' && (
                <button
                  type="button"
                  onClick={() => {
                    setDelayReason(activeShipment.delayReason ?? '');
                    setDelayError('');
                    setDelayModalOpen(true);
                  }}
                  className="min-h-[44px] px-3.5 py-2 bg-white border border-slate-300 text-slate-700 hover:bg-slate-50 rounded text-xs font-medium inline-flex items-center gap-1.5 cursor-pointer"
                >
                  <AlertTriangle className="w-4 h-4 text-[#D97706]" aria-hidden="true" />
                  <span>Report Delay</span>
                </button>
              )}

            {linkedInspection && (
              <button
                type="button"
                onClick={() => navigateTo('inspections', linkedInspection.id)}
                className="min-h-[44px] px-3.5 py-2 bg-[#101C2C] text-white hover:bg-[#1E2E46] rounded text-xs font-medium inline-flex items-center gap-1.5 cursor-pointer"
              >
                <ClipboardCheck className="w-4 h-4" aria-hidden="true" />
                <span>Open QC Inspection ({linkedInspection.decision})</span>
              </button>
            )}
          </div>
        </div>

        {/* Shipment Summary Header */}
        <section className="bg-white border border-slate-200 rounded-lg p-5 space-y-4">
          <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 border-b border-slate-100 pb-4">
            <div>
              <div className="flex flex-wrap items-center gap-2.5">
                <h1 className="font-display text-xl sm:text-2xl font-bold font-mono-tabular text-[#101C2C]">
                  {activeShipment.shipmentRef}
                </h1>
                <ShipmentStageBadge
                  stage={activeShipment.stage}
                  isDelayed={activeShipment.isDelayed}
                />
              </div>
              <p className="text-xs text-slate-500 mt-1">
                PO <span className="font-mono-tabular">{activeShipment.poNumber}</span> ·{' '}
                {supplier?.companyName} · To {activeShipment.destinationFacility}
              </p>
            </div>
            <div className="text-xs text-slate-600 sm:text-right">
              <div>Dispatched: {formatShortDate(activeShipment.dispatchDate)}</div>
              <div className="font-medium text-[#101C2C]">
                Expected Delivery: {formatShortDate(activeShipment.expectedDeliveryDate)}
              </div>
            </div>
          </div>

          {activeShipment.isDelayed && (
            <div className="bg-[#FEF2F2] border border-[#FECACA] rounded p-3.5 flex items-start gap-2.5 text-xs text-[#991B1B]">
              <AlertTriangle className="w-4 h-4 shrink-0 mt-0.5" aria-hidden="true" />
              <div>
                <div className="font-semibold">Transit Delay Flagged</div>
                <p className="mt-0.5">{activeShipment.delayReason}</p>
              </div>
            </div>
          )}

          {/* Carrier & Vehicle Grid */}
          <div className="grid grid-cols-2 sm:grid-cols-4 gap-4 text-xs">
            <div>
              <div className="text-slate-500">Carrier / Transporter</div>
              <div className="font-semibold text-[#101C2C] mt-0.5">
                {activeShipment.carrierName}
              </div>
            </div>
            <div>
              <div className="text-slate-500">Vehicle Registration</div>
              <div className="font-semibold font-mono-tabular text-[#101C2C] mt-0.5">
                {activeShipment.vehicleNumber}
              </div>
            </div>
            <div>
              <div className="text-slate-500">Driver Contact</div>
              <div className="font-semibold text-[#101C2C] mt-0.5">
                {activeShipment.driverName} · {activeShipment.driverPhone}
              </div>
            </div>
            <div>
              <div className="text-slate-500">Proof of Delivery / Dock</div>
              <div className="font-semibold text-[#101C2C] mt-0.5 font-mono-tabular">
                {activeShipment.proofOfDeliveryRef
                  ? `${activeShipment.proofOfDeliveryRef} (${activeShipment.dockBay})`
                  : 'Awaiting arrival'}
              </div>
            </div>
          </div>

          <div className="bg-slate-50 border border-slate-200 rounded p-3 flex items-center gap-2 text-xs text-slate-600">
            <Info className="w-4 h-4 text-[#1D4ED8] shrink-0" aria-hidden="true" />
            <span>
              Stage-based milestone tracking (checkpoint logs only — no live GPS telemetry simulated).
            </span>
          </div>
        </section>

        {/* Warehouse Arrival Action Card */}
        {canLogArrival && (
          <section className="bg-white border border-slate-200 rounded-lg p-5 space-y-4">
            <h2 className="text-sm font-semibold text-[#101C2C]">
              Record Receiving Dock Arrival (Warehouse Operator)
            </h2>
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div>
                <label
                  htmlFor="dock-bay-select"
                  className="block text-xs font-medium text-slate-700 mb-1"
                >
                  Receiving Dock Bay
                </label>
                <select
                  id="dock-bay-select"
                  value={dockBay}
                  onChange={(e) => setDockBay(e.target.value)}
                  className="w-full min-h-[44px] px-3 text-sm bg-white border border-slate-300 rounded focus:outline-none focus:ring-2 focus:ring-[#101C2C]"
                >
                  <option value="Dock 01">Dock 01 — Heavy Forgings</option>
                  <option value="Dock 02">Dock 02 — Axle &amp; Drivetrain</option>
                  <option value="Dock 03">Dock 03 — Castings &amp; Machining</option>
                  <option value="Dock 04">Dock 04 — Standard Pallet Intake</option>
                </select>
              </div>
              <div>
                <label
                  htmlFor="pod-note-input"
                  className="block text-xs font-medium text-slate-700 mb-1"
                >
                  Proof of Delivery / Unloading Remarks
                </label>
                <input
                  id="pod-note-input"
                  type="text"
                  value={podNote}
                  onChange={(e) => setPodNote(e.target.value)}
                  placeholder="e.g., 10 sealed pallets unloaded intact"
                  className="w-full min-h-[44px] px-3 text-sm bg-white border border-slate-300 rounded focus:outline-none focus:ring-2 focus:ring-[#101C2C]"
                />
              </div>
            </div>
            <div className="flex justify-end">
              <button
                type="button"
                onClick={() => setArrivalConfirmOpen(true)}
                className="min-h-[44px] px-5 py-2.5 bg-[#059669] hover:bg-[#047857] text-white text-sm font-medium rounded inline-flex items-center gap-2 cursor-pointer"
              >
                <CheckCircle2 className="w-4 h-4" aria-hidden="true" />
                <span>Confirm Arrival &amp; Queue QC Inspection</span>
              </button>
            </div>
          </section>
        )}

        {/* Materials Manifest & Documents */}
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-6">
          <section className="lg:col-span-7 bg-white border border-slate-200 rounded-lg p-5 space-y-3">
            <h2 className="text-sm font-semibold text-[#101C2C]">Manifest Materials &amp; Quantities</h2>
            <div className="divide-y divide-slate-100">
              {activeShipment.items.map((item) => {
                const mat = materials.find((m) => m.id === item.materialId);
                return (
                  <div key={item.id} className="py-3 flex flex-col sm:flex-row sm:items-center justify-between gap-2">
                    <div>
                      <div className="text-sm font-semibold text-[#101C2C]">
                        {mat?.name ?? item.materialId}
                      </div>
                      <div className="text-xs text-slate-500 font-mono-tabular">
                        {mat?.materialCode} · {item.packageCount} pkgs · {item.qrIdentifier}
                      </div>
                    </div>
                    <div className="flex items-center gap-4 text-xs font-mono-tabular">
                      <div>
                        <span className="text-slate-500">Expected:</span>{' '}
                        <span className="font-semibold">
                          {item.expectedQuantity} {item.unit}
                        </span>
                      </div>
                      <div>
                        <span className="text-slate-500">Dispatched:</span>{' '}
                        <span className="font-semibold">
                          {item.dispatchedQuantity} {item.unit}
                        </span>
                      </div>
                      {item.acceptedQuantity > 0 && (
                        <div className="text-[#059669] font-semibold">
                          Accepted: {item.acceptedQuantity}
                        </div>
                      )}
                    </div>
                  </div>
                );
              })}
            </div>

            {activeShipment.documents.length > 0 && (
              <div className="pt-3 border-t border-slate-100 space-y-2">
                <div className="text-xs font-medium text-slate-500">Attached Transit Documents (Simulated)</div>
                <div className="flex flex-wrap gap-2">
                  {activeShipment.documents.map((doc) => (
                    <span
                      key={doc}
                      className="inline-flex items-center gap-1.5 px-2.5 py-1.5 bg-slate-50 border border-slate-200 rounded text-xs text-slate-700 font-mono-tabular"
                    >
                      <FileText className="w-3.5 h-3.5 text-slate-400" aria-hidden="true" />
                      <span>{doc}</span>
                    </span>
                  ))}
                </div>
              </div>
            )}
          </section>

          {/* 11-Stage Status Timeline */}
          <section className="lg:col-span-5 bg-white border border-slate-200 rounded-lg p-5 space-y-4">
            <h2 className="text-sm font-semibold text-[#101C2C]">11-Stage Traceability Timeline</h2>
            <div className="flex flex-wrap gap-1.5 pb-3 border-b border-slate-100">
              {SHIPMENT_STAGE_ORDER.map((stageName) => {
                const reached = activeShipment.stageHistory.some((h) => h.stage === stageName);
                const isCurrent = activeShipment.stage === stageName;
                return (
                  <span
                    key={stageName}
                    className={`px-2 py-1 rounded text-[11px] font-medium border ${
                      isCurrent
                        ? 'bg-[#101C2C] text-white border-[#101C2C]'
                        : reached
                        ? 'bg-emerald-50 text-emerald-800 border-emerald-200'
                        : 'bg-slate-50 text-slate-400 border-slate-200'
                    }`}
                  >
                    {stageName}
                  </span>
                );
              })}
            </div>

            <ol className="space-y-3">
              {[...activeShipment.stageHistory].reverse().map((ev, idx) => (
                <li key={`${ev.stage}-${idx}`} className="flex items-start gap-3 text-xs">
                  <div className="w-2 h-2 rounded-full bg-[#101C2C] mt-1.5 shrink-0" />
                  <div className="space-y-0.5">
                    <div className="font-semibold text-[#101C2C]">
                      {ev.stage} · <span className="font-normal text-slate-500">{ev.actor}</span>
                    </div>
                    <div className="text-slate-600">{ev.note}</div>
                    <div className="text-[11px] text-slate-400 font-mono-tabular">
                      {formatDateTime(ev.timestamp)}
                    </div>
                  </div>
                </li>
              ))}
            </ol>
          </section>
        </div>

        <ConfirmationModal
          open={arrivalConfirmOpen}
          title="Confirm Shipment Arrival"
          description={`Log arrival for ${activeShipment.shipmentRef} at ${dockBay} and route materials to the Incoming Quality Inspection queue?`}
          confirmLabel="Confirm Arrival"
          variant="success"
          details={[
            { label: 'Shipment', value: activeShipment.shipmentRef },
            { label: 'Dock Bay', value: dockBay },
            { label: 'Vehicle', value: activeShipment.vehicleNumber },
          ]}
          onCancel={() => setArrivalConfirmOpen(false)}
          onConfirm={() => {
            recordShipmentArrival(activeShipment.id, dockBay, podNote);
            setArrivalConfirmOpen(false);
            setPodNote('');
          }}
        />

        {delayModalOpen && (
          <div
            className="fixed inset-0 z-50 flex items-end sm:items-center justify-center bg-[#101C2C]/60 p-0 sm:p-4"
            role="dialog"
            aria-modal="true"
            aria-labelledby="delay-modal-title"
          >
            <div className="w-full sm:max-w-md bg-white rounded-t-xl sm:rounded-lg border border-slate-200 p-5 space-y-4">
              <h3 id="delay-modal-title" className="text-base font-semibold text-[#101C2C]">
                Report Transit Delay — {activeShipment.shipmentRef}
              </h3>
              <div className="space-y-3">
                <div>
                  <label htmlFor="delay-reason" className="block text-xs font-medium text-slate-700 mb-1">
                    Delay Reason *
                  </label>
                  <textarea
                    id="delay-reason"
                    rows={3}
                    value={delayReason}
                    onChange={(e) => setDelayReason(e.target.value)}
                    placeholder="State cause of transit or dispatch delay..."
                    className="w-full p-2.5 text-sm border border-slate-300 rounded focus:outline-none focus:ring-2 focus:ring-[#101C2C]"
                  />
                </div>
                <div>
                  <label htmlFor="delay-eta" className="block text-xs font-medium text-slate-700 mb-1">
                    Revised Expected Delivery Date
                  </label>
                  <input
                    id="delay-eta"
                    type="date"
                    value={delayEta}
                    onChange={(e) => setDelayEta(e.target.value)}
                    className="w-full min-h-[44px] px-3 text-sm border border-slate-300 rounded"
                  />
                </div>
                {delayError && (
                  <p className="text-xs text-[#DC2626] font-medium">{delayError}</p>
                )}
              </div>
              <div className="flex justify-end gap-2">
                <button
                  type="button"
                  onClick={() => setDelayModalOpen(false)}
                  className="min-h-[44px] px-4 text-sm border border-slate-300 rounded text-slate-700"
                >
                  Cancel
                </button>
                <button
                  type="button"
                  onClick={() => {
                    if (!delayReason.trim()) {
                      setDelayError('Enter a delay reason before submitting.');
                      return;
                    }
                    reportShipmentDelay(activeShipment.id, delayReason, delayEta);
                    setDelayModalOpen(false);
                  }}
                  className="min-h-[44px] px-4 text-sm bg-[#DC2626] text-white font-medium rounded"
                >
                  Submit Delay Alert
                </button>
              </div>
            </div>
          </div>
        )}
      </div>
    );
  }

  return (
    <div className="space-y-5">
      <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-3">
        <div>
          <h1 className="font-display text-2xl font-bold text-[#101C2C]">Shipment Tracking</h1>
          <p className="text-xs text-slate-500 mt-0.5">
            Stage-based inbound logistics and receiving bay status ({filtered.length} records)
          </p>
        </div>
      </div>

      {/* Search & Filters */}
      <div className="bg-white border border-slate-200 rounded-lg p-3.5 flex flex-col md:flex-row gap-3">
        <div className="relative flex-1">
          <Search className="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" aria-hidden="true" />
          <input
            type="search"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder="Search by Shipment Ref, PO, facility, carrier, or vehicle..."
            aria-label="Search shipments"
            className="w-full min-h-[44px] pl-9 pr-3 text-sm bg-slate-50 border border-slate-200 rounded focus:bg-white focus:outline-none focus:ring-2 focus:ring-[#101C2C]"
          />
        </div>
        <select
          aria-label="Filter by shipment stage"
          value={stageFilter}
          onChange={(e) => setStageFilter(e.target.value as ShipmentStage | 'ALL')}
          className="min-h-[44px] px-3 text-sm bg-white border border-slate-200 rounded focus:outline-none focus:ring-2 focus:ring-[#101C2C]"
        >
          <option value="ALL">All Stages</option>
          {SHIPMENT_STAGE_ORDER.map((stage) => (
            <option key={stage} value={stage}>
              {stage}
            </option>
          ))}
        </select>
        <button
          type="button"
          onClick={() => setOnlyDelayed((v) => !v)}
          className={`min-h-[44px] px-3.5 text-xs font-medium rounded border transition-colors cursor-pointer ${
            onlyDelayed
              ? 'bg-[#FEF2F2] border-[#FECACA] text-[#991B1B]'
              : 'bg-white border-slate-200 text-slate-700 hover:bg-slate-50'
          }`}
        >
          Delayed Only
        </button>
      </div>

      {/* Shipment List */}
      {filtered.length === 0 ? (
        <div className="bg-white border border-slate-200 rounded-lg p-10 text-center space-y-2">
          <Truck className="w-8 h-8 text-slate-300 mx-auto" aria-hidden="true" />
          <div className="text-sm font-semibold text-[#101C2C]">No shipments found</div>
          <p className="text-xs text-slate-500">Adjust your search query or clear stage filters.</p>
        </div>
      ) : (
        <div className="bg-white border border-slate-200 rounded-lg divide-y divide-slate-100 overflow-hidden">
          {filtered.map((shipment) => {
            const supplier = suppliers.find((s) => s.id === shipment.supplierId);
            const firstItem = shipment.items[0];
            const material = materials.find((m) => m.id === firstItem?.materialId);
            return (
              <button
                key={shipment.id}
                type="button"
                onClick={() => setSelectedEntityId(shipment.id)}
                className="w-full p-4 text-left hover:bg-slate-50 transition-colors flex flex-col sm:flex-row sm:items-center justify-between gap-3 cursor-pointer"
              >
                <div className="space-y-1 min-w-0">
                  <div className="flex flex-wrap items-center gap-2">
                    <span className="font-mono-tabular text-sm font-bold text-[#101C2C]">
                      {shipment.shipmentRef}
                    </span>
                    <ShipmentStageBadge stage={shipment.stage} isDelayed={shipment.isDelayed} />
                    {shipment.isDelayed && (
                      <span className="text-xs font-medium text-[#DC2626]">Delayed</span>
                    )}
                  </div>
                  <div className="text-sm font-medium text-slate-800 truncate">
                    {material?.name} ·{' '}
                    <span className="font-mono-tabular">
                      {firstItem?.dispatchedQuantity} {firstItem?.unit}
                    </span>
                  </div>
                  <div className="text-xs text-slate-500 flex flex-wrap items-center gap-x-2">
                    <span>{supplier?.companyName}</span>
                    <span aria-hidden="true">·</span>
                    <span className="font-mono-tabular">{shipment.vehicleNumber}</span>
                    <span aria-hidden="true">·</span>
                    <span>{shipment.destinationFacility}</span>
                  </div>
                </div>
                <div className="text-xs text-slate-500 sm:text-right shrink-0">
                  <div>ETA: {formatShortDate(shipment.expectedDeliveryDate)}</div>
                  <div className="font-mono-tabular text-[#101C2C] font-medium mt-0.5">
                    {shipment.poNumber}
                  </div>
                </div>
              </button>
            );
          })}
        </div>
      )}
    </div>
  );
}
