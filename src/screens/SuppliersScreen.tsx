import { useMemo, useState } from 'react';
import { ArrowLeft, Building2, Mail, Phone, Search } from 'lucide-react';
import { ShipmentStageBadge } from '../components/StatusBadge';
import { useAppState } from '../state/AppStateContext';
import { formatShortDate } from '../utils/format';

export function SuppliersScreen() {
  const { suppliers, shipments, selectedEntityId, setSelectedEntityId, navigateTo } = useAppState();
  const [query, setQuery] = useState('');
  const [statusFilter, setStatusFilter] = useState<'ALL' | 'Active' | 'Inactive'>('ALL');

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();
    return suppliers.filter((s) => {
      if (statusFilter !== 'ALL' && s.status !== statusFilter) return false;
      if (!q) return true;
      return (
        s.companyName.toLowerCase().includes(q) ||
        s.code.toLowerCase().includes(q) ||
        s.city.toLowerCase().includes(q) ||
        s.categories.some((c) => c.toLowerCase().includes(q))
      );
    });
  }, [suppliers, query, statusFilter]);

  const activeSupplier = useMemo(
    () => suppliers.find((s) => s.id === selectedEntityId) ?? null,
    [suppliers, selectedEntityId]
  );

  if (activeSupplier) {
    const supplierShipments = shipments.filter((s) => s.supplierId === activeSupplier.id);
    return (
      <div className="space-y-5">
        <button
          type="button"
          onClick={() => setSelectedEntityId(null)}
          className="min-h-[44px] px-3 py-2 bg-white border border-slate-200 rounded text-xs font-medium text-[#101C2C] hover:bg-slate-50 inline-flex items-center gap-2 cursor-pointer"
        >
          <ArrowLeft className="w-4 h-4" aria-hidden="true" />
          <span>Back to Suppliers</span>
        </button>

        <section className="bg-white border border-slate-200 rounded-lg p-5 space-y-4">
          <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2 border-b border-slate-100 pb-4">
            <div>
              <div className="text-xs font-mono-tabular text-slate-500">
                {activeSupplier.id} · {activeSupplier.code} · {activeSupplier.city}, {activeSupplier.state}
              </div>
              <h1 className="font-display text-xl sm:text-2xl font-bold text-[#101C2C] mt-1">
                {activeSupplier.companyName}
              </h1>
            </div>
            <span
              className={`self-start px-2.5 py-1 text-xs font-semibold rounded border ${
                activeSupplier.status === 'Active'
                  ? 'bg-[#ECFDF5] text-[#065F46] border-[#A7F3D0]'
                  : 'bg-slate-100 text-slate-600 border-slate-300'
              }`}
            >
              {activeSupplier.status}
            </span>
          </div>

          <div className="grid grid-cols-1 sm:grid-cols-3 gap-4 text-xs">
            <div className="p-3 bg-slate-50 border border-slate-200 rounded">
              <div className="text-slate-500">On-Time Delivery Rate</div>
              <div className="text-xl font-bold font-mono-tabular text-[#101C2C] mt-1">
                {activeSupplier.onTimeRatePercent}%
              </div>
            </div>
            <div className="p-3 bg-slate-50 border border-slate-200 rounded">
              <div className="text-slate-500">Quality Acceptance Rate</div>
              <div className="text-xl font-bold font-mono-tabular text-[#059669] mt-1">
                {activeSupplier.qualityAcceptancePercent}%
              </div>
            </div>
            <div className="p-3 bg-slate-50 border border-slate-200 rounded">
              <div className="text-slate-500">Historical Deliveries</div>
              <div className="text-xl font-bold font-mono-tabular text-[#101C2C] mt-1">
                {activeSupplier.totalDeliveries}
              </div>
            </div>
          </div>

          <div className="grid grid-cols-1 sm:grid-cols-2 gap-4 text-xs pt-1">
            <div className="space-y-1">
              <div className="text-slate-500">Primary Contact</div>
              <div className="font-semibold text-[#101C2C]">{activeSupplier.contactName}</div>
              <div className="flex items-center gap-1.5 text-slate-600">
                <Mail className="w-3.5 h-3.5" aria-hidden="true" />
                <span>{activeSupplier.contactEmail}</span>
              </div>
              <div className="flex items-center gap-1.5 text-slate-600 font-mono-tabular">
                <Phone className="w-3.5 h-3.5" aria-hidden="true" />
                <span>{activeSupplier.contactPhone}</span>
              </div>
            </div>
            <div className="space-y-1">
              <div className="text-slate-500">Supplied Material Categories</div>
              <div className="font-medium text-[#101C2C]">
                {activeSupplier.categories.join(' · ')}
              </div>
            </div>
          </div>
        </section>

        <section className="bg-white border border-slate-200 rounded-lg overflow-hidden">
          <div className="px-5 py-3.5 border-b border-slate-200">
            <h2 className="text-sm font-semibold text-[#101C2C]">
              Supplier Shipment Records ({supplierShipments.length})
            </h2>
          </div>
          {supplierShipments.length === 0 ? (
            <div className="p-6 text-center text-xs text-slate-500">
              No active shipments recorded for this supplier in the current window.
            </div>
          ) : (
            <div className="divide-y divide-slate-100">
              {supplierShipments.map((s) => (
                <button
                  key={s.id}
                  type="button"
                  onClick={() => navigateTo('shipments', s.id)}
                  className="w-full p-4 text-left hover:bg-slate-50 flex items-center justify-between gap-3 cursor-pointer"
                >
                  <div>
                    <div className="flex items-center gap-2">
                      <span className="font-mono-tabular text-sm font-semibold text-[#101C2C]">
                        {s.shipmentRef}
                      </span>
                      <ShipmentStageBadge stage={s.stage} isDelayed={s.isDelayed} />
                    </div>
                    <div className="text-xs text-slate-500 mt-1">
                      PO {s.poNumber} · {s.destinationFacility}
                    </div>
                  </div>
                  <div className="text-xs text-slate-500 font-mono-tabular">
                    {formatShortDate(s.dispatchDate)}
                  </div>
                </button>
              ))}
            </div>
          )}
        </section>
      </div>
    );
  }

  return (
    <div className="space-y-5">
      <div>
        <h1 className="font-display text-2xl font-bold text-[#101C2C]">Supplier Management</h1>
        <p className="text-xs text-slate-500 mt-0.5">
          Approved automotive component vendors, delivery KPIs, and shipment history
        </p>
      </div>

      <div className="bg-white border border-slate-200 rounded-lg p-3.5 flex flex-col sm:flex-row gap-3">
        <div className="relative flex-1">
          <Search className="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" aria-hidden="true" />
          <input
            type="search"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder="Search vendor name, code, city, or category..."
            aria-label="Search suppliers"
            className="w-full min-h-[44px] pl-9 pr-3 text-sm bg-slate-50 border border-slate-200 rounded focus:bg-white focus:outline-none focus:ring-2 focus:ring-[#101C2C]"
          />
        </div>
        <div className="inline-flex bg-slate-100 p-1 rounded">
          {(['ALL', 'Active', 'Inactive'] as const).map((st) => (
            <button
              key={st}
              type="button"
              onClick={() => setStatusFilter(st)}
              className={`min-h-[36px] px-3 text-xs font-medium rounded cursor-pointer ${
                statusFilter === st ? 'bg-white text-[#101C2C] shadow-xs' : 'text-slate-600'
              }`}
            >
              {st}
            </button>
          ))}
        </div>
      </div>

      {filtered.length === 0 ? (
        <div className="bg-white border border-slate-200 rounded-lg p-10 text-center space-y-2">
          <Building2 className="w-8 h-8 text-slate-300 mx-auto" aria-hidden="true" />
          <div className="text-sm font-semibold text-[#101C2C]">No suppliers match filter</div>
        </div>
      ) : (
        <div className="bg-white border border-slate-200 rounded-lg divide-y divide-slate-100">
          {filtered.map((sup) => (
            <button
              key={sup.id}
              type="button"
              onClick={() => setSelectedEntityId(sup.id)}
              className="w-full p-4 text-left hover:bg-slate-50 transition-colors flex flex-col sm:flex-row sm:items-center justify-between gap-3 cursor-pointer"
            >
              <div className="space-y-1">
                <div className="flex flex-wrap items-center gap-2 text-xs text-slate-500 font-mono-tabular">
                  <span className="font-semibold text-[#101C2C]">{sup.code}</span>
                  <span aria-hidden="true">·</span>
                  <span>{sup.city}, {sup.state}</span>
                  <span aria-hidden="true">·</span>
                  <span className={sup.status === 'Active' ? 'text-[#059669] font-semibold' : 'text-slate-500'}>
                    {sup.status}
                  </span>
                </div>
                <div className="text-sm font-semibold text-[#101C2C]">{sup.companyName}</div>
                <div className="text-xs text-slate-500">{sup.categories.join(' · ')}</div>
              </div>
              <div className="flex items-center gap-5 text-xs font-mono-tabular shrink-0">
                <div>
                  <div className="text-slate-400">OTD</div>
                  <div className="font-bold text-[#101C2C]">{sup.onTimeRatePercent}%</div>
                </div>
                <div>
                  <div className="text-slate-400">QC Pass</div>
                  <div className="font-bold text-[#059669]">{sup.qualityAcceptancePercent}%</div>
                </div>
                <div>
                  <div className="text-slate-400">Deliveries</div>
                  <div className="font-bold text-[#101C2C]">{sup.totalDeliveries}</div>
                </div>
              </div>
            </button>
          ))}
        </div>
      )}
    </div>
  );
}
