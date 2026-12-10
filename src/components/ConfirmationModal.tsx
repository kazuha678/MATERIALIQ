import React from 'react';
import { AlertTriangle, CheckCircle2, X } from 'lucide-react';

interface ConfirmationModalProps {
  open: boolean;
  title: string;
  description: string;
  confirmLabel: string;
  variant?: 'primary' | 'danger' | 'success';
  details?: { label: string; value: string }[];
  onConfirm: () => void;
  onCancel: () => void;
}

export function ConfirmationModal({
  open,
  title,
  description,
  confirmLabel,
  variant = 'primary',
  details,
  onConfirm,
  onCancel,
}: ConfirmationModalProps) {
  if (!open) return null;

  const confirmBtnStyle =
    variant === 'danger'
      ? 'bg-[#DC2626] hover:bg-[#B91C1C] text-white'
      : variant === 'success'
      ? 'bg-[#059669] hover:bg-[#047857] text-white'
      : 'bg-[#101C2C] hover:bg-[#1E2E46] text-white';

  return (
    <div
      className="fixed inset-0 z-50 flex items-end sm:items-center justify-center bg-[#101C2C]/60 backdrop-blur-[2px] p-0 sm:p-4"
      role="dialog"
      aria-modal="true"
      aria-labelledby="confirm-modal-title"
    >
      <div className="w-full sm:max-w-md bg-white border border-slate-200 rounded-t-xl sm:rounded-lg shadow-xl overflow-hidden">
        <div className="flex items-start justify-between gap-4 px-5 py-4 border-b border-slate-200">
          <div className="flex items-center gap-2.5">
            {variant === 'danger' ? (
              <AlertTriangle className="w-5 h-5 text-[#DC2626] shrink-0" aria-hidden="true" />
            ) : (
              <CheckCircle2 className="w-5 h-5 text-[#101C2C] shrink-0" aria-hidden="true" />
            )}
            <h3 id="confirm-modal-title" className="text-base font-semibold text-[#101C2C]">
              {title}
            </h3>
          </div>
          <button
            type="button"
            onClick={onCancel}
            aria-label="Close confirmation dialog"
            className="min-h-[44px] min-w-[44px] -my-2 -mr-2 flex items-center justify-center text-slate-500 hover:text-[#101C2C] rounded"
          >
            <X className="w-4 h-4" />
          </button>
        </div>

        <div className="p-5 space-y-4">
          <p className="text-sm text-slate-600 leading-relaxed">{description}</p>

          {details && details.length > 0 && (
            <div className="bg-slate-50 border border-slate-200 rounded p-3 space-y-2">
              {details.map((row) => (
                <div key={row.label} className="flex items-center justify-between gap-4 text-xs">
                  <span className="text-slate-500">{row.label}</span>
                  <span className="font-medium text-[#101C2C] text-right font-mono-tabular">
                    {row.value}
                  </span>
                </div>
              ))}
            </div>
          )}

          <div className="flex flex-col-reverse sm:flex-row sm:justify-end gap-2.5 pt-2">
            <button
              type="button"
              onClick={onCancel}
              className="min-h-[44px] px-4 py-2 text-sm font-medium text-slate-700 bg-white border border-slate-300 rounded hover:bg-slate-50 transition-colors"
            >
              Cancel
            </button>
            <button
              type="button"
              onClick={onConfirm}
              className={`min-h-[44px] px-4 py-2 text-sm font-medium rounded transition-colors ${confirmBtnStyle}`}
            >
              {confirmLabel}
            </button>
          </div>
        </div>
      </div>
    </div>
  );
}
