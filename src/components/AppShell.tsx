import React, { useState } from 'react';
import {
  BarChart3,
  Bell,
  Boxes,
  Building2,
  ClipboardCheck,
  FileText,
  Home,
  LayoutGrid,
  Package,
  QrCode,
  Settings,
  Truck,
  UserCheck,
  UserCog,
  Warehouse,
  X,
} from 'lucide-react';
import { isModuleAllowedForRole } from '../domain/rules';
import { useAppState } from '../state/AppStateContext';
import type { ActiveScreenId, EmployeeModuleId, SupplierModuleId } from '../types/domain';
import { RoleSwitcherModal } from './RoleSwitcherModal';

interface AppShellProps {
  children: React.ReactNode;
}

const EMPLOYEE_BOTTOM_TABS: { id: EmployeeModuleId; label: string; icon: typeof Home }[] = [
  { id: 'home', label: 'Home', icon: Home },
  { id: 'shipments', label: 'Shipments', icon: Truck },
  { id: 'scan', label: 'Scan', icon: QrCode },
  { id: 'inspections', label: 'Inspect', icon: ClipboardCheck },
  { id: 'more', label: 'More', icon: LayoutGrid },
];

const SUPPLIER_TABS: { id: SupplierModuleId; label: string; icon: typeof Home }[] = [
  { id: 'supplier_home', label: 'Home', icon: Home },
  { id: 'supplier_orders', label: 'Orders', icon: FileText },
  { id: 'supplier_shipments', label: 'Shipments', icon: Truck },
  { id: 'supplier_instructions', label: 'Packing', icon: Package },
  { id: 'supplier_profile', label: 'Profile', icon: UserCheck },
];

const DESKTOP_EMPLOYEE_NAV: { id: EmployeeModuleId; label: string; icon: typeof Home }[] = [
  { id: 'home', label: 'Operations', icon: Home },
  { id: 'shipments', label: 'Shipments', icon: Truck },
  { id: 'scan', label: 'QR Verify', icon: QrCode },
  { id: 'inspections', label: 'Inspections', icon: ClipboardCheck },
  { id: 'materials', label: 'Materials', icon: Boxes },
  { id: 'suppliers', label: 'Suppliers', icon: Building2 },
  { id: 'packing', label: 'Packing Specs', icon: Package },
  { id: 'warehouse', label: 'Warehouse', icon: Warehouse },
  { id: 'reports', label: 'Reports', icon: BarChart3 },
  { id: 'notifications', label: 'Notifications', icon: Bell },
  { id: 'settings', label: 'Role & Audit', icon: Settings },
];

