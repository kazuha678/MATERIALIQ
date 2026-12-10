import { useEffect, useMemo, useState } from 'react';
import {
  AlertTriangle,
  ArrowLeft,
  Camera,
  CheckCircle2,
  ClipboardCheck,
  ShieldAlert,
  XCircle,
} from 'lucide-react';
import { ConfirmationModal } from '../components/ConfirmationModal';
import { InspectionBadge } from '../components/StatusBadge';
import { validateInspectionSubmission } from '../domain/rules';
import { useAppState } from '../state/AppStateContext';
import type { Inspection, InspectionChecklistItem, InspectionDecision } from '../types/domain';
import { formatDateTime } from '../utils/format';

export function InspectionsScreen() {
  const {
    inspections,
    materials,
    suppliers,
    permissions,
    selectedEntityId,
    setSelectedEntityId,
    submitQualityInspection,
  } = useAppState();

  const [tab, setTab] = useState<'queue' | 'history'>('queue');

  const queueItems = useMemo(
    () => inspections.filter((i) => i.decision === 'Pending'),
    [inspections]
  );
  const historyItems = useMemo(
    () => inspections.filter((i) => i.decision !== 'Pending'),
    [inspections]
  );

  const activeInspection = useMemo(
    () => inspections.find((i) => i.id === selectedEntityId) ?? null,
    [inspections, selectedEntityId]
  );

  if (activeInspection) {
    return (
      <InspectionDetailView
        inspection={activeInspection}
        materialName={materials.find((m) => m.id === activeInspection.materialId)?.name ?? ''}
        materialCode={materials.find((m) => m.id === activeInspection.materialId)?.materialCode ?? ''}
        supplierName={suppliers.find((s) => s.id === activeInspection.supplierId)?.companyName ?? ''}
        canSubmit={permissions.canSubmitInspection}
        onBack={() => setSelectedEntityId(null)}
        onSubmit={(payload) => submitQualityInspection(activeInspection.id, payload)}
      />
    );
  }

  const displayed = tab === 'queue' ? queueItems : historyItems;

  return (
    <div className="space-y-5">
      <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-3">
        <div>
          <h1 className="font-display text-2xl font-bold text-[#101C2C]">Quality Inspection</h1>
          <p className="text-xs text-slate-500 mt-0.5">
            Incoming verification queue, mandatory checklists, and quarantine dispositions
          </p>
        </div>

        <div className="inline-flex bg-slate-200/70 p-1 rounded self-start">
          <button
            type="button"
            onClick={() => setTab('queue')}
            className={`min-h-[38px] px-3.5 text-xs font-medium rounded transition-colors cursor-pointer ${
              tab === 'queue' ? 'bg-white text-[#101C2C] shadow-xs' : 'text-slate-600'
            }`}
          >
            Inspection Queue ({queueItems.length})
          </button>
          <button
            type="button"
            onClick={() => setTab('history')}
            className={`min-h-[38px] px-3.5 text-xs font-medium rounded transition-colors cursor-pointer ${
              tab === 'history' ? 'bg-white text-[#101C2C] shadow-xs' : 'text-slate-600'
            }`}
          >
            Completed History ({historyItems.length})
          </button>
        </div>
      </div>

      {displayed.length === 0 ? (
        <div className="bg-white border border-slate-200 rounded-lg p-10 text-center space-y-2">
          <ClipboardCheck className="w-8 h-8 text-slate-300 mx-auto" aria-hidden="true" />
          <div className="text-sm font-semibold text-[#101C2C]">
            {tab === 'queue' ? 'No pending inspections in queue' : 'No completed inspections yet'}
          </div>
          <p className="text-xs text-slate-500">
            {tab === 'queue'
              ? 'New inspections appear automatically when a Warehouse Operator records shipment arrival.'
              : 'Submitted quality decisions will be recorded here.'}
          </p>
        </div>
      ) : (
        <div className="bg-white border border-slate-200 rounded-lg divide-y divide-slate-100">
          {displayed.map((insp) => {
            const mat = materials.find((m) => m.id === insp.materialId);
            const sup = suppliers.find((s) => s.id === insp.supplierId);
            return (
              <button
                key={insp.id}
                type="button"
                onClick={() => setSelectedEntityId(insp.id)}
                className="w-full p-4 text-left hover:bg-slate-50 transition-colors flex flex-col sm:flex-row sm:items-center justify-between gap-3 cursor-pointer"
              >
                <div className="space-y-1 min-w-0">
                  <div className="flex flex-wrap items-center gap-2">
                    <span className="font-mono-tabular text-sm font-bold text-[#101C2C]">
                      {insp.inspectionRef}
                    </span>
                    <InspectionBadge decision={insp.decision} />
                  </div>
                  <div className="text-sm font-medium text-slate-800 truncate">
                    {mat?.name} ({mat?.materialCode})
                  </div>
                  <div className="text-xs text-slate-500 flex flex-wrap items-center gap-x-2">
                    <span>{sup?.companyName}</span>
                    <span aria-hidden="true">·</span>
                    <span className="font-mono-tabular">Shipment {insp.shipmentRef}</span>
                    <span aria-hidden="true">·</span>
                    <span className="font-mono-tabular">Expected: {insp.expectedQuantity}</span>
                  </div>
                </div>
                <div className="text-xs text-slate-500 sm:text-right shrink-0">
                  <div>Inspector: {insp.inspectorName}</div>
                  <div className="font-mono-tabular mt-0.5">
                    {insp.inspectedAt ? formatDateTime(insp.inspectedAt) : formatDateTime(insp.createdAt)}
                  </div>
                </div>
              </button>
            );
          })}
        </div>
      )}
    </div>
  );
}

