import { useMemo, useState } from 'react';
import {
  AlertTriangle,
  ArrowRight,
  CheckCircle2,
  ClipboardCheck,
  Clock,
  Package,
  QrCode,
  Truck,
  Warehouse,
} from 'lucide-react';
import { ShipmentStageBadge } from '../components/StatusBadge';
import { computeDashboardSummary } from '../domain/rules';
import { useAppState } from '../state/AppStateContext';
import { formatDateTime, formatShortDate } from '../utils/format';

export function OperationsDashboardScreen() {
  const {
    currentUser,
    permissions,
    shipments,
    inspections,
    inventory,
    suppliers,
    materials,
    visibleNotifications,
    auditEvents,
    navigateTo,
  } = useAppState();

  const [statusFilter, setStatusFilter] = useState<'ALL' | 'INCOMING' | 'INSPECTION' | 'DELAYED'>(
    'ALL'
  );
  const [dateWindow, setDateWindow] = useState<'7D' | '30D' | 'ALL'>('ALL');

  const pendingPutawayCount = useMemo(
    () => inventory.filter((r) => r.status === 'pending_putaway').length,
    [inventory]
  );

  const summary = useMemo(
    () => computeDashboardSummary(shipments, inspections, pendingPutawayCount),
    [shipments, inspections, pendingPutawayCount]
  );

  const filteredShipments = useMemo(() => {
    return shipments.filter((s) => {
      if (dateWindow === '7D') {
        const days = (Date.now() - new Date(s.dispatchDate).getTime()) / (1000 * 60 * 60 * 24);
        if (days > 7) return false;
      }
      if (statusFilter === 'INCOMING') {
        return ['Dispatched', 'In Transit', 'Arrived'].includes(s.stage);
      }
      if (statusFilter === 'INSPECTION') {
        return s.stage === 'Inspection Pending';
      }
      if (statusFilter === 'DELAYED') {
        return s.isDelayed;
      }
      return true;
    });
  }, [shipments, statusFilter, dateWindow]);

  const priorityAlerts = visibleNotifications.filter(
    (n) => n.severity === 'critical' || n.severity === 'warning'
  );

  const kpis = [
    {
      label: 'Incoming & In Transit',
      value: summary.incomingCount,
      sub: `${summary.inTransitCount} on road`,
      tone: 'text-[#1D4ED8]',
      screen: 'shipments' as const,
    },
    {
      label: 'Awaiting QC Inspection',
      value: summary.awaitingInspectionCount,
      sub: 'QC checks queued',
      tone: 'text-[#D97706]',
      screen: 'inspections' as const,
    },
    {
      label: 'Accepted / Verified',
      value: summary.acceptedCount,
      sub: `${pendingPutawayCount} pending putaway`,
      tone: 'text-[#059669]',
      screen: 'warehouse' as const,
    },
    {
      label: 'Rejected / Delayed',
      value: summary.rejectedCount + summary.delayedCount,
      sub: `${summary.delayedCount} delayed · ${summary.rejectedCount} rejected`,
      tone: 'text-[#DC2626]',
      screen: 'shipments' as const,
    },
  ];

  return (
    <div className="space-y-6">
      {/* Header & Date Filter */}
      <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-4 border-b border-slate-200 pb-4">
        <div>
          <p className="text-xs font-medium text-slate-500">
            {currentUser.facility} · {permissions.label}
          </p>
          <h1 className="font-display text-2xl sm:text-3xl font-bold text-[#101C2C] mt-0.5">
            Receiving &amp; Traceability Operations
          </h1>
        </div>

        <div className="flex items-center gap-2">
          <span className="text-xs text-slate-500 hidden sm:inline">Window:</span>
          <div className="inline-flex bg-slate-200/70 p-1 rounded">
            {(['7D', '30D', 'ALL'] as const).map((win) => (
              <button
                key={win}
                type="button"
                onClick={() => setDateWindow(win)}
                className={`min-h-[36px] px-3 text-xs font-medium rounded transition-colors cursor-pointer ${
                  dateWindow === win
                    ? 'bg-white text-[#101C2C] shadow-xs'
                    : 'text-slate-600 hover:text-[#101C2C]'
                }`}
              >
                {win === 'ALL' ? 'All Records' : `Last ${win}`}
              </button>
            ))}
          </div>
        </div>
      </div>

      {/* KPI Strip */}
      <section aria-label="Operational summary metrics" className="grid grid-cols-2 lg:grid-cols-4 gap-3 sm:gap-4">
        {kpis.map((kpi) => (
          <button
            key={kpi.label}
            type="button"
            onClick={() => navigateTo(kpi.screen)}
            className="bg-white border border-slate-200 rounded-lg p-4 text-left hover:border-slate-300 transition-colors cursor-pointer"
          >
            <div className="text-xs font-medium text-slate-500">{kpi.label}</div>
            <div className={`text-2xl sm:text-3xl font-bold font-mono-tabular mt-1.5 ${kpi.tone}`}>
              {kpi.value}
            </div>
            <div className="text-xs text-slate-500 mt-1 truncate">{kpi.sub}</div>
          </button>
        ))}
      </section>

      {/* Role Quick Actions */}
      <section className="bg-white border border-slate-200 rounded-lg p-4">
        <div className="flex items-center justify-between mb-3">
          <h2 className="text-sm font-semibold text-[#101C2C]">Primary Floor Workflows</h2>
          <span className="text-xs text-slate-500">Scoped to {permissions.label}</span>
        </div>
        <div className="grid grid-cols-2 sm:grid-cols-4 gap-2.5">
          <button
            type="button"
            onClick={() => navigateTo('scan')}
            className="min-h-[48px] px-3 py-2.5 bg-[#101C2C] text-white hover:bg-[#1E2E46] rounded text-xs font-medium flex items-center justify-center gap-1.5 whitespace-nowrap transition-colors cursor-pointer"
          >
            <QrCode className="w-4 h-4 shrink-0" aria-hidden="true" />
            <span>Demo QR Scan</span>
          </button>

          <button
            type="button"
            onClick={() => navigateTo('shipments')}
            className="min-h-[48px] px-3 py-2.5 bg-slate-100 hover:bg-slate-200 text-[#101C2C] rounded text-xs font-medium flex items-center justify-center gap-1.5 whitespace-nowrap transition-colors cursor-pointer"
          >
            <Truck className="w-4 h-4 shrink-0" aria-hidden="true" />
            <span>
              {permissions.canRecordArrival ? 'Dock Arrival' : 'Shipments'}
            </span>
          </button>

          <button
            type="button"
            onClick={() => navigateTo('inspections')}
            className="min-h-[48px] px-3 py-2.5 bg-slate-100 hover:bg-slate-200 text-[#101C2C] rounded text-xs font-medium flex items-center justify-center gap-1.5 whitespace-nowrap transition-colors cursor-pointer"
          >
            <ClipboardCheck className="w-4 h-4 shrink-0" aria-hidden="true" />
            <span>QC Queue ({summary.awaitingInspectionCount})</span>
          </button>

          {permissions.canAssignPutaway || currentUser.role === 'quality_inspector' ? (
            <button
              type="button"
              onClick={() => navigateTo('warehouse')}
              className="min-h-[48px] px-3 py-2.5 bg-slate-100 hover:bg-slate-200 text-[#101C2C] rounded text-xs font-medium flex items-center justify-center gap-1.5 whitespace-nowrap transition-colors cursor-pointer"
            >
              <Warehouse className="w-4 h-4 shrink-0" aria-hidden="true" />
              <span>Putaway ({pendingPutawayCount})</span>
            </button>
          ) : (
            <button
              type="button"
              onClick={() => navigateTo('packing')}
              className="min-h-[48px] px-3 py-2.5 bg-slate-100 hover:bg-slate-200 text-[#101C2C] rounded text-xs font-medium flex items-center justify-center gap-1.5 whitespace-nowrap transition-colors cursor-pointer"
            >
              <Package className="w-4 h-4 shrink-0" aria-hidden="true" />
              <span>Packing Specs</span>
            </button>
          )}
        </div>
      </section>

      {/* Main Split Grid */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
        {/* Left: Active Shipments Queue */}
        <section className="lg:col-span-7 bg-white border border-slate-200 rounded-lg overflow-hidden">
          <div className="p-4 border-b border-slate-200 flex flex-col sm:flex-row sm:items-center justify-between gap-3">
            <h2 className="text-sm font-semibold text-[#101C2C]">
              Active Receiving &amp; Inbound Shipments
            </h2>
            <div className="flex flex-wrap items-center gap-1 bg-slate-100 p-1 rounded">
              {(
                [
                  { id: 'ALL', label: 'All' },
                  { id: 'INCOMING', label: 'Incoming' },
                  { id: 'INSPECTION', label: 'QC Pending' },
                  { id: 'DELAYED', label: 'Delayed' },
                ] as const
              ).map((tab) => (
                <button
                  key={tab.id}
                  type="button"
                  onClick={() => setStatusFilter(tab.id)}
                  className={`min-h-[34px] px-2.5 text-xs font-medium rounded transition-colors cursor-pointer ${
                    statusFilter === tab.id
                      ? 'bg-white text-[#101C2C] shadow-xs'
                      : 'text-slate-600 hover:text-[#101C2C]'
                  }`}
                >
                  {tab.label}
                </button>
              ))}
            </div>
          </div>

          {filteredShipments.length === 0 ? (
            <div className="p-8 text-center text-sm text-slate-500">
              No shipments match the selected operational filter.
            </div>
          ) : (
            <div className="divide-y divide-slate-100">
              {filteredShipments.map((shipment) => {
                const supplier = suppliers.find((s) => s.id === shipment.supplierId);
                const firstItem = shipment.items[0];
                const material = materials.find((m) => m.id === firstItem?.materialId);
                return (
                  <button
                    key={shipment.id}
                    type="button"
                    onClick={() => navigateTo('shipments', shipment.id)}
                    className="w-full p-4 text-left hover:bg-slate-50 transition-colors flex items-start justify-between gap-3 cursor-pointer"
                  >
                    <div className="min-w-0 space-y-1">
                      <div className="flex flex-wrap items-center gap-2">
                        <span className="font-mono-tabular text-sm font-semibold text-[#101C2C]">
                          {shipment.shipmentRef}
                        </span>
                        <ShipmentStageBadge stage={shipment.stage} isDelayed={shipment.isDelayed} />
                      </div>
                      <div className="text-sm font-medium text-slate-800 truncate">
                        {material?.name ?? 'Industrial Component'} ·{' '}
                        <span className="font-mono-tabular">
                          {firstItem?.dispatchedQuantity} {firstItem?.unit}
                        </span>
                      </div>
                      <div className="text-xs text-slate-500 flex flex-wrap items-center gap-x-2 gap-y-0.5">
                        <span>{supplier?.companyName}</span>
                        <span aria-hidden="true">·</span>
                        <span className="font-mono-tabular">{shipment.poNumber}</span>
                        <span aria-hidden="true">·</span>
                        <span>ETA {formatShortDate(shipment.expectedDeliveryDate)}</span>
                      </div>
                    </div>
                    <ArrowRight className="w-4 h-4 text-slate-400 shrink-0 mt-1" aria-hidden="true" />
                  </button>
                );
              })}
            </div>
          )}
        </section>

        {/* Right: Priority Alerts & Recent Activity */}
        <div className="lg:col-span-5 space-y-6">
          <section className="bg-white border border-slate-200 rounded-lg overflow-hidden">
            <div className="px-4 py-3.5 border-b border-slate-200 flex items-center justify-between">
              <h2 className="text-sm font-semibold text-[#101C2C]">Priority Alerts</h2>
              <button
                type="button"
                onClick={() => navigateTo('notifications')}
                className="text-xs font-medium text-[#1D4ED8] hover:underline cursor-pointer"
              >
                View all ({visibleNotifications.length})
              </button>
            </div>
            {priorityAlerts.length === 0 ? (
              <div className="p-6 text-center text-xs text-slate-500">
                No critical or warning alerts for your role.
              </div>
            ) : (
              <div className="divide-y divide-slate-100">
                {priorityAlerts.slice(0, 4).map((alert) => (
                  <button
                    key={alert.id}
                    type="button"
                    onClick={() => navigateTo(alert.relatedScreen, alert.relatedEntityId ?? null)}
                    className="w-full p-4 text-left hover:bg-slate-50 transition-colors flex items-start gap-3 cursor-pointer"
                  >
                    {alert.severity === 'critical' ? (
                      <AlertTriangle className="w-4 h-4 text-[#DC2626] shrink-0 mt-0.5" aria-hidden="true" />
                    ) : (
                      <Clock className="w-4 h-4 text-[#D97706] shrink-0 mt-0.5" aria-hidden="true" />
                    )}
                    <div className="min-w-0 space-y-1">
                      <div className="text-xs font-semibold text-[#101C2C]">{alert.title}</div>
                      <p className="text-xs text-slate-600 line-clamp-2">{alert.message}</p>
                      <div className="text-[11px] text-slate-400 font-mono-tabular">
                        {alert.category} · {formatDateTime(alert.timestamp)}
                      </div>
                    </div>
                  </button>
                ))}
              </div>
            )}
          </section>

          <section className="bg-white border border-slate-200 rounded-lg overflow-hidden">
            <div className="px-4 py-3.5 border-b border-slate-200 flex items-center justify-between">
              <h2 className="text-sm font-semibold text-[#101C2C]">Recent Traceability Activity</h2>
              <button
                type="button"
                onClick={() => navigateTo('settings')}
                className="text-xs font-medium text-slate-600 hover:text-[#101C2C] cursor-pointer"
              >
                Audit log
              </button>
            </div>
            <div className="divide-y divide-slate-100">
              {auditEvents.slice(0, 4).map((evt) => (
                <div key={evt.id} className="p-3.5 flex items-start gap-2.5">
                  <CheckCircle2 className="w-4 h-4 text-[#059669] shrink-0 mt-0.5" aria-hidden="true" />
                  <div className="min-w-0 space-y-0.5">
                    <div className="text-xs font-medium text-[#101C2C]">
                      {evt.entityRef} · {evt.actorName}
                    </div>
                    <p className="text-xs text-slate-600">{evt.details}</p>
                    <div className="text-[11px] text-slate-400 font-mono-tabular">
                      {formatDateTime(evt.timestamp)}
                    </div>
                  </div>
                </div>
              ))}
            </div>
          </section>
        </div>
      </div>
    </div>
  );
}