export function AppShell({ children }: AppShellProps) {
  const {
    currentUser,
    permissions,
    activeScreen,
    navigateTo,
    unreadNotificationCount,
    bannerFeedback,
    clearBannerFeedback,
  } = useAppState();

  const [roleModalOpen, setRoleModalOpen] = useState(false);

  const isSupplier = currentUser.role === 'supplier';
  const desktopItems = isSupplier
    ? SUPPLIER_TABS.map((t) => ({ id: t.id as ActiveScreenId, label: t.label, icon: t.icon }))
    : DESKTOP_EMPLOYEE_NAV.filter((item) => isModuleAllowedForRole(currentUser.role, item.id)).map(
        (item) => ({
          id: item.id as ActiveScreenId,
          label: item.label,
          icon: item.icon,
        })
      );

  const isMoreSubScreen =
    !isSupplier &&
    ['materials', 'suppliers', 'packing', 'warehouse', 'reports', 'notifications', 'settings'].includes(
      activeScreen
    );

  return (
    <div className="min-h-screen bg-[#F4F6F9] text-[#101C2C] flex flex-col lg:flex-row">
      {/* Desktop Sidebar */}
      <aside className="hidden lg:flex lg:w-64 lg:flex-col lg:fixed lg:inset-y-0 bg-[#101C2C] text-white border-r border-slate-800 z-30">
        <div className="px-5 py-5 border-b border-white/10">
          <div className="font-display text-lg font-bold tracking-tight text-white">MATERIALIQ</div>
          <div className="text-[11px] text-slate-400 mt-0.5">
            {isSupplier ? 'Supplier Dispatch Portal' : 'Ashok Leyland Receiving Hub'}
          </div>
        </div>

        <nav className="flex-1 overflow-y-auto px-3 py-4 space-y-1" aria-label="Main navigation">
          {desktopItems.map((item) => {
            const Icon = item.icon;
            const active = activeScreen === item.id;
            return (
              <button
                key={item.id}
                type="button"
                onClick={() => navigateTo(item.id)}
                className={`w-full min-h-[42px] px-3 py-2 rounded text-sm font-medium flex items-center justify-between gap-2.5 transition-colors cursor-pointer ${
                  active
                    ? 'bg-white text-[#101C2C]'
                    : 'text-slate-300 hover:bg-white/10 hover:text-white'
                }`}
              >
                <span className="flex items-center gap-2.5 truncate">
                  <Icon className="w-4 h-4 shrink-0" aria-hidden="true" />
                  <span className="truncate">{item.label}</span>
                </span>
                {item.id === 'notifications' && unreadNotificationCount > 0 && (
                  <span
                    className={`text-xs font-mono-tabular px-1.5 py-0.5 rounded ${
                      active ? 'bg-[#101C2C] text-white' : 'bg-[#DC2626] text-white'
                    }`}
                  >
                    {unreadNotificationCount}
                  </span>
                )}
              </button>
            );
          })}
        </nav>

        <div className="p-4 border-t border-white/10 space-y-2.5">
          <div className="text-xs">
            <div className="font-semibold text-white truncate">{currentUser.name}</div>
            <div className="text-slate-400 truncate">
              {permissions.label} · {currentUser.employeeCode}
            </div>
          </div>
          <button
            type="button"
            onClick={() => setRoleModalOpen(true)}
            className="w-full min-h-[40px] px-3 py-2 bg-white/10 hover:bg-white/15 text-white text-xs font-medium rounded flex items-center justify-center gap-2 transition-colors cursor-pointer"
          >
            <UserCog className="w-4 h-4 shrink-0" aria-hidden="true" />
            <span>Switch Demo Role</span>
          </button>
        </div>
      </aside>

      {/* Main Content Area */}
      <div className="flex-1 lg:pl-64 flex flex-col min-h-screen">
        {/* Compact Sticky Top Bar (52px high on mobile) */}
        <header className="sticky top-0 z-20 h-[52px] bg-[#101C2C] lg:bg-white text-white lg:text-[#101C2C] border-b border-slate-800 lg:border-slate-200 px-4 lg:px-8 flex items-center justify-between gap-4">
          <div className="flex items-center gap-3 min-w-0">
            <span className="lg:hidden font-display text-base font-bold tracking-tight whitespace-nowrap shrink-0">
              MATERIALIQ
            </span>
            <span className="hidden lg:inline text-xs font-medium text-slate-500 truncate">
              {currentUser.facility} · Simulated Auth ({permissions.label})
            </span>
          </div>

          <div className="flex items-center gap-2 shrink-0">
            <button
              type="button"
              onClick={() => setRoleModalOpen(true)}
              aria-label="Open Demo Role Switcher"
              className="min-h-[36px] px-2.5 py-1.5 rounded bg-white/10 lg:bg-slate-100 hover:bg-white/20 lg:hover:bg-slate-200 text-xs font-medium text-white lg:text-[#101C2C] flex items-center gap-1.5 whitespace-nowrap shrink-0 cursor-pointer"
            >
              <UserCog className="w-3.5 h-3.5 shrink-0" aria-hidden="true" />
              <span>{permissions.label}</span>
            </button>

            {!isSupplier && (
              <button
                type="button"
                onClick={() => navigateTo('notifications')}
                aria-label={`Notifications (${unreadNotificationCount} unread)`}
                className="relative min-h-[36px] min-w-[36px] flex items-center justify-center rounded hover:bg-white/10 lg:hover:bg-slate-100 cursor-pointer"
              >
                <Bell className="w-4 h-4" />
                {unreadNotificationCount > 0 && (
                  <span className="absolute -top-0.5 -right-0.5 min-w-[16px] h-4 px-1 bg-[#DC2626] text-white text-[10px] font-mono-tabular font-semibold rounded flex items-center justify-center">
                    {unreadNotificationCount}
                  </span>
                )}
              </button>
            )}
          </div>
        </header>

        {/* Feedback Banner */}
        {bannerFeedback && (
          <div
            role="status"
            className={`px-4 lg:px-8 py-2.5 border-b text-xs sm:text-sm flex items-center justify-between gap-3 ${
              bannerFeedback.type === 'success'
                ? 'bg-[#ECFDF5] border-[#A7F3D0] text-[#065F46]'
                : bannerFeedback.type === 'error'
                ? 'bg-[#FEF2F2] border-[#FECACA] text-[#991B1B]'
                : 'bg-[#EFF6FF] border-[#BFDBFE] text-[#1E40AF]'
            }`}
          >
            <span className="font-medium">{bannerFeedback.message}</span>
            <button
              type="button"
              onClick={clearBannerFeedback}
              aria-label="Dismiss notification banner"
              className="min-h-[32px] min-w-[32px] flex items-center justify-center rounded hover:bg-black/5 shrink-0"
            >
              <X className="w-4 h-4" />
            </button>
          </div>
        )}

        {/* Main Scrollable Viewport */}
        <main className="flex-1 w-full max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-5 pb-24 lg:pb-10">
          {children}
        </main>
      </div>

      {/* Mobile Bottom Navigation (64px height -> combined sticky 116px / 844px = 13.7% <= 15% cap) */}
      <nav
        aria-label="Mobile navigation"
        className="lg:hidden fixed bottom-0 left-0 right-0 z-30 h-16 pb-safe bg-white border-t border-slate-200 grid grid-cols-5 items-center"
      >
        {(isSupplier ? SUPPLIER_TABS : EMPLOYEE_BOTTOM_TABS).map((tab) => {
          const Icon = tab.icon;
          const active =
            activeScreen === tab.id || (tab.id === 'more' && isMoreSubScreen);
          return (
            <button
              key={tab.id}
              type="button"
              onClick={() => navigateTo(tab.id as ActiveScreenId)}
              className={`h-full min-h-[44px] flex flex-col items-center justify-center gap-0.5 text-[11px] font-medium transition-colors cursor-pointer ${
                active ? 'text-[#101C2C]' : 'text-slate-500 hover:text-slate-800'
              }`}
            >
              <Icon
                className={`w-5 h-5 ${active ? 'stroke-[2.25]' : 'stroke-[1.75]'}`}
                aria-hidden="true"
              />
              <span className="whitespace-nowrap">{tab.label}</span>
              {active && <span className="w-5 h-0.5 bg-[#101C2C] rounded-full mt-0.5" />}
            </button>
          );
        })}
      </nav>

      <RoleSwitcherModal open={roleModalOpen} onClose={() => setRoleModalOpen(false)} />
    </div>
  );
}