function InspectionDetailView({
  inspection,
  materialName,
  materialCode,
  supplierName,
  canSubmit,
  onBack,
  onSubmit,
}: {
  inspection: Inspection;
  materialName: string;
  materialCode: string;
  supplierName: string;
  canSubmit: boolean;
  onBack: () => void;
  onSubmit: (payload: {
    receivedQuantity: number;
    acceptedQuantity: number;
    rejectedQuantity: number;
    packagingCondition: Inspection['packagingCondition'];
    physicalDamageObserved: boolean;
    specificationCompliant: boolean;
    decision: InspectionDecision;
    rejectionReason: string;
    checklist: InspectionChecklistItem[];
    photoNote?: string;
  }) => { ok: boolean; errors: string[] };
}) {
  const isCompleted = inspection.decision !== 'Pending';

  const [receivedQty, setReceivedQty] = useState(inspection.receivedQuantity);
  const [acceptedQty, setAcceptedQty] = useState(
    isCompleted ? inspection.acceptedQuantity : inspection.receivedQuantity
  );
  const [rejectedQty, setRejectedQty] = useState(isCompleted ? inspection.rejectedQuantity : 0);
  const [packagingCondition, setPackagingCondition] = useState<Inspection['packagingCondition']>(
    inspection.packagingCondition
  );
  const [physicalDamage, setPhysicalDamage] = useState(inspection.physicalDamageObserved);
  const [specCompliant, setSpecCompliant] = useState(inspection.specificationCompliant);
  const [decision, setDecision] = useState<InspectionDecision>(
    isCompleted ? inspection.decision : 'Accepted'
  );
  const [rejectionReason, setRejectionReason] = useState(inspection.rejectionReason);
  const [checklist, setChecklist] = useState<InspectionChecklistItem[]>(inspection.checklist);
  const [photoAttached, setPhotoAttached] = useState(Boolean(inspection.photoAttachmentRef));
  const [photoNote, setPhotoNote] = useState(
    inspection.photoAttachmentCaption ?? 'Simulated QC bench verification frame'
  );
  const [validationErrors, setValidationErrors] = useState<string[]>([]);
  const [confirmOpen, setConfirmOpen] = useState(false);

  useEffect(() => {
    setReceivedQty(inspection.receivedQuantity);
    setAcceptedQty(
      inspection.decision !== 'Pending' ? inspection.acceptedQuantity : inspection.receivedQuantity
    );
    setRejectedQty(inspection.decision !== 'Pending' ? inspection.rejectedQuantity : 0);
    setPackagingCondition(inspection.packagingCondition);
    setPhysicalDamage(inspection.physicalDamageObserved);
    setSpecCompliant(inspection.specificationCompliant);
    setDecision(inspection.decision !== 'Pending' ? inspection.decision : 'Accepted');
    setRejectionReason(inspection.rejectionReason);
    setChecklist(inspection.checklist);
    setValidationErrors([]);
  }, [inspection]);

  const handleDecisionSelect = (next: InspectionDecision) => {
    setDecision(next);
    if (next === 'Accepted') {
      setAcceptedQty(receivedQty);
      setRejectedQty(0);
    } else if (next === 'Rejected') {
      setAcceptedQty(0);
      setRejectedQty(receivedQty);
    }
  };

  const updateChecklistStatus = (id: string, status: 'Pass' | 'Fail') => {
    setChecklist((prev) => prev.map((c) => (c.id === id ? { ...c, status } : c)));
  };

  const handleValidateAndConfirm = () => {
    const res = validateInspectionSubmission({
      checklist,
      packagingCondition,
      decision,
      expectedQuantity: inspection.expectedQuantity,
      receivedQuantity: receivedQty,
      acceptedQuantity: acceptedQty,
      rejectedQuantity: rejectedQty,
      rejectionReason,
    });
    if (!res.valid) {
      setValidationErrors(res.errors);
      return;
    }
    setValidationErrors([]);
    setConfirmOpen(true);
  };

  return (
    <div className="space-y-5">
      <div className="flex items-center justify-between">
        <button
          type="button"
          onClick={onBack}
          className="min-h-[44px] px-3 py-2 bg-white border border-slate-200 rounded text-xs font-medium text-[#101C2C] hover:bg-slate-50 inline-flex items-center gap-2 cursor-pointer"
        >
          <ArrowLeft className="w-4 h-4" aria-hidden="true" />
          <span>Back to Inspections</span>
        </button>
        <InspectionBadge decision={inspection.decision} />
      </div>

      {/* Inspection Header */}
      <section className="bg-white border border-slate-200 rounded-lg p-5 space-y-3">
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2 border-b border-slate-100 pb-3">
          <div>
            <h1 className="font-display text-xl font-bold text-[#101C2C]">
              {inspection.inspectionRef} — {materialName}
            </h1>
            <p className="text-xs text-slate-500 font-mono-tabular mt-0.5">
              {materialCode} · Shipment {inspection.shipmentRef} · {supplierName}
            </p>
          </div>
          <div className="text-xs text-slate-500 sm:text-right">
            <div>Inspector: {inspection.inspectorName}</div>
            <div className="font-mono-tabular">
              {inspection.inspectedAt
                ? `Completed ${formatDateTime(inspection.inspectedAt)}`
                : `Queued ${formatDateTime(inspection.createdAt)}`}
            </div>
          </div>
        </div>

        {!canSubmit && !isCompleted && (
          <div className="bg-[#FFFBEB] border border-[#FDE68A] rounded p-3 flex items-center gap-2 text-xs text-[#92400E]">
            <ShieldAlert className="w-4 h-4 shrink-0" aria-hidden="true" />
            <span>
              Read-only view: Switch to Quality Inspector or Administrator via the Role Switcher to
              submit QC dispositions.
            </span>
          </div>
        )}
      </section>

      <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
        {/* Left: Checklist & Physical Verification */}
        <section className="lg:col-span-7 bg-white border border-slate-200 rounded-lg p-5 space-y-5">
          <h2 className="text-sm font-semibold text-[#101C2C]">
            Mandatory Inspection Checklist
          </h2>

          <div className="divide-y divide-slate-100 border border-slate-200 rounded">
            {checklist.map((item) => (
              <div
                key={item.id}
                className="p-3.5 flex flex-col sm:flex-row sm:items-center justify-between gap-3"
              >
                <div className="space-y-0.5">
                  <div className="text-xs sm:text-sm font-medium text-[#101C2C]">
                    {item.label}{' '}
                    {item.mandatory && (
                      <span className="text-[#DC2626] font-semibold" aria-label="mandatory">
                        *
                      </span>
                    )}
                  </div>
                  {item.remarks && <div className="text-xs text-slate-500">{item.remarks}</div>}
                </div>

                <div className="flex items-center gap-1.5 shrink-0">
                  <button
                    type="button"
                    disabled={isCompleted || !canSubmit}
                    onClick={() => updateChecklistStatus(item.id, 'Pass')}
                    className={`min-h-[38px] px-3 rounded text-xs font-medium border inline-flex items-center gap-1 transition-colors cursor-pointer disabled:opacity-60 ${
                      item.status === 'Pass'
                        ? 'bg-[#059669] text-white border-[#059669]'
                        : 'bg-white text-slate-700 border-slate-300 hover:bg-slate-50'
                    }`}
                  >
                    <CheckCircle2 className="w-3.5 h-3.5" aria-hidden="true" />
                    <span>Pass</span>
                  </button>
                  <button
                    type="button"
                    disabled={isCompleted || !canSubmit}
                    onClick={() => updateChecklistStatus(item.id, 'Fail')}
                    className={`min-h-[38px] px-3 rounded text-xs font-medium border inline-flex items-center gap-1 transition-colors cursor-pointer disabled:opacity-60 ${
                      item.status === 'Fail'
                        ? 'bg-[#DC2626] text-white border-[#DC2626]'
                        : 'bg-white text-slate-700 border-slate-300 hover:bg-slate-50'
                    }`}
                  >
                    <XCircle className="w-3.5 h-3.5" aria-hidden="true" />
                    <span>Fail</span>
                  </button>
                </div>
              </div>
            ))}
          </div>

          <div className="grid grid-cols-1 sm:grid-cols-3 gap-4 pt-1">
            <div>
              <label
                htmlFor="packaging-cond"
                className="block text-xs font-medium text-slate-700 mb-1"
              >
                Packaging Condition *
              </label>
              <select
                id="packaging-cond"
                disabled={isCompleted || !canSubmit}
                value={packagingCondition}
                onChange={(e) =>
                  setPackagingCondition(e.target.value as Inspection['packagingCondition'])
                }
                className="w-full min-h-[44px] px-3 text-xs font-medium bg-white border border-slate-300 rounded disabled:bg-slate-50"
              >
                <option value="Unchecked">Select condition...</option>
                <option value="Intact">Intact</option>
                <option value="Minor Wear">Minor Wear</option>
                <option value="Damaged">Damaged</option>
              </select>
            </div>

            <div>
              <span className="block text-xs font-medium text-slate-700 mb-1">
                Physical Damage Observed
              </span>
              <button
                type="button"
                disabled={isCompleted || !canSubmit}
                onClick={() => setPhysicalDamage((v) => !v)}
                className={`w-full min-h-[44px] px-3 text-xs font-medium rounded border text-left cursor-pointer disabled:opacity-60 ${
                  physicalDamage
                    ? 'bg-[#FEF2F2] border-[#FECACA] text-[#991B1B]'
                    : 'bg-white border-slate-300 text-slate-700'
                }`}
              >
                {physicalDamage ? 'Yes — Damage Recorded' : 'No Physical Damage'}
              </button>
            </div>

            <div>
              <span className="block text-xs font-medium text-slate-700 mb-1">
                Specification Compliance
              </span>
              <button
                type="button"
                disabled={isCompleted || !canSubmit}
                onClick={() => setSpecCompliant((v) => !v)}
                className={`w-full min-h-[44px] px-3 text-xs font-medium rounded border text-left cursor-pointer disabled:opacity-60 ${
                  specCompliant
                    ? 'bg-[#ECFDF5] border-[#A7F3D0] text-[#065F46]'
                    : 'bg-[#FEF2F2] border-[#FECACA] text-[#991B1B]'
                }`}
              >
                {specCompliant ? 'Compliant with Spec' : 'Non-Compliant'}
              </button>
            </div>
          </div>

          {/* Photo Attachment Placeholder */}
          <div className="border border-slate-200 rounded p-3.5 space-y-3 bg-slate-50">
            <div className="flex items-center justify-between gap-2">
              <div className="flex items-center gap-2 text-xs font-semibold text-[#101C2C]">
                <Camera className="w-4 h-4 text-slate-500" aria-hidden="true" />
                <span>Inspection Photo Evidence (Simulated Attachment)</span>
              </div>
              {!isCompleted && canSubmit && (
                <button
                  type="button"
                  onClick={() => setPhotoAttached((v) => !v)}
                  className="text-xs font-medium text-[#1D4ED8] hover:underline cursor-pointer"
                >
                  {photoAttached ? 'Remove Sample Photo' : 'Attach Sample Photo'}
                </button>
              )}
            </div>
            {photoAttached && inspection.photoAttachmentRef ? (
              <div className="flex flex-col sm:flex-row gap-3 items-start">
                <img
                  src={inspection.photoAttachmentRef}
                  alt={photoNote}
                  referrerPolicy="no-referrer"
                  className="w-full sm:w-40 h-28 object-cover rounded border border-slate-200 bg-slate-200"
                />
                <div className="flex-1 w-full">
                  <label htmlFor="qc-photo-note" className="block text-[11px] text-slate-500 mb-1">
                    Evidence Caption
                  </label>
                  <input
                    id="qc-photo-note"
                    type="text"
                    disabled={isCompleted || !canSubmit}
                    value={photoNote}
                    onChange={(e) => setPhotoNote(e.target.value)}
                    className="w-full min-h-[40px] px-3 text-xs bg-white border border-slate-300 rounded"
                  />
                </div>
              </div>
            ) : (
              <p className="text-xs text-slate-500">
                No photo uploaded. Simulated attachment placeholder ready if visual documentation is required.
              </p>
            )}
          </div>
        </section>

        {/* Right: Quantity Verification & Disposition */}
        <section className="lg:col-span-5 bg-white border border-slate-200 rounded-lg p-5 space-y-5">
          <h2 className="text-sm font-semibold text-[#101C2C]">
            Quantity Verification &amp; Disposition
          </h2>

          <div className="grid grid-cols-2 gap-3">
            <div className="p-3 bg-slate-50 border border-slate-200 rounded">
              <div className="text-xs text-slate-500">Expected (PO / ASN)</div>
              <div className="text-lg font-bold font-mono-tabular text-[#101C2C] mt-0.5">
                {inspection.expectedQuantity}
              </div>
            </div>
            <div>
              <label htmlFor="received-qty" className="block text-xs font-medium text-slate-700 mb-1">
                Received Count
              </label>
              <input
                id="received-qty"
                type="number"
                min={0}
                disabled={isCompleted || !canSubmit}
                value={receivedQty}
                onChange={(e) => {
                  const val = Math.max(0, Number(e.target.value));
                  setReceivedQty(val);
                  if (decision === 'Accepted') {
                    setAcceptedQty(val);
                    setRejectedQty(0);
                  } else if (decision === 'Rejected') {
                    setAcceptedQty(0);
                    setRejectedQty(val);
                  }
                }}
                className="w-full min-h-[44px] px-3 text-sm font-mono-tabular font-semibold border border-slate-300 rounded"
              />
            </div>
          </div>

          <div>
            <span className="block text-xs font-medium text-slate-700 mb-2">
              Final Inspection Decision *
            </span>
            <div className="grid grid-cols-3 gap-2">
              {(['Accepted', 'Partially Accepted', 'Rejected'] as const).map((opt) => (
                <button
                  key={opt}
                  type="button"
                  disabled={isCompleted || !canSubmit}
                  onClick={() => handleDecisionSelect(opt)}
                  className={`min-h-[44px] px-2 py-2 text-xs font-semibold rounded border transition-colors cursor-pointer disabled:opacity-60 ${
                    decision === opt
                      ? opt === 'Accepted'
                        ? 'bg-[#059669] text-white border-[#059669]'
                        : opt === 'Rejected'
                        ? 'bg-[#DC2626] text-white border-[#DC2626]'
                        : 'bg-[#D97706] text-white border-[#D97706]'
                      : 'bg-white text-slate-700 border-slate-300 hover:bg-slate-50'
                  }`}
                >
                  {opt === 'Partially Accepted' ? 'Partial' : opt}
                </button>
              ))}
            </div>
          </div>

          <div className="grid grid-cols-2 gap-3">
            <div>
              <label htmlFor="accepted-qty" className="block text-xs font-medium text-slate-700 mb-1">
                Accepted Qty
              </label>
              <input
                id="accepted-qty"
                type="number"
                min={0}
                disabled={isCompleted || !canSubmit || decision !== 'Partially Accepted'}
                value={acceptedQty}
                onChange={(e) => {
                  const acc = Math.max(0, Math.min(receivedQty, Number(e.target.value)));
                  setAcceptedQty(acc);
                  setRejectedQty(Math.max(0, receivedQty - acc));
                }}
                className="w-full min-h-[44px] px-3 text-sm font-mono-tabular font-semibold border border-slate-300 rounded disabled:bg-slate-50"
              />
            </div>
            <div>
              <label htmlFor="rejected-qty" className="block text-xs font-medium text-slate-700 mb-1">
                Rejected / Quarantine Qty
              </label>
              <input
                id="rejected-qty"
                type="number"
                min={0}
                disabled={isCompleted || !canSubmit || decision !== 'Partially Accepted'}
                value={rejectedQty}
                onChange={(e) => {
                  const rej = Math.max(0, Math.min(receivedQty, Number(e.target.value)));
                  setRejectedQty(rej);
                  setAcceptedQty(Math.max(0, receivedQty - rej));
                }}
                className="w-full min-h-[44px] px-3 text-sm font-mono-tabular font-semibold border border-slate-300 rounded disabled:bg-slate-50"
              />
            </div>
          </div>

          <div>
            <label htmlFor="rejection-reason" className="block text-xs font-medium text-slate-700 mb-1">
              {decision === 'Accepted'
                ? 'Inspector Remarks (Optional)'
                : 'Rejection / Discrepancy Reason *'}
            </label>
            <textarea
              id="rejection-reason"
              rows={3}
              disabled={isCompleted || !canSubmit}
              value={rejectionReason}
              onChange={(e) => setRejectionReason(e.target.value)}
              placeholder="Document defect type, measurement deviation, or non-conformance..."
              className="w-full p-2.5 text-sm border border-slate-300 rounded disabled:bg-slate-50"
            />
          </div>

          {validationErrors.length > 0 && (
            <div
              role="alert"
              className="bg-[#FEF2F2] border border-[#FECACA] rounded p-3 space-y-1 text-xs text-[#991B1B]"
            >
              <div className="font-semibold flex items-center gap-1.5">
                <AlertTriangle className="w-4 h-4 shrink-0" aria-hidden="true" />
                <span>Cannot submit incomplete inspection:</span>
              </div>
              <ul className="list-disc pl-5 space-y-0.5">
                {validationErrors.map((err) => (
                  <li key={err}>{err}</li>
                ))}
              </ul>
            </div>
          )}

          {!isCompleted && canSubmit && (
            <button
              type="button"
              onClick={handleValidateAndConfirm}
              className="w-full min-h-[48px] px-4 py-2.5 bg-[#101C2C] hover:bg-[#1E2E46] text-white text-sm font-semibold rounded transition-colors cursor-pointer"
            >
              Submit Inspection Decision
            </button>
          )}
        </section>
      </div>

      <ConfirmationModal
        open={confirmOpen}
        title={`Confirm Quality Decision: ${decision}`}
        description="Once submitted, accepted units will queue for Warehouse Putaway and rejected units will be locked in Quarantine."
        confirmLabel={`Finalize ${decision}`}
        variant={decision === 'Rejected' ? 'danger' : 'success'}
        details={[
          { label: 'Inspection Ref', value: inspection.inspectionRef },
          { label: 'Accepted Quantity', value: String(acceptedQty) },
          { label: 'Quarantined Quantity', value: String(rejectedQty) },
        ]}
        onCancel={() => setConfirmOpen(false)}
        onConfirm={() => {
          const res = onSubmit({
            receivedQuantity: receivedQty,
            acceptedQuantity: acceptedQty,
            rejectedQuantity: rejectedQty,
            packagingCondition,
            physicalDamageObserved: physicalDamage,
            specificationCompliant: specCompliant,
            decision,
            rejectionReason,
            checklist,
            photoNote,
          });
          setConfirmOpen(false);
          if (!res.ok) {
            setValidationErrors(res.errors);
          } else {
            onBack();
          }
        }}
      />
    </div>
  );
}
