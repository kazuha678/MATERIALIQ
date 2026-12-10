import { useMemo, useState } from 'react';
import {
  AlertTriangle,
  ArrowRight,
  CheckCircle2,
  MapPin,
  Search,
  ShieldAlert,
  Warehouse,
} from 'lucide-react';
import { InventoryStatusBadge } from '../components/StatusBadge';
import { ASSETS, STORAGE_LOCATIONS } from '../data/mockData';
import { useAppState } from '../state/AppStateContext';
import type { InventoryRecord } from '../types/domain';
import { formatDateTime } from '../utils/format';

export function WarehouseScreen() {
  const { inventory, materials, movements, permissions, assignWarehousePutaway } = useAppState();

  const [tab, setTab] = useState<'available' | 'pending_putaway' | 'quarantined' | 'movements'>(
    'pending_putaway'
  );
  const [query, setQuery] = useState('');
  const [selectedPutawayItem, setSelectedPutawayItem] = useState<InventoryRecord | null>(null);
  const [selectedBin, setSelectedBin] = useState(STORAGE_LOCATIONS[0]);
  const [putawayNote, setPutawayNote] = useState('');

  const availableRecords = useMemo(
    () => inventory.filter((r) => r.status === 'available'),
    [inventory]
  );
  const pendingPutawayRecords = useMemo(
    () => inventory.filter((r) => r.status === 'pending_putaway'),
    [inventory]
  );
  const quarantinedRecords = useMemo(
    () => inventory.filter((r) => r.status === 'quarantined'),
    [inventory]
  );

  const filterByQuery = (rows: InventoryRecord[]) => {
    const q = query.trim().toLowerCase();
    if (!q) return rows;
    return rows.filter((r) => {
      const mat = materials.find((m) => m.id === r.materialId);
      return (
        r.shipmentRef.toLowerCase().includes(q) ||
        r.storageLocation.toLowerCase().includes(q) ||
        (mat?.name.toLowerCase().includes(q) ?? false) ||
        (mat?.materialCode.toLowerCase().includes(q) ?? false)
      );
    });
  };

  const openPutawayDialog = (rec: InventoryRecord) => {
    const mat = materials.find((m) => m.id === rec.materialId);
    setSelectedBin(mat?.defaultStorageLocation ?? STORAGE_LOCATIONS[0]);
    setPutawayNote('');
    setSelectedPutawayItem(rec);
  };

  return (
    <div className="space-y-5">
      <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-3">
        <div>
          <h1 className="font-display text-2xl font-bold text-[#101C2C]">Warehouse Management</h1>
          <p className="text-xs text-slate-500 mt-0.5">
            Bin putaway, verified available stock, and strict quarantine segregation
          </p>
        </div>
      </div>

      {/* Summary Banner with Facility Image */}
      <section className="bg-white border border-slate-200 rounded-lg overflow-hidden grid grid-cols-1 md:grid-cols-12">
        <div className="md:col-span-4 h-40 md:h-auto">
          <img
            src={ASSETS.warehouseBay}
            alt="Ennore receiving bay and high-bay pallet racking facility"
            referrerPolicy="no-referrer"
            className="w-full h-full object-cover bg-slate-100"
          />
        </div>
        <div className="md:col-span-8 p-4 sm:p-5 grid grid-cols-3 gap-4 items-center">
          <div>
            <div className="text-xs text-slate-500">Verified Available</div>
            <div className="text-2xl font-bold font-mono-tabular text-[#059669] mt-1">
              {availableRecords.reduce((sum, r) => sum + r.quantity, 0)}
            </div>
            <div className="text-[11px] text-slate-500">
              {availableRecords.length} active {availableRecords.length === 1 ? 'bin' : 'bins'}
            </div>
          </div>
          <div>
            <div className="text-xs text-slate-500">Pending Putaway</div>
            <div className="text-2xl font-bold font-mono-tabular text-[#D97706] mt-1">
              {pendingPutawayRecords.reduce((sum, r) => sum + r.quantity, 0)}
            </div>
            <div className="text-[11px] text-slate-500">
              {pendingPutawayRecords.length} cleared{' '}
              {pendingPutawayRecords.length === 1 ? 'lot' : 'lots'}
            </div>
          </div>
          <div>
            <div className="text-xs text-slate-500">Quarantined / Blocked</div>
            <div className="text-2xl font-bold font-mono-tabular text-[#DC2626] mt-1">
              {quarantinedRecords.reduce((sum, r) => sum + r.quantity, 0)}
            </div>
            <div className="text-[11px] text-slate-500">Excluded from available stock</div>
          </div>
        </div>
      </section>

      {/* Tabs & Search */}
      <div className="flex flex-col md:flex-row gap-3 items-stretch md:items-center justify-between">
        <div className="flex flex-wrap gap-1 bg-slate-200/70 p-1 rounded">
          {(
            [
              { id: 'pending_putaway', label: `Pending Putaway (${pendingPutawayRecords.length})` },
              { id: 'available', label: `Available Stock (${availableRecords.length})` },
              { id: 'quarantined', label: `Quarantined (${quarantinedRecords.length})` },
              { id: 'movements', label: `Movements (${movements.length})` },
            ] as const
          ).map((t) => (
            <button
              key={t.id}
              type="button"
              onClick={() => setTab(t.id)}
              className={`min-h-[38px] px-3 text-xs font-medium rounded whitespace-nowrap transition-colors cursor-pointer ${
                tab === t.id ? 'bg-white text-[#101C2C] shadow-xs' : 'text-slate-600'
              }`}
            >
              {t.label}
            </button>
          ))}
        </div>

        {tab !== 'movements' && (
          <div className="relative w-full md:w-72">
            <Search className="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" aria-hidden="true" />
            <input
              type="search"
              value={query}
              onChange={(e) => setQuery(e.target.value)}
              placeholder="Filter material, bin, or shipment..."
              aria-label="Filter warehouse inventory"
              className="w-full min-h-[42px] pl-9 pr-3 text-xs bg-white border border-slate-200 rounded"
            />
          </div>
        )}
      </div>

      {/* Tab Content */}
      {tab === 'movements' ? (
        <div className="bg-white border border-slate-200 rounded-lg divide-y divide-slate-100">
          {movements.map((mov) => {
            const mat = materials.find((m) => m.id === mov.materialId);
            return (
              <div
                key={mov.id}
                className="p-4 flex flex-col sm:flex-row sm:items-center justify-between gap-2 text-xs"
              >
                <div className="space-y-1">
                  <div className="flex items-center gap-2">
                    <span className="font-semibold text-[#101C2C]">{mov.movementType}</span>
                    <span className="font-mono-tabular text-slate-500">· {mov.shipmentRef}</span>
                  </div>
                  <div className="text-sm font-medium text-slate-800">
                    {mat?.name} ({mov.quantity} {mov.unit})
                  </div>
                  <div className="text-slate-500 font-mono-tabular inline-flex items-center gap-1.5">
                    <span>{mov.fromLocation}</span>
                    <ArrowRight className="w-3.5 h-3.5" aria-hidden="true" />
                    <span className="text-[#101C2C] font-semibold">{mov.toLocation}</span>
                  </div>
                  <div className="text-slate-500">{mov.note}</div>
                </div>
                <div className="text-slate-500 sm:text-right font-mono-tabular">
                  <div>{mov.performedBy}</div>
                  <div>{formatDateTime(mov.timestamp)}</div>
                </div>
              </div>
            );
          })}
        </div>
      ) : (
        <div className="space-y-3">
          {tab === 'quarantined' && (
            <div className="bg-[#FEF2F2] border border-[#FECACA] rounded-lg p-3.5 flex items-center gap-2.5 text-xs text-[#991B1B]">
              <ShieldAlert className="w-4 h-4 shrink-0" aria-hidden="true" />
              <span>
                Strict Quarantine Enforcement: Rejected or unverified quantities are isolated here
                and can never appear in Available Stock.
              </span>
            </div>
          )}

          {filterByQuery(
            tab === 'available'
              ? availableRecords
              : tab === 'pending_putaway'
              ? pendingPutawayRecords
              : quarantinedRecords
          ).length === 0 ? (
            <div className="bg-white border border-slate-200 rounded-lg p-10 text-center space-y-2">
              <Warehouse className="w-8 h-8 text-slate-300 mx-auto" aria-hidden="true" />
              <div className="text-sm font-semibold text-[#101C2C]">No inventory lots in this view</div>
            </div>
          ) : (
            <div className="bg-white border border-slate-200 rounded-lg divide-y divide-slate-100">
              {filterByQuery(
                tab === 'available'
                  ? availableRecords
                  : tab === 'pending_putaway'
                  ? pendingPutawayRecords
                  : quarantinedRecords
              ).map((rec) => {
                const mat = materials.find((m) => m.id === rec.materialId);
                return (
                  <div
                    key={rec.id}
                    className="p-4 flex flex-col sm:flex-row sm:items-center justify-between gap-3"
                  >
                    <div className="space-y-1 min-w-0">
                      <div className="flex flex-wrap items-center gap-2">
                        <span className="font-mono-tabular text-xs font-semibold text-slate-500">
                          {mat?.materialCode} · {rec.shipmentRef}
                        </span>
                        <InventoryStatusBadge status={rec.status} />
                      </div>
                      <div className="text-sm font-semibold text-[#101C2C]">{mat?.name}</div>
                      <div className="text-xs text-slate-600 flex flex-wrap items-center gap-x-2">
                        <span className="inline-flex items-center gap-1 font-mono-tabular">
                          <MapPin className="w-3.5 h-3.5 text-slate-400" aria-hidden="true" />
                          {rec.storageLocation}
                        </span>
                        <span aria-hidden="true">·</span>
                        <span>{rec.facility}</span>
                      </div>
                      {rec.discrepancyNote && (
                        <div className="text-xs text-[#991B1B] flex items-center gap-1.5 pt-0.5">
                          <AlertTriangle className="w-3.5 h-3.5 shrink-0" aria-hidden="true" />
                          <span>{rec.discrepancyNote}</span>
                        </div>
                      )}
                    </div>

                    <div className="flex items-center justify-between sm:justify-end gap-4 shrink-0">
                      <div className="text-right font-mono-tabular">
                        <div className="text-base font-bold text-[#101C2C]">
                          {rec.quantity} {rec.unit}
                        </div>
                        <div className="text-[11px] text-slate-400">
                          {formatDateTime(rec.updatedAt)}
                        </div>
                      </div>

                      {rec.status === 'pending_putaway' && permissions.canAssignPutaway && (
                        <button
                          type="button"
                          onClick={() => openPutawayDialog(rec)}
                          className="min-h-[44px] px-3.5 py-2 bg-[#101C2C] hover:bg-[#1E2E46] text-white text-xs font-medium rounded inline-flex items-center gap-1.5 whitespace-nowrap cursor-pointer"
                        >
                          <CheckCircle2 className="w-4 h-4" aria-hidden="true" />
                          <span>Assign Bin</span>
                        </button>
                      )}
                    </div>
                  </div>
                );
              })}
            </div>
          )}
        </div>
      )}

      {selectedPutawayItem && (
        <div
          className="fixed inset-0 z-[60] flex items-end sm:items-center justify-center bg-[#101C2C]/65 p-0 sm:p-4"
          role="dialog"
          aria-modal="true"
          aria-labelledby="putaway-modal-title"
        >
          <div className="w-full sm:max-w-md bg-white border border-slate-200 rounded-t-xl sm:rounded-lg p-5 space-y-4">
            <h3 id="putaway-modal-title" className="text-base font-semibold text-[#101C2C]">
              Assign Warehouse Bin — {selectedPutawayItem.shipmentRef}
            </h3>
            <p className="text-xs text-slate-600">
              Move <span className="font-semibold">{selectedPutawayItem.quantity} {selectedPutawayItem.unit}</span>{' '}
              of verified stock from Staging Bay into permanent storage.
            </p>
            <div className="space-y-3">
              <div>
                <label htmlFor="putaway-bin" className="block text-xs font-medium text-slate-700 mb-1">
                  Target Rack &amp; Bin Location *
                </label>
                <select
                  id="putaway-bin"
                  value={selectedBin}
                  onChange={(e) => setSelectedBin(e.target.value)}
                  className="w-full min-h-[44px] px-3 text-xs font-mono-tabular bg-white border border-slate-300 rounded"
                >
                  {STORAGE_LOCATIONS.map((loc) => (
                    <option key={loc} value={loc}>
                      {loc}
                    </option>
                  ))}
                </select>
              </div>
              <div>
                <label htmlFor="putaway-note" className="block text-xs font-medium text-slate-700 mb-1">
                  Operator Putaway Note (Optional)
                </label>
                <input
                  id="putaway-note"
                  type="text"
                  value={putawayNote}
                  onChange={(e) => setPutawayNote(e.target.value)}
                  placeholder="e.g., Forklift slot verified, barcode scanned at rack"
                  className="w-full min-h-[44px] px-3 text-xs border border-slate-300 rounded"
                />
              </div>
            </div>
            <div className="flex justify-end gap-2 pt-2">
              <button
                type="button"
                onClick={() => setSelectedPutawayItem(null)}
                className="min-h-[44px] px-4 text-xs font-medium border border-slate-300 rounded text-slate-700"
              >
                Cancel
              </button>
              <button
                type="button"
                onClick={() => {
                  assignWarehousePutaway(selectedPutawayItem.id, selectedBin, putawayNote);
                  setSelectedPutawayItem(null);
                }}
                className="min-h-[44px] px-4 text-xs font-semibold bg-[#059669] hover:bg-[#047857] text-white rounded"
              >
                Confirm Putaway to {selectedBin}
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
