import { useMemo, useState } from 'react';
import { BarChart3, Download, Info } from 'lucide-react';
import { computeAnalyticsMetrics } from '../domain/rules';
import { useAppState } from '../state/AppStateContext';
import { formatShortDate } from '../utils/format';

export function ReportsScreen() {
  const { shipments, inspections, suppliers, materials } = useAppState();
  const [dateRange, setDateRange] = useState<'30D' | '90D' | 'YTD'>('30D');
  const [exportNotice, setExportNotice] = useState<string | null>(null);

  const metrics = useMemo(
    () => computeAnalyticsMetrics(shipments, inspections, suppliers),
    [shipments, inspections, suppliers]
  );

  const handleSimulatedExport = (format: 'PDF' | 'Excel') => {
    setExportNotice(
      `Simulated ${format} Export generated for ${dateRange} window (${shipments.length} shipments, ${suppliers.length} suppliers). No file download occurs in prototype mode.`
    );
  };

  return (
    <div className="space-y-5">
      <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-3">
        <div>
          <h1 className="font-display text-2xl font-bold text-[#101C2C]">Reports &amp; Analytics</h1>
          <p className="text-xs text-slate-500 mt-0.5">
            Supplier delivery reliability, quality rejection rate, and receiving turnaround
          </p>
        </div>

        <div className="flex flex-wrap items-center gap-2">
          <div className="inline-flex bg-slate-200/70 p-1 rounded">
            {(['30D', '90D', 'YTD'] as const).map((r) => (
              <button
                key={r}
                type="button"
                onClick={() => setDateRange(r)}
                className={`min-h-[36px] px-3 text-xs font-medium rounded cursor-pointer ${
                  dateRange === r ? 'bg-white text-[#101C2C] shadow-xs' : 'text-slate-600'
                }`}
              >
                {r}
              </button>
            ))}
          </div>

          <button
            type="button"
            onClick={() => handleSimulatedExport('PDF')}
            className="min-h-[40px] px-3 py-2 bg-white border border-slate-300 hover:bg-slate-50 text-xs font-medium text-[#101C2C] rounded inline-flex items-center gap-1.5 whitespace-nowrap cursor-pointer"
          >
            <Download className="w-3.5 h-3.5" aria-hidden="true" />
            <span>Export PDF (Simulated)</span>
          </button>
          <button
            type="button"
            onClick={() => handleSimulatedExport('Excel')}
            className="min-h-[40px] px-3 py-2 bg-white border border-slate-300 hover:bg-slate-50 text-xs font-medium text-[#101C2C] rounded inline-flex items-center gap-1.5 whitespace-nowrap cursor-pointer"
          >
            <Download className="w-3.5 h-3.5" aria-hidden="true" />
            <span>Export Excel (Simulated)</span>
          </button>
        </div>
      </div>

      {exportNotice && (
        <div className="bg-[#EFF6FF] border border-[#BFDBFE] rounded-lg p-3.5 flex items-center gap-2 text-xs text-[#1E40AF]">
          <Info className="w-4 h-4 shrink-0" aria-hidden="true" />
          <span>{exportNotice}</span>
        </div>
      )}

      {/* Analytical KPI Grid */}
      <section className="grid grid-cols-2 lg:grid-cols-4 gap-3 sm:gap-4">
        <div className="bg-white border border-slate-200 rounded-lg p-4">
          <div className="text-xs text-slate-500">On-Time Delivery</div>
          <div className="text-2xl font-bold font-mono-tabular text-[#059669] mt-1">
            {metrics.onTimeRate}%
          </div>
          <div className="text-xs text-slate-500 mt-1">
            {metrics.delayedCount} delayed {metrics.delayedCount === 1 ? 'shipment' : 'shipments'}
          </div>
        </div>
        <div className="bg-white border border-slate-200 rounded-lg p-4">
          <div className="text-xs text-slate-500">Material Rejection Rate</div>
          <div className="text-2xl font-bold font-mono-tabular text-[#DC2626] mt-1">
            {metrics.rejectionRate}%
          </div>
          <div className="text-xs text-slate-500 mt-1">
            Across {metrics.totalCompletedInspections} completed QC{' '}
            {metrics.totalCompletedInspections === 1 ? 'lot' : 'lots'}
          </div>
        </div>
        <div className="bg-white border border-slate-200 rounded-lg p-4">
          <div className="text-xs text-slate-500">Avg QC Turnaround</div>
          <div className="text-2xl font-bold font-mono-tabular text-[#101C2C] mt-1">
            {metrics.avgInspectionTurnaroundHrs} hrs
          </div>
          <div className="text-xs text-slate-500 mt-1">Dock arrival to disposition</div>
        </div>
        <div className="bg-white border border-slate-200 rounded-lg p-4">
          <div className="text-xs text-slate-500">Logged Discrepancies</div>
          <div className="text-2xl font-bold font-mono-tabular text-[#D97706] mt-1">
            {metrics.discrepancyCount}
          </div>
          <div className="text-xs text-slate-500 mt-1">
            {metrics.activeSupplierCount} active{' '}
            {metrics.activeSupplierCount === 1 ? 'supplier' : 'suppliers'}
          </div>
        </div>
      </section>

      {/* Supplier Performance Bar Visualization */}
      <section className="bg-white border border-slate-200 rounded-lg p-5 space-y-4">
        <div className="flex items-center gap-2">
          <BarChart3 className="w-4 h-4 text-[#101C2C]" aria-hidden="true" />
          <h2 className="text-sm font-semibold text-[#101C2C]">
            Supplier On-Time Delivery &amp; Quality Acceptance ({dateRange})
          </h2>
        </div>

        <div className="space-y-4">
          {suppliers.map((sup) => (
            <div key={sup.id} className="space-y-1.5">
              <div className="flex flex-wrap items-center justify-between gap-2 text-xs">
                <span className="font-semibold text-[#101C2C]">
                  {sup.companyName} ({sup.code})
                </span>
                <span className="font-mono-tabular text-slate-600">
                  OTD {sup.onTimeRatePercent}% · QC {sup.qualityAcceptancePercent}%
                </span>
              </div>
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
                <div className="h-2.5 bg-slate-100 rounded overflow-hidden">
                  <div
                    className="h-full bg-[#101C2C]"
                    style={{ width: `${sup.onTimeRatePercent}%` }}
                  />
                </div>
                <div className="h-2.5 bg-slate-100 rounded overflow-hidden">
                  <div
                    className="h-full bg-[#059669]"
                    style={{ width: `${sup.qualityAcceptancePercent}%` }}
                  />
                </div>
              </div>
            </div>
          ))}
        </div>
      </section>

      {/* Delivery History Table */}
      <section className="bg-white border border-slate-200 rounded-lg overflow-hidden">
        <div className="px-5 py-3.5 border-b border-slate-200">
          <h2 className="text-sm font-semibold text-[#101C2C]">Delivery &amp; Discrepancy Ledger</h2>
        </div>
        <div className="overflow-x-auto">
          <table className="w-full text-left border-collapse text-xs">
            <thead>
              <tr className="bg-slate-50 border-b border-slate-200 text-slate-500">
                <th className="py-2.5 px-4 font-semibold">Shipment</th>
                <th className="py-2.5 px-4 font-semibold">Supplier</th>
                <th className="py-2.5 px-4 font-semibold">Material</th>
                <th className="py-2.5 px-4 font-semibold text-right">Dispatched</th>
                <th className="py-2.5 px-4 font-semibold text-right">Accepted</th>
                <th className="py-2.5 px-4 font-semibold">Status</th>
                <th className="py-2.5 px-4 font-semibold">Expected</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-100">
              {shipments.map((s) => {
                const sup = suppliers.find((x) => x.id === s.supplierId);
                const item = s.items[0];
                const mat = materials.find((m) => m.id === item?.materialId);
                return (
                  <tr key={s.id} className="hover:bg-slate-50">
                    <td className="py-3 px-4 font-mono-tabular font-semibold text-[#101C2C]">
                      {s.shipmentRef}
                    </td>
                    <td className="py-3 px-4 text-slate-700">{sup?.companyName}</td>
                    <td className="py-3 px-4 text-slate-700">{mat?.materialCode}</td>
                    <td className="py-3 px-4 text-right font-mono-tabular">
                      {item?.dispatchedQuantity}
                    </td>
                    <td className="py-3 px-4 text-right font-mono-tabular">
                      {item?.acceptedQuantity}
                    </td>
                    <td className="py-3 px-4 font-medium text-[#101C2C]">
                      {s.stage} {s.isDelayed ? '(Delayed)' : ''}
                    </td>
                    <td className="py-3 px-4 font-mono-tabular text-slate-500">
                      {formatShortDate(s.expectedDeliveryDate)}
                    </td>
                  </tr>
                );
              })}
            </tbody>
          </table>
        </div>
      </section>
    </div>
  );
}
