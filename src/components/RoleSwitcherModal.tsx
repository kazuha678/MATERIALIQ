import { Check, ShieldCheck, UserCog, X } from 'lucide-react';
import { getRolePermissions } from '../domain/rules';
import { useAppState } from '../state/AppStateContext';
import type { UserRole } from '../types/domain';

interface RoleSwitcherModalProps {
  open: boolean;
  onClose: () => void;
}

const ROLES: UserRole[] = [
  'administrator',
  'warehouse_operator',
  'quality_inspector',
  'procurement_officer',
  'supplier',
];

export function RoleSwitcherModal({ open, onClose }: RoleSwitcherModalProps) {
  const { currentUser, switchRole, suppliers } = useAppState();

  if (!open) return null;

  return (
    <div
      className="fixed inset-0 z-50 flex items-end sm:items-center justify-center bg-[#101C2C]/65 backdrop-blur-[2px] p-0 sm:p-4"
      role="dialog"
      aria-modal="true"
      aria-labelledby="role-switcher-title"
    >
      <div className="w-full sm:max-w-lg bg-white border border-slate-200 rounded-t-xl sm:rounded-lg shadow-xl max-h-[88vh] flex flex-col overflow-hidden">
        <div className="flex items-center justify-between px-5 py-4 bg-[#101C2C] text-white">
          <div className="flex items-center gap-2.5">
            <UserCog className="w-5 h-5 text-slate-300 shrink-0" aria-hidden="true" />
            <div>
              <h2 id="role-switcher-title" className="text-base font-semibold">
                Demo Role Switcher
              </h2>
              <p className="text-xs text-slate-300">
                Simulated authentication — switches navigation, permissions &amp; scope
              </p>
            </div>
          </div>
          <button
            type="button"
            onClick={onClose}
            aria-label="Close role switcher"
            className="min-h-[44px] min-w-[44px] -mr-2 flex items-center justify-center text-slate-300 hover:text-white rounded"
          >
            <X className="w-5 h-5" />
          </button>
        </div>

        <div className="p-4 sm:p-5 overflow-y-auto space-y-2.5">
          <div className="flex items-center gap-2 px-3 py-2 bg-[#EFF6FF] border border-[#BFDBFE] rounded text-xs text-[#1E40AF]">
            <ShieldCheck className="w-4 h-4 shrink-0" aria-hidden="true" />
            <span>
              Prototype mode: No live authentication or external cloud sync is active.
            </span>
          </div>

          {ROLES.map((role) => {
            const perms = getRolePermissions(role);
            const isSelected = currentUser.role === role;
            return (
              <div
                key={role}
                className={`border rounded transition-colors ${
                  isSelected
                    ? 'border-[#101C2C] bg-slate-50'
                    : 'border-slate-200 bg-white hover:border-slate-300'
                }`}
              >
                <button
                  type="button"
                  onClick={() => {
                    switchRole(role, role === 'supplier' ? 'SUP-01' : undefined);
                    onClose();
                  }}
                  className="w-full min-h-[56px] p-3.5 text-left flex items-start justify-between gap-3"
                >
                  <div className="space-y-1">
                    <div className="flex items-center gap-2">
                      <span className="text-sm font-semibold text-[#101C2C]">
                        {perms.label}
                      </span>
                      {isSelected && (
                        <span className="text-[11px] font-medium text-[#059669]">
                          Active Session
                        </span>
                      )}
                    </div>
                    <p className="text-xs text-slate-600 leading-relaxed">{perms.description}</p>
                  </div>
                  <div
                    className={`w-6 h-6 rounded flex items-center justify-center shrink-0 mt-0.5 ${
                      isSelected ? 'bg-[#101C2C] text-white' : 'border border-slate-300'
                    }`}
                  >
                    {isSelected && <Check className="w-4 h-4" />}
                  </div>
                </button>

                {role === 'supplier' && (
                  <div className="px-3.5 pb-3.5 pt-1 border-t border-slate-100">
                    <label
                      htmlFor="supplier-demo-account"
                      className="block text-[11px] font-medium text-slate-500 mb-1.5"
                    >
                      Select Simulated Supplier Organization
                    </label>
                    <select
                      id="supplier-demo-account"
                      value={currentUser.supplierId ?? 'SUP-01'}
                      onChange={(e) => {
                        switchRole('supplier', e.target.value);
                        onClose();
                      }}
                      className="w-full min-h-[44px] px-3 text-xs font-medium text-[#101C2C] bg-white border border-slate-300 rounded focus:outline-none focus:ring-2 focus:ring-[#101C2C]"
                    >
                      {suppliers
                        .filter((s) => s.status === 'Active')
                        .map((s) => (
                          <option key={s.id} value={s.id}>
                            {s.companyName} ({s.code})
                          </option>
                        ))}
                    </select>
                  </div>
                )}
              </div>
            );
          })}
        </div>
      </div>
    </div>
  );
}
