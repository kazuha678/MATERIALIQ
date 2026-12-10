import { useMemo, useState } from 'react';
import { ArrowLeft, CheckCircle2, FileText, Package, ShieldAlert } from 'lucide-react';
import { useAppState } from '../state/AppStateContext';
import { formatDateTime } from '../utils/format';

export function PackingInstructionsScreen() {
  const {
    packingInstructions,
    materials,
    suppliers,
    purchaseOrders,
    acknowledgements,
    selectedEntityId,
    setSelectedEntityId,
  } = useAppState();

  const [docPreviewOpen, setDocPreviewOpen] = useState(false);

  const activeSpec = useMemo(
    () =>
      packingInstructions.find((p) => p.id === selectedEntityId) ??
      packingInstructions[0] ??
      null,
    [packingInstructions, selectedEntityId]
  );

  return (
    <div className="space-y-5">
      <div>
        <h1 className="font-display text-2xl font-bold text-[#101C2C]">Packing Instructions</h1>
        <p className="text-xs text-slate-500 mt-0.5">
          Material-specific containment standards, stacking limits, and supplier acknowledgements
        </p>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
        {/* Spec Selector List */}
        <aside className="lg:col-span-4 bg-white border border-slate-200 rounded-lg divide-y divide-slate-100">
          {packingInstructions.map((spec) => {
            const mat = materials.find((m) => m.id === spec.materialId);
            const isSelected = activeSpec?.id === spec.id;
            const ackCount = acknowledgements.filter((a) => a.instructionId === spec.id).length;
            return (
              <button
                key={spec.id}
                type="button"
                onClick={() => {
                  setSelectedEntityId(spec.id);
                  setDocPreviewOpen(false);
                }}
                className={`w-full p-4 text-left transition-colors cursor-pointer ${
                  isSelected ? 'bg-[#101C2C] text-white' : 'hover:bg-slate-50 text-[#101C2C]'
                }`}
              >
                <div className="flex items-center justify-between text-xs font-mono-tabular">
                  <span className={isSelected ? 'text-emerald-300' : 'text-slate-500'}>
                    {spec.code} · {spec.version}
                  </span>
                  <span className={isSelected ? 'text-slate-300' : 'text-slate-500'}>
                    {ackCount} ack(s)
                  </span>
                </div>
                <div className="text-sm font-semibold mt-1">{spec.title}</div>
                <div className={`text-xs mt-0.5 ${isSelected ? 'text-slate-300' : 'text-slate-500'}`}>
                  {mat?.materialCode} — {mat?.name}
                </div>
              </button>
            );
          })}
        </aside>

        {/* Active Spec Detail */}
        {activeSpec && (
          <section className="lg:col-span-8 bg-white border border-slate-200 rounded-lg p-5 space-y-5">
            {selectedEntityId && (
              <button
                type="button"
                onClick={() => setSelectedEntityId(null)}
                className="lg:hidden min-h-[40px] px-3 text-xs border border-slate-200 rounded inline-flex items-center gap-1.5"
              >
                <ArrowLeft className="w-3.5 h-3.5" aria-hidden="true" />
                <span>Reset selection</span>
              </button>
            )}

            <div className="border-b border-slate-100 pb-4 flex flex-col sm:flex-row sm:items-start justify-between gap-3">
              <div>
                <div className="text-xs font-mono-tabular text-slate-500">
                  {activeSpec.code} · {activeSpec.version} · Effective {activeSpec.effectiveDate}
                </div>
                <h2 className="font-display text-xl font-bold text-[#101C2C] mt-1">
                  {activeSpec.title}
                </h2>
              </div>
              <button
                type="button"
                onClick={() => setDocPreviewOpen((v) => !v)}
                className="min-h-[44px] px-3.5 py-2 bg-slate-100 hover:bg-slate-200 text-[#101C2C] rounded text-xs font-medium inline-flex items-center gap-2 shrink-0 cursor-pointer"
              >
                <FileText className="w-4 h-4" aria-hidden="true" />
                <span>{docPreviewOpen ? 'Hide Document Preview' : 'Preview Standard PDF'}</span>
              </button>
            </div>

            {docPreviewOpen && (
              <div className="bg-slate-50 border border-slate-200 rounded p-4 text-xs space-y-1.5">
                <div className="font-semibold text-[#101C2C] font-mono-tabular">
                  {activeSpec.documentRef}
                </div>
                <p className="text-slate-600">
                  Simulated Engineering Drawing &amp; Packaging Specification Sheet ({activeSpec.version}).
                  Contains crate geometry tolerances, VCI wrapping film thickness (120 micron), and
                  barcode label placement coordinates.
                </p>
              </div>
            )}

            <div className="grid grid-cols-1 md:grid-cols-2 gap-5 items-start">
              <div className="space-y-2">
                <img
                  src={activeSpec.photoUrl}
                  alt={activeSpec.photoCaption}
                  referrerPolicy="no-referrer"
                  className="w-full aspect-[4/3] object-cover rounded border border-slate-200 bg-slate-100"
                />
                <p className="text-xs text-slate-500">{activeSpec.photoCaption}</p>
              </div>

              <div className="space-y-4 text-xs">
                <div>
                  <h3 className="font-semibold text-[#101C2C] mb-1.5">Required Packing Materials</h3>
                  <ul className="space-y-1 text-slate-700 list-disc pl-4">
                    {activeSpec.requiredMaterials.map((m) => (
                      <li key={m}>{m}</li>
                    ))}
                  </ul>
                </div>

                <div>
                  <h3 className="font-semibold text-[#101C2C] mb-1">Stacking Restrictions</h3>
                  <p className="text-slate-700">{activeSpec.stackingRestrictions}</p>
                </div>

                <div>
                  <h3 className="font-semibold text-[#101C2C] mb-1">Transport Requirements</h3>
                  <p className="text-slate-700">{activeSpec.transportRequirements}</p>
                </div>
              </div>
            </div>

            <div className="grid grid-cols-1 md:grid-cols-2 gap-5 pt-2 border-t border-slate-100">
              <div className="space-y-2">
                <h3 className="text-xs font-semibold text-[#101C2C] flex items-center gap-1.5">
                  <Package className="w-4 h-4 text-[#101C2C]" aria-hidden="true" />
                  <span>Mandatory Packaging Steps</span>
                </h3>
                <ol className="space-y-2 text-xs text-slate-700">
                  {activeSpec.steps.map((step, i) => (
                    <li key={step} className="flex items-start gap-2">
                      <span className="font-mono-tabular font-semibold text-[#101C2C]">
                        0{i + 1}.
                      </span>
                      <span>{step}</span>
                    </li>
                  ))}
                </ol>
              </div>

              <div className="space-y-2">
                <h3 className="text-xs font-semibold text-[#991B1B] flex items-center gap-1.5">
                  <ShieldAlert className="w-4 h-4" aria-hidden="true" />
                  <span>Handling Precautions</span>
                </h3>
                <ul className="space-y-1.5 text-xs text-slate-700 list-disc pl-4">
                  {activeSpec.handlingPrecautions.map((p) => (
                    <li key={p}>{p}</li>
                  ))}
                </ul>
              </div>
            </div>

            <div className="border-t border-slate-100 pt-4 space-y-2">
              <h3 className="text-xs font-semibold text-[#101C2C]">
                Supplier Acknowledgement Log
              </h3>
              {acknowledgements.filter((a) => a.instructionId === activeSpec.id).length === 0 ? (
                <p className="text-xs text-slate-500">
                  No supplier acknowledgements recorded yet for {activeSpec.version}.
                </p>
              ) : (
                <div className="space-y-1.5">
                  {acknowledgements
                    .filter((a) => a.instructionId === activeSpec.id)
                    .map((ack) => {
                      const sup = suppliers.find((s) => s.id === ack.supplierId);
                      const po = purchaseOrders.find((o) => o.id === ack.poId);
                      return (
                        <div
                          key={ack.id}
                          className="flex flex-wrap items-center justify-between gap-2 p-2.5 bg-[#ECFDF5] border border-[#A7F3D0] rounded text-xs text-[#065F46]"
                        >
                          <span className="inline-flex items-center gap-1.5 font-medium">
                            <CheckCircle2 className="w-4 h-4 shrink-0" aria-hidden="true" />
                            <span>
                              {ack.acknowledgedBy} ({sup?.companyName ?? ack.supplierId}) ·{' '}
                              {po?.poNumber ?? ack.poId}
                            </span>
                          </span>
                          <span className="font-mono-tabular">
                            {ack.versionAcknowledged} · {formatDateTime(ack.acknowledgedAt)}
                          </span>
                        </div>
                      );
                    })}
                </div>
              )}
            </div>
          </section>
        )}
      </div>
    </div>
  );
}
