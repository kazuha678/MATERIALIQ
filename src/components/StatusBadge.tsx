import {
  AlertTriangle,
  CheckCircle2,
  Clock,
  Info,
  PackageCheck,
  ShieldAlert,
  Truck,
  XCircle,
} from 'lucide-react';
import type { InspectionDecision, InventoryStatus, PurchaseOrder, ShipmentStage } from '../types/domain';

type SemanticTone = 'emerald' | 'amber' | 'crimson' | 'blue' | 'slate';

const TONE_CLASSES: Record<SemanticTone, string> = {
  emerald: 'bg-[#ECFDF5] text-[#065F46] border-[#A7F3D0]',
  amber: 'bg-[#FFFBEB] text-[#92400E] border-[#FDE68A]',
  crimson: 'bg-[#FEF2F2] text-[#991B1B] border-[#FECACA]',
  blue: 'bg-[#EFF6FF] text-[#1E40AF] border-[#BFDBFE]',
  slate: 'bg-[#F1F5F9] text-[#334155] border-[#CBD5E1]',
};

export function ShipmentStageBadge({
  stage,
  isDelayed,
}: {
  stage: ShipmentStage;
  isDelayed?: boolean;
}) {
  let tone: SemanticTone = 'slate';
  let Icon = Clock;

  if (stage === 'Accepted' || stage === 'Closed') {
    tone = 'emerald';
    Icon = CheckCircle2;
  } else if (stage === 'Rejected') {
    tone = 'crimson';
    Icon = XCircle;
  } else if (stage === 'Partially Accepted' || stage === 'Inspection Pending') {
    tone = 'amber';
    Icon = AlertTriangle;
  } else if (stage === 'In Transit' || stage === 'Dispatched' || stage === 'Arrived') {
    tone = isDelayed ? 'crimson' : 'blue';
    Icon = isDelayed ? AlertTriangle : Truck;
  } else if (stage === 'Ready for Dispatch' || stage === 'Packing') {
    tone = 'blue';
    Icon = PackageCheck;
  }

  return (
    <span
      className={`inline-flex items-center gap-1.5 px-2 py-0.5 text-xs font-medium border rounded ${TONE_CLASSES[tone]} whitespace-nowrap shrink-0`}
    >
      <Icon className="w-3.5 h-3.5 shrink-0" aria-hidden="true" />
      <span>{stage}</span>
    </span>
  );
}

export function InspectionBadge({ decision }: { decision: InspectionDecision }) {
  const map: Record<InspectionDecision, { tone: SemanticTone; Icon: typeof Clock }> = {
    Pending: { tone: 'amber', Icon: Clock },
    Accepted: { tone: 'emerald', Icon: CheckCircle2 },
    'Partially Accepted': { tone: 'amber', Icon: AlertTriangle },
    Rejected: { tone: 'crimson', Icon: XCircle },
  };
  const { tone, Icon } = map[decision];
  return (
    <span
      className={`inline-flex items-center gap-1.5 px-2 py-0.5 text-xs font-medium border rounded ${TONE_CLASSES[tone]} whitespace-nowrap shrink-0`}
    >
      <Icon className="w-3.5 h-3.5 shrink-0" aria-hidden="true" />
      <span>{decision}</span>
    </span>
  );
}

export function InventoryStatusBadge({ status }: { status: InventoryStatus }) {
  if (status === 'available') {
    return (
      <span
        className={`inline-flex items-center gap-1.5 px-2 py-0.5 text-xs font-medium border rounded ${TONE_CLASSES.emerald} whitespace-nowrap shrink-0`}
      >
        <CheckCircle2 className="w-3.5 h-3.5 shrink-0" aria-hidden="true" />
        <span>Available Stock</span>
      </span>
    );
  }
  if (status === 'pending_putaway') {
    return (
      <span
        className={`inline-flex items-center gap-1.5 px-2 py-0.5 text-xs font-medium border rounded ${TONE_CLASSES.amber} whitespace-nowrap shrink-0`}
      >
        <Clock className="w-3.5 h-3.5 shrink-0" aria-hidden="true" />
        <span>Pending Putaway</span>
      </span>
    );
  }
  return (
    <span
      className={`inline-flex items-center gap-1.5 px-2 py-0.5 text-xs font-medium border rounded ${TONE_CLASSES.crimson} whitespace-nowrap shrink-0`}
    >
      <ShieldAlert className="w-3.5 h-3.5 shrink-0" aria-hidden="true" />
      <span>Quarantined</span>
    </span>
  );
}

export function PoStatusBadge({ status }: { status: PurchaseOrder['status'] }) {
  const map: Record<PurchaseOrder['status'], { tone: SemanticTone; Icon: typeof Info }> = {
    Open: { tone: 'amber', Icon: Clock },
    'Packing Acknowledged': { tone: 'blue', Icon: PackageCheck },
    Dispatched: { tone: 'emerald', Icon: Truck },
    Fulfilled: { tone: 'emerald', Icon: CheckCircle2 },
  };
  const { tone, Icon } = map[status];
  return (
    <span
      className={`inline-flex items-center gap-1.5 px-2 py-0.5 text-xs font-medium border rounded ${TONE_CLASSES[tone]} whitespace-nowrap shrink-0`}
    >
      <Icon className="w-3.5 h-3.5 shrink-0" aria-hidden="true" />
      <span>{status}</span>
    </span>
  );
}
