import { useState } from 'react';
import { RefreshCw, ShieldCheck, UserCog } from 'lucide-react';
import { ConfirmationModal } from '../components/ConfirmationModal';
import { RoleSwitcherModal } from '../components/RoleSwitcherModal';
import { useAppState } from '../state/AppStateContext';
import { formatDateTime } from '../utils/format';

export function SettingsScreen() {
  const { currentUser, permissions, auditEvents, resetDemoData } = useAppState();
  const [roleModalOpen, setRoleModalOpen] = useState(false);
  const [resetConfirmOpen, setResetConfirmOpen] = useState(false);

  return (
    <div className="space-y-5">
      <div>
        <h1 className="font-display text-2xl font-bold text-[#101C2C]">
          Settings, Role Scope &amp; Audit Log
        </h1>
        <p className="text-xs text-slate-500 mt-0.5">
          Simulated session profile, role permissions, and traceability event history
        </p>
      </div>

      <section className="bg-white border border-slate-200 rounded-lg p-5 space-y-4">
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 border-b border-slate-100 pb-4">
          <div>
            <div className="inline-flex items-center gap-1.5 text-xs font-medium text-[#1D4ED8]">
              <ShieldCheck className="w-4 h-4" aria-hidden="true" />
              <span>SIMULATED AUTHENTICATION SESSION</span>
            </div>
            <h2 className="font-display text-lg font-bold text-[#101C2C] mt-1">
              {currentUser.name} — {permissions.label}
            </h2>
            <p className="text-xs text-slate-500">
              {currentUser.title} · {currentUser.facility} · {currentUser.employeeCode}
            </p>
          </div>
          <div className="flex flex-wrap gap-2">
            <button
              type="button"
              onClick={() => setRoleModalOpen(true)}
              className="min-h-[44px] px-4 py-2 bg-[#101C2C] text-white text-xs font-medium rounded inline-flex items-center gap-2 cursor-pointer"
            >
              <UserCog className="w-4 h-4" aria-hidden="true" />
              <span>Switch Demo Role</span>
            </button>
            <button
              type="button"
              onClick={() => setResetConfirmOpen(true)}
              className="min-h-[44px] px-4 py-2 bg-white border border-slate-300 text-slate-700 hover:bg-slate-50 text-xs font-medium rounded inline-flex items-center gap-2 cursor-pointer"
            >
              <RefreshCw className="w-4 h-4" aria-hidden="true" />
              <span>Reset Demo State</span>
            </button>
          </div>
        </div>

        <div className="grid grid-cols-2 sm:grid-cols-3 gap-3 text-xs">
          {[
            { label: 'Record Arrival', allowed: permissions.canRecordArrival },
            { label: 'Submit QC Inspection', allowed: permissions.canSubmitInspection },
            { label: 'Assign Warehouse Putaway', allowed: permissions.canAssignPutaway },
            { label: 'Report Transit Delay', allowed: permissions.canReportDelay },
            { label: 'View Reports & Analytics', allowed: permissions.canViewReports },
            { label: 'Manage Suppliers', allowed: permissions.canManageSuppliers },
          ].map((perm) => (
            <div key={perm.label} className="p-2.5 bg-slate-50 border border-slate-200 rounded">
              <div className="text-slate-500">{perm.label}</div>
              <div
                className={`font-semibold mt-0.5 ${
                  perm.allowed ? 'text-[#059669]' : 'text-slate-400'
                }`}
              >
                {perm.allowed ? 'Permitted' : 'Restricted'}
              </div>
            </div>
          ))}
        </div>
      </section>

      <section className="bg-white border border-slate-200 rounded-lg overflow-hidden">
        <div className="px-5 py-3.5 border-b border-slate-200">
          <h2 className="text-sm font-semibold text-[#101C2C]">
            Prototype Audit Event Trail ({auditEvents.length})
          </h2>
        </div>
        <div className="divide-y divide-slate-100">
          {auditEvents.map((evt) => (
            <div key={evt.id} className="p-4 flex flex-col sm:flex-row sm:items-center justify-between gap-2 text-xs">
              <div className="space-y-0.5">
                <div className="font-mono-tabular font-semibold text-[#101C2C]">
                  {evt.action} · {evt.entityRef}
                </div>
                <div className="text-slate-600">{evt.details}</div>
              </div>
              <div className="text-slate-500 sm:text-right font-mono-tabular shrink-0">
                <div>{evt.actorName}</div>
                <div>{formatDateTime(evt.timestamp)}</div>
              </div>
            </div>
          ))}
        </div>
      </section>

      <RoleSwitcherModal open={roleModalOpen} onClose={() => setRoleModalOpen(false)} />

      <ConfirmationModal
        open={resetConfirmOpen}
        title="Reset Prototype Demo Dataset"
        description="Restore all shipments, purchase orders, inspections, warehouse stock, and notifications back to their initial demonstration state?"
        confirmLabel="Reset Demo Data"
        variant="danger"
        onCancel={() => setResetConfirmOpen(false)}
        onConfirm={() => {
          resetDemoData();
          setResetConfirmOpen(false);
        }}
      />
    </div>
  );
}
