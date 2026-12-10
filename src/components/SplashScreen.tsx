import { ArrowRight, ShieldCheck } from 'lucide-react';

interface SplashScreenProps {
  onEnter: () => void;
}

export function SplashScreen({ onEnter }: SplashScreenProps) {
  return (
    <div className="min-h-screen bg-[#101C2C] text-white flex flex-col justify-between p-6 sm:p-10">
      <div className="max-w-5xl w-full mx-auto flex items-center justify-between border-b border-white/15 pb-4">
        <span className="font-display text-sm font-semibold tracking-wider text-slate-200">
          ASHOK LEYLAND · PLANT OPERATIONS PROTOTYPE
        </span>
        <span className="text-xs text-slate-400 font-mono-tabular">LOCAL DEMO MODE</span>
      </div>

      <main className="max-w-5xl w-full mx-auto py-12 grid grid-cols-1 lg:grid-cols-12 gap-10 items-center">
        <div className="lg:col-span-7 space-y-6">
          <div className="inline-flex items-center gap-2 text-xs font-medium text-emerald-300">
            <ShieldCheck className="w-4 h-4 shrink-0" aria-hidden="true" />
            <span>Enterprise Material Traceability &amp; Receiving System</span>
          </div>

          <div className="space-y-3">
            <h1 className="font-display text-4xl sm:text-5xl font-bold tracking-tight text-white">
              MATERIALIQ
            </h1>
            <p className="text-lg sm:text-xl text-slate-200 font-medium">
              Industrial Material Traceability System
            </p>
            <p className="text-sm sm:text-base text-slate-300 max-w-xl leading-relaxed">
              Track. Verify. Receive. Store. End-to-end prototype connecting external automotive
              component suppliers, receiving docks, incoming quality inspection, and warehouse bin
              putaway.
            </p>
          </div>

          <div className="pt-2 flex flex-wrap items-center gap-4">
            <button
              type="button"
              onClick={onEnter}
              className="min-h-[48px] px-6 py-3 bg-white text-[#101C2C] hover:bg-slate-100 font-semibold text-sm rounded inline-flex items-center gap-2.5 transition-colors cursor-pointer"
            >
              <span>Enter Operations Prototype</span>
              <ArrowRight className="w-4 h-4" aria-hidden="true" />
            </button>
            <span className="text-xs text-slate-400">
              Simulated roles, QR scan, and local state only
            </span>
          </div>
        </div>

        <div className="lg:col-span-5 bg-white/5 border border-white/15 rounded-lg p-5 sm:p-6 space-y-4">
          <h2 className="text-sm font-semibold text-white">Interactive Prototype Capabilities</h2>
          <ul className="space-y-3 text-xs sm:text-sm text-slate-300">
            <li className="flex items-start gap-2.5">
              <span className="font-mono-tabular text-emerald-300 font-semibold">01</span>
              <span>Supplier packing acknowledgement &amp; ASN dispatch workflow</span>
            </li>
            <li className="flex items-start gap-2.5">
              <span className="font-mono-tabular text-emerald-300 font-semibold">02</span>
              <span>Dock arrival logging &amp; 11-stage shipment traceability</span>
            </li>
            <li className="flex items-start gap-2.5">
              <span className="font-mono-tabular text-emerald-300 font-semibold">03</span>
              <span>Simulated QR package verification &amp; mandatory QC checklists</span>
            </li>
            <li className="flex items-start gap-2.5">
              <span className="font-mono-tabular text-emerald-300 font-semibold">04</span>
              <span>Warehouse bin putaway &amp; strict quarantine isolation</span>
            </li>
          </ul>
        </div>
      </main>

      <footer className="max-w-5xl w-full mx-auto border-t border-white/15 pt-4 flex flex-col sm:flex-row sm:items-center justify-between gap-2 text-xs text-slate-400">
        <span>MATERIALIQ · Track. Verify. Receive. Store.</span>
        <span>Demo dataset uses non-confidential sample records</span>
      </footer>
    </div>
  );
}
