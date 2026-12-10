import { useState } from 'react';
import { AlertTriangle, Bell, CheckCheck, CheckCircle2, Clock, Info } from 'lucide-react';
import { useAppState } from '../state/AppStateContext';
import { formatDateTime } from '../utils/format';

export function NotificationsScreen() {
  const {
    visibleNotifications,
    markNotificationRead,
    markAllNotificationsRead,
    navigateTo,
  } = useAppState();

  const [filter, setFilter] = useState<'all' | 'unread'>('all');

  const displayed =
    filter === 'unread'
      ? visibleNotifications.filter((n) => !n.isRead)
      : visibleNotifications;

  return (
    <div className="space-y-5">
      <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-3">
        <div>
          <h1 className="font-display text-2xl font-bold text-[#101C2C]">Notifications</h1>
          <p className="text-xs text-slate-500 mt-0.5">
            Operational alerts for delayed shipments, dock arrivals, QC queue, and discrepancies
          </p>
        </div>

        <div className="flex items-center gap-2">
          <div className="inline-flex bg-slate-200/70 p-1 rounded">
            <button
              type="button"
              onClick={() => setFilter('all')}
              className={`min-h-[36px] px-3 text-xs font-medium rounded cursor-pointer ${
                filter === 'all' ? 'bg-white text-[#101C2C] shadow-xs' : 'text-slate-600'
              }`}
            >
              All ({visibleNotifications.length})
            </button>
            <button
              type="button"
              onClick={() => setFilter('unread')}
              className={`min-h-[36px] px-3 text-xs font-medium rounded cursor-pointer ${
                filter === 'unread' ? 'bg-white text-[#101C2C] shadow-xs' : 'text-slate-600'
              }`}
            >
              Unread ({visibleNotifications.filter((n) => !n.isRead).length})
            </button>
          </div>

          <button
            type="button"
            onClick={markAllNotificationsRead}
            className="min-h-[40px] px-3 text-xs font-medium bg-white border border-slate-300 rounded hover:bg-slate-50 inline-flex items-center gap-1.5 cursor-pointer"
          >
            <CheckCheck className="w-4 h-4" aria-hidden="true" />
            <span>Mark all read</span>
          </button>
        </div>
      </div>

      {displayed.length === 0 ? (
        <div className="bg-white border border-slate-200 rounded-lg p-10 text-center space-y-2">
          <Bell className="w-8 h-8 text-slate-300 mx-auto" aria-hidden="true" />
          <div className="text-sm font-semibold text-[#101C2C]">No notifications in this view</div>
        </div>
      ) : (
        <div className="bg-white border border-slate-200 rounded-lg divide-y divide-slate-100">
          {displayed.map((notif) => {
            const Icon =
              notif.severity === 'critical'
                ? AlertTriangle
                : notif.severity === 'warning'
                ? Clock
                : notif.severity === 'success'
                ? CheckCircle2
                : Info;
            const iconColor =
              notif.severity === 'critical'
                ? 'text-[#DC2626]'
                : notif.severity === 'warning'
                ? 'text-[#D97706]'
                : notif.severity === 'success'
                ? 'text-[#059669]'
                : 'text-[#1D4ED8]';

            return (
              <div
                key={notif.id}
                className={`p-4 flex flex-col sm:flex-row sm:items-center justify-between gap-3 ${
                  notif.isRead ? 'bg-white' : 'bg-slate-50/80'
                }`}
              >
                <div className="flex items-start gap-3 min-w-0">
                  <Icon className={`w-4 h-4 shrink-0 mt-0.5 ${iconColor}`} aria-hidden="true" />
                  <div className="space-y-1 min-w-0">
                    <div className="flex flex-wrap items-center gap-2">
                      <span className="text-sm font-semibold text-[#101C2C]">{notif.title}</span>
                      {!notif.isRead && (
                        <span className="text-[11px] font-semibold text-[#1D4ED8]">Unread</span>
                      )}
                    </div>
                    <p className="text-xs text-slate-600 leading-relaxed">{notif.message}</p>
                    <div className="text-[11px] text-slate-400 font-mono-tabular">
                      {notif.category} · {formatDateTime(notif.timestamp)}
                    </div>
                  </div>
                </div>

                <div className="flex items-center gap-2 shrink-0">
                  {!notif.isRead && (
                    <button
                      type="button"
                      onClick={() => markNotificationRead(notif.id)}
                      className="min-h-[38px] px-3 text-xs font-medium bg-white border border-slate-300 rounded text-slate-700 hover:bg-slate-50 cursor-pointer"
                    >
                      Mark Read
                    </button>
                  )}
                  <button
                    type="button"
                    onClick={() => {
                      markNotificationRead(notif.id);
                      navigateTo(notif.relatedScreen, notif.relatedEntityId ?? null);
                    }}
                    className="min-h-[38px] px-3 text-xs font-medium bg-[#101C2C] text-white rounded hover:bg-[#1E2E46] cursor-pointer"
                  >
                    Open Record
                  </button>
                </div>
              </div>
            );
          })}
        </div>
      )}
    </div>
  );
}
