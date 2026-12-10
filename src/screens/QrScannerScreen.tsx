import { useState } from 'react';
import {
  ArrowRight,
  CameraOff,
  CheckCircle2,
  ClipboardCheck,
  Info,
  Package,
  QrCode,
  ScanLine,
} from 'lucide-react';
import { InspectionBadge, ShipmentStageBadge } from '../components/StatusBadge';
import { useAppState } from '../state/AppStateContext';

export function QrScannerScreen() {
  const { shipments, materials, suppliers, inspections, navigateTo } = useAppState();

  const [selectedShipmentId, setSelectedShipmentId] = useState<string>(shipments[1]?.id ?? shipments[0]?.id);
  const [scannedShipmentId, setScannedShipmentId] = useState<string | null>(null);
  const [isScanning, setIsScanning] = useState(false);

  const runDemoScan = (targetId = selectedShipmentId) => {
    setIsScanning(true);
    setTimeout(() => {
      setScannedShipmentId(targetId);
      setIsScanning(false);
    }, 320);
  };

  const scannedShipment = shipments.find((s) => s.id === scannedShipmentId) ?? null;
  const scannedItem = scannedShipment?.items[0] ?? null;
  const scannedMaterial = materials.find((m) => m.id === scannedItem?.materialId) ?? null;
  const scannedSupplier = suppliers.find((s) => s.id === scannedShipment?.supplierId) ?? null;
  const scannedInspection = inspections.find((i) => i.shipmentId === scannedShipment?.id) ?? null;

  return (
    <div className="space-y-5">
      <div>
        <h1 className="font-display text-2xl font-bold text-[#101C2C]">
          QR &amp; Barcode Verification
        </h1>
        <p className="text-xs text-slate-500 mt-0.5">
          Package-level material traceability lookup and incoming inspection handoff
        </p>
      </div>

      {/* Explicit Simulation Notice */}
      <div className="bg-[#EFF6FF] border border-[#BFDBFE] rounded-lg p-3.5 flex items-start gap-2.5 text-xs text-[#1E40AF]">
        <Info className="w-4 h-4 shrink-0 mt-0.5" aria-hidden="true" />
        <div>
          <span className="font-semibold">Simulated Scanner Mode:</span> This browser prototype does
          not access live hardware cameras or perform optical barcode decoding. Select a sample
          package below and press <span className="font-semibold">Demo Scan</span> to retrieve
          linked package traceability records.
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
        {/* Simulated Camera Viewfinder */}
        <section className="lg:col-span-5 bg-[#101C2C] text-white rounded-lg p-5 space-y-4">
          <div className="flex items-center justify-between text-xs text-slate-300">
            <span className="inline-flex items-center gap-1.5 font-medium">
              <CameraOff className="w-4 h-4 text-amber-300" aria-hidden="true" />
              <span>SIMULATED CAMERA VIEWFINDER</span>
            </span>
            <span className="font-mono-tabular text-slate-400">NO LIVE FEED</span>
          </div>

          <div className="relative aspect-[4/3] bg-[#09111B] border border-slate-700 rounded flex flex-col items-center justify-center p-6 overflow-hidden">
            {/* Viewfinder Corner Brackets */}
            <div className="w-44 h-44 relative flex items-center justify-center border border-white/15 rounded">
              <span className="absolute top-0 left-0 w-5 h-5 border-t-2 border-l-2 border-emerald-400" />
              <span className="absolute top-0 right-0 w-5 h-5 border-t-2 border-r-2 border-emerald-400" />
              <span className="absolute bottom-0 left-0 w-5 h-5 border-b-2 border-l-2 border-emerald-400" />
              <span className="absolute bottom-0 right-0 w-5 h-5 border-b-2 border-r-2 border-emerald-400" />

              {isScanning ? (
                <div className="flex flex-col items-center gap-2 text-emerald-300">
                  <ScanLine className="w-10 h-10" aria-hidden="true" />
                  <span className="text-xs font-mono-tabular">Reading demo QR payload...</span>
                </div>
              ) : (
                <div className="flex flex-col items-center gap-2 text-slate-300 text-center">
                  <QrCode className="w-14 h-14 text-slate-200" aria-hidden="true" />
                  <span className="text-[11px] font-mono-tabular text-slate-400">
                    {shipments.find((s) => s.id === selectedShipmentId)?.items[0]?.qrIdentifier ??
                      'QR-DEMO-PACKAGE'}
                  </span>
                </div>
              )}
            </div>
          </div>

          <div className="space-y-3">
            <div>
              <label
                htmlFor="demo-qr-select"
                className="block text-xs font-medium text-slate-300 mb-1.5"
              >
                Sample Package Label to Simulate
              </label>
              <select
                id="demo-qr-select"
                value={selectedShipmentId}
                onChange={(e) => setSelectedShipmentId(e.target.value)}
                className="w-full min-h-[44px] px-3 text-xs font-medium bg-[#18283E] border border-slate-600 text-white rounded focus:outline-none focus:ring-2 focus:ring-emerald-400"
              >
                {shipments.map((s) => {
                  const item = s.items[0];
                  const mat = materials.find((m) => m.id === item?.materialId);
                  return (
                    <option key={s.id} value={s.id}>
                      {item?.qrIdentifier} — {mat?.materialCode} ({s.shipmentRef})
                    </option>
                  );
                })}
              </select>
            </div>

            <button
              type="button"
              onClick={() => runDemoScan(selectedShipmentId)}
              disabled={isScanning}
              className="w-full min-h-[48px] bg-[#059669] hover:bg-[#047857] disabled:opacity-60 text-white font-semibold text-sm rounded inline-flex items-center justify-center gap-2 transition-colors cursor-pointer"
            >
              <ScanLine className="w-4 h-4" aria-hidden="true" />
              <span>{isScanning ? 'Scanning Simulated Tag...' : 'DEMO SCAN PACKAGE'}</span>
            </button>
          </div>
        </section>

        {/* QR Detail Screen */}
        <section className="lg:col-span-7 bg-white border border-slate-200 rounded-lg p-5">
          {!scannedShipment || !scannedMaterial || !scannedItem ? (
            <div className="py-12 text-center space-y-2.5">
              <QrCode className="w-10 h-10 text-slate-300 mx-auto" aria-hidden="true" />
              <h2 className="text-base font-semibold text-[#101C2C]">
                No Package Scanned Yet
              </h2>
              <p className="text-xs text-slate-500 max-w-sm mx-auto">
                Press <span className="font-semibold text-[#101C2C]">DEMO SCAN PACKAGE</span> on
                the simulated scanner to inspect material ID, supplier, shipment reference, expected
                quantity, and inspection status.
              </p>
            </div>
          ) : (
            <div className="space-y-5">
              <div className="flex flex-wrap items-start justify-between gap-3 border-b border-slate-100 pb-4">
                <div>
                  <div className="flex items-center gap-2 text-xs text-[#059669] font-semibold">
                    <CheckCircle2 className="w-4 h-4" aria-hidden="true" />
                    <span>Simulated QR Match Retrieved</span>
                  </div>
                  <h2 className="font-display text-xl font-bold text-[#101C2C] mt-1">
                    {scannedMaterial.name}
                  </h2>
                  <p className="text-xs text-slate-500 font-mono-tabular mt-0.5">
                    {scannedItem.qrIdentifier} · {scannedMaterial.materialCode}
                  </p>
                </div>
                <ShipmentStageBadge
                  stage={scannedShipment.stage}
                  isDelayed={scannedShipment.isDelayed}
                />
              </div>

              <dl className="grid grid-cols-1 sm:grid-cols-2 gap-4 text-xs">
                <div className="p-3 bg-slate-50 border border-slate-200 rounded">
                  <dt className="text-slate-500">Material ID &amp; Code</dt>
                  <dd className="font-mono-tabular font-semibold text-[#101C2C] mt-1">
                    {scannedMaterial.id} ({scannedMaterial.materialCode})
                  </dd>
                </div>
                <div className="p-3 bg-slate-50 border border-slate-200 rounded">
                  <dt className="text-slate-500">Supplier</dt>
                  <dd className="font-semibold text-[#101C2C] mt-1">
                    {scannedSupplier?.companyName}
                  </dd>
                </div>
                <div className="p-3 bg-slate-50 border border-slate-200 rounded">
                  <dt className="text-slate-500">Shipment &amp; PO Reference</dt>
                  <dd className="font-mono-tabular font-semibold text-[#101C2C] mt-1">
                    {scannedShipment.shipmentRef} · {scannedShipment.poNumber}
                  </dd>
                </div>
                <div className="p-3 bg-slate-50 border border-slate-200 rounded">
                  <dt className="text-slate-500">Expected / Dispatched Quantity</dt>
                  <dd className="font-mono-tabular font-semibold text-[#101C2C] mt-1">
                    {scannedItem.expectedQuantity} {scannedItem.unit} ({scannedItem.packageCount}{' '}
                    packages)
                  </dd>
                </div>
                <div className="p-3 bg-slate-50 border border-slate-200 rounded sm:col-span-2 flex items-center justify-between gap-4">
                  <div>
                    <dt className="text-slate-500">Inspection Status</dt>
                    <dd className="font-semibold text-[#101C2C] mt-1">
                      {scannedInspection
                        ? `${scannedInspection.inspectionRef} — Inspector: ${scannedInspection.inspectorName}`
                        : 'Not yet queued for QC inspection'}
                    </dd>
                  </div>
                  {scannedInspection && <InspectionBadge decision={scannedInspection.decision} />}
                </div>
              </dl>

              <div className="flex flex-wrap gap-2.5 pt-2">
                {scannedInspection && (
                  <button
                    type="button"
                    onClick={() => navigateTo('inspections', scannedInspection.id)}
                    className="min-h-[44px] px-4 py-2 bg-[#101C2C] text-white hover:bg-[#1E2E46] text-xs font-medium rounded inline-flex items-center gap-2 cursor-pointer"
                  >
                    <ClipboardCheck className="w-4 h-4" aria-hidden="true" />
                    <span>Open Quality Inspection</span>
                  </button>
                )}
                <button
                  type="button"
                  onClick={() => navigateTo('shipments', scannedShipment.id)}
                  className="min-h-[44px] px-4 py-2 bg-white border border-slate-300 text-[#101C2C] hover:bg-slate-50 text-xs font-medium rounded inline-flex items-center gap-2 cursor-pointer"
                >
                  <span>View Shipment Details</span>
                  <ArrowRight className="w-4 h-4" aria-hidden="true" />
                </button>
                <button
                  type="button"
                  onClick={() => navigateTo('materials', scannedMaterial.id)}
                  className="min-h-[44px] px-4 py-2 bg-white border border-slate-300 text-[#101C2C] hover:bg-slate-50 text-xs font-medium rounded inline-flex items-center gap-2 cursor-pointer"
                >
                  <Package className="w-4 h-4" aria-hidden="true" />
                  <span>Material Profile</span>
                </button>
              </div>
            </div>
          )}
        </section>
      </div>
    </div>
  );
}
