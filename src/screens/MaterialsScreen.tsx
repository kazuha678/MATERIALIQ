import { useMemo, useState } from 'react';
import { ArrowLeft, Boxes, MapPin, Package, QrCode, Search } from 'lucide-react';
import { filterMaterials } from '../domain/rules';
import { useAppState } from '../state/AppStateContext';
import type { Material } from '../types/domain';
import { formatDateTime } from '../utils/format';

export function MaterialsScreen() {
  const { materials, suppliers, packingInstructions, selectedEntityId, setSelectedEntityId, navigateTo } =
    useAppState();

  const [query, setQuery] = useState('');
  const [category, setCategory] = useState<Material['category'] | 'ALL'>('ALL');
  const [sortBy, setSortBy] = useState<'code' | 'name' | 'quantity'>('code');

  const filtered = useMemo(
    () => filterMaterials(materials, { query, category, sortBy }),
    [materials, query, category, sortBy]
  );

  const activeMaterial = useMemo(
    () => materials.find((m) => m.id === selectedEntityId) ?? null,
    [materials, selectedEntityId]
  );

  if (activeMaterial) {
    const supplier = suppliers.find((s) => s.id === activeMaterial.supplierId);
    const packing = packingInstructions.find((p) => p.id === activeMaterial.packingInstructionId);

    return (
      <div className="space-y-5">
        <button
          type="button"
          onClick={() => setSelectedEntityId(null)}
          className="min-h-[44px] px-3 py-2 bg-white border border-slate-200 rounded text-xs font-medium text-[#101C2C] hover:bg-slate-50 inline-flex items-center gap-2 cursor-pointer"
        >
          <ArrowLeft className="w-4 h-4" aria-hidden="true" />
          <span>Back to Material Registry</span>
        </button>

        <section className="bg-white border border-slate-200 rounded-lg p-5 space-y-4">
          <div className="border-b border-slate-100 pb-4 flex flex-col sm:flex-row sm:items-center justify-between gap-3">
            <div>
              <div className="text-xs font-mono-tabular text-slate-500">
                {activeMaterial.id} · {activeMaterial.materialCode} · {activeMaterial.category}
              </div>
              <h1 className="font-display text-xl sm:text-2xl font-bold text-[#101C2C] mt-1">
                {activeMaterial.name}
              </h1>
            </div>
            <div className="text-xs font-mono-tabular bg-slate-100 border border-slate-200 px-3 py-2 rounded text-[#101C2C]">
              {activeMaterial.qrIdentifier}
            </div>
          </div>

          <p className="text-sm text-slate-700 leading-relaxed">{activeMaterial.description}</p>

          <dl className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4 text-xs">
            <div className="p-3 bg-slate-50 border border-slate-200 rounded">
              <dt className="text-slate-500">Primary Supplier</dt>
              <dd className="font-semibold text-[#101C2C] mt-1">{supplier?.companyName}</dd>
            </div>
            <div className="p-3 bg-slate-50 border border-slate-200 rounded">
              <dt className="text-slate-500">Standard Order Qty / UOM</dt>
              <dd className="font-mono-tabular font-semibold text-[#101C2C] mt-1">
                {activeMaterial.expectedQuantity} {activeMaterial.unitOfMeasurement}
              </dd>
            </div>
            <div className="p-3 bg-slate-50 border border-slate-200 rounded">
              <dt className="text-slate-500">Default Storage Location</dt>
              <dd className="font-mono-tabular font-semibold text-[#101C2C] mt-1">
                {activeMaterial.defaultStorageLocation}
              </dd>
            </div>
            <div className="p-3 bg-slate-50 border border-slate-200 rounded">
              <dt className="text-slate-500">Packing Specification</dt>
              <dd className="font-semibold text-[#1D4ED8] mt-1">
                {packing ? (
                  <button
                    type="button"
                    onClick={() => navigateTo('packing', packing.id)}
                    className="hover:underline text-left cursor-pointer"
                  >
                    {packing.code} ({packing.version})
                  </button>
                ) : (
                  '—'
                )}
              </dd>
            </div>
          </dl>

          <div className="p-3.5 bg-slate-50 border border-slate-200 rounded text-xs">
            <div className="font-semibold text-[#101C2C] mb-1">Engineering &amp; QA Specifications</div>
            <div className="text-slate-700 font-mono-tabular">{activeMaterial.specifications}</div>
          </div>
        </section>

        <section className="bg-white border border-slate-200 rounded-lg p-5 space-y-3">
          <h2 className="text-sm font-semibold text-[#101C2C]">Material Traceability History</h2>
          <div className="divide-y divide-slate-100">
            {activeMaterial.history.map((entry) => (
              <div key={entry.id} className="py-3 flex flex-col sm:flex-row sm:items-center justify-between gap-1 text-xs">
                <div>
                  <span className="font-medium text-[#101C2C]">{entry.event}</span>
                  <span className="text-slate-500"> · {entry.actor}</span>
                </div>
                <div className="text-slate-400 font-mono-tabular">
                  {entry.referenceId} · {formatDateTime(entry.timestamp)}
                </div>
              </div>
            ))}
          </div>
        </section>
      </div>
    );
  }

  return (
    <div className="space-y-5">
      <div>
        <h1 className="font-display text-2xl font-bold text-[#101C2C]">Material Registry</h1>
        <p className="text-xs text-slate-500 mt-0.5">
          Master parts catalog, QR identifiers, packaging specs, and storage locations
        </p>
      </div>

      <div className="bg-white border border-slate-200 rounded-lg p-3.5 flex flex-col md:flex-row gap-3">
        <div className="relative flex-1">
          <Search className="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" aria-hidden="true" />
          <input
            type="search"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder="Search by material code, name, QR ID, or rack..."
            aria-label="Search materials"
            className="w-full min-h-[44px] pl-9 pr-3 text-sm bg-slate-50 border border-slate-200 rounded focus:bg-white focus:outline-none focus:ring-2 focus:ring-[#101C2C]"
          />
        </div>
        <select
          aria-label="Filter by category"
          value={category}
          onChange={(e) => setCategory(e.target.value as Material['category'] | 'ALL')}
          className="min-h-[44px] px-3 text-sm bg-white border border-slate-200 rounded"
        >
          <option value="ALL">All Categories</option>
          <option value="Powertrain">Powertrain</option>
          <option value="Drivetrain">Drivetrain</option>
          <option value="Braking">Braking</option>
          <option value="Chassis">Chassis</option>
          <option value="Fasteners & Seals">Fasteners &amp; Seals</option>
        </select>
        <select
          aria-label="Sort materials"
          value={sortBy}
          onChange={(e) => setSortBy(e.target.value as 'code' | 'name' | 'quantity')}
          className="min-h-[44px] px-3 text-sm bg-white border border-slate-200 rounded"
        >
          <option value="code">Sort: Material Code</option>
          <option value="name">Sort: Name (A–Z)</option>
          <option value="quantity">Sort: Expected Qty</option>
        </select>
      </div>

      {filtered.length === 0 ? (
        <div className="bg-white border border-slate-200 rounded-lg p-10 text-center space-y-2">
          <Boxes className="w-8 h-8 text-slate-300 mx-auto" aria-hidden="true" />
          <div className="text-sm font-semibold text-[#101C2C]">No matching materials</div>
          <p className="text-xs text-slate-500">Try clearing your search or category filter.</p>
        </div>
      ) : (
        <div className="bg-white border border-slate-200 rounded-lg divide-y divide-slate-100">
          {filtered.map((mat) => {
            const sup = suppliers.find((s) => s.id === mat.supplierId);
            return (
              <button
                key={mat.id}
                type="button"
                onClick={() => setSelectedEntityId(mat.id)}
                className="w-full p-4 text-left hover:bg-slate-50 transition-colors flex flex-col sm:flex-row sm:items-center justify-between gap-3 cursor-pointer"
              >
                <div className="space-y-1 min-w-0">
                  <div className="flex flex-wrap items-center gap-2 text-xs font-mono-tabular text-slate-500">
                    <span className="font-semibold text-[#101C2C]">{mat.materialCode}</span>
                    <span aria-hidden="true">·</span>
                    <span>{mat.category}</span>
                    <span aria-hidden="true">·</span>
                    <span className="inline-flex items-center gap-1">
                      <QrCode className="w-3.5 h-3.5" aria-hidden="true" />
                      {mat.qrIdentifier}
                    </span>
                  </div>
                  <div className="text-sm font-semibold text-[#101C2C] truncate">{mat.name}</div>
                  <div className="text-xs text-slate-500 flex flex-wrap items-center gap-x-2">
                    <span>{sup?.companyName}</span>
                    <span aria-hidden="true">·</span>
                    <span className="inline-flex items-center gap-1 font-mono-tabular">
                      <MapPin className="w-3.5 h-3.5" aria-hidden="true" />
                      {mat.defaultStorageLocation}
                    </span>
                  </div>
                </div>
                <div className="text-xs font-mono-tabular sm:text-right shrink-0">
                  <div className="font-semibold text-[#101C2C]">
                    {mat.expectedQuantity} {mat.unitOfMeasurement}
                  </div>
                  <div className="text-slate-500 inline-flex items-center gap-1 mt-0.5">
                    <Package className="w-3.5 h-3.5" aria-hidden="true" />
                    <span>{mat.packingInstructionId}</span>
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
