import {
  BarChart3,
  Bell,
  Boxes,
  Building2,
  ChevronRight,
  Package,
  Settings,
  Warehouse,
} from 'lucide-react';
import { isModuleAllowedForRole } from '../domain/rules';
import { useAppState } from '../state/AppStateContext';
import type { EmployeeModuleId } from '../types/domain';

const MORE_ITEMS: {
  id: EmployeeModuleId;
  title: string;
  subtitle: string;
  icon: typeof Boxes;
}[] = [
  {
    id: 'materials',
    title: 'Material Registry',
    subtitle: 'Part specs, QR IDs, packaging links & history',
    icon: Boxes,
  },
  {
    id: 'suppliers',
    title: 'Supplier Management',
    subtitle: 'Vendor profiles, delivery performance & records',
    icon: Building2,
  },
  {
    id: 'packing',
    title: 'Packing Instructions',
    subtitle: 'SOP revisions, stacking rules & acknowledgements',
    icon: Package,
  },
  {
    id: 'warehouse',
    title: 'Warehouse Management',
    subtitle: 'Bin locations, accepted stock & quarantine isolation',
    icon: Warehouse,
  },
  {
    id: 'reports',
    title: 'Reports & Analytics',
    subtitle: 'OTD metrics, rejection rates & simulated exports',
    icon: BarChart3,
  },
  {
    id: 'notifications',
    title: 'Notifications',
    subtitle: 'Delays, incoming arrivals, QC & discrepancy alerts',
    icon: Bell,
  },
  {
    id: 'settings',
    title: 'Settings, Role Switcher & Audit',
    subtitle: 'Switch simulated role, inspect audit events & reset demo',
    icon: Settings,
  },
];

export function MoreMenuScreen() {
  const { currentUser, permissions, unreadNotificationCount, navigateTo } = useAppState();

  const allowed = MORE_ITEMS.filter((item) => isModuleAllowedForRole(currentUser.role, item.id));

  return (
    <div className="space-y-5">
      <div>
        <h1 className="font-display text-2xl font-bold text-[#101C2C]">Modules &amp; Controls</h1>
        <p className="text-xs text-slate-500 mt-0.5">
          Modules filtered for active role: <span className="font-semibold text-[#101C2C]">{permissions.label}</span>
        </p>
      </div>

      <div className="bg-white border border-slate-200 rounded-lg divide-y divide-slate-100 overflow-hidden">
        {allowed.map((item) => {
          const Icon = item.icon;
          return (
            <button
              key={item.id}
              type="button"
              onClick={() => navigateTo(item.id)}
              className="w-full min-h-[64px] px-4 py-3.5 text-left hover:bg-slate-50 transition-colors flex items-center justify-between gap-3 cursor-pointer"
            >
              <div className="flex items-center gap-3.5 min-w-0">
                <div className="w-10 h-10 rounded bg-slate-100 text-[#101C2C] flex items-center justify-center shrink-0">
                  <Icon className="w-5 h-5" aria-hidden="true" />
                </div>
                <div className="min-w-0">
                  <div className="text-sm font-semibold text-[#101C2C] flex items-center gap-2">
                    <span>{item.title}</span>
                    {item.id === 'notifications' && unreadNotificationCount > 0 && (
                      <span className="px-1.5 py-0.5 text-[10px] font-mono-tabular bg-[#DC2626] text-white rounded">
                        {unreadNotificationCount}
                      </span>
                    )}
                  </div>
                  <div className="text-xs text-slate-500 truncate">{item.subtitle}</div>
                </div>
              </div>
              <ChevronRight className="w-4 h-4 text-slate-400 shrink-0" aria-hidden="true" />
            </button>
          );
        })}
      </div>
    </div>
  );
}
