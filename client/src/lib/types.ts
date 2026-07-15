export interface Claim {
  id: string;
  insuredName: string;
  carrier: string;
  claimNumber?: string | null;
  policyNumber?: string | null;
  adjusterName?: string | null;
  adjusterEmail?: string | null;
  adjusterPhone?: string | null;
  propertyAddress: string;
  propertyCity?: string | null;
  propertyState?: string | null;
  propertyZip?: string | null;
  latitude?: number | null;
  longitude?: number | null;
  dateOfLoss?: string | null;
  typeOfLoss?: string | null;
  carrierRcv?: number | null;
  carrierAcv?: number | null;
  deductible?: number | null;
  netClaim?: number | null;
  revisedRcv?: number | null;
  additionalRecovery?: number | null;
  status: string;
  adjusterReportPath?: string | null;
  supplementPdfPath?: string | null;
  createdBy?: string | null;
  createdAt: number;
  updatedAt: number;
  notes?: string | null;
}

export interface Photo {
  id: string;
  claimId: string;
  filename: string;
  originalName?: string | null;
  caption?: string | null;
  category?: string | null;
  takenAt?: number | null;
  uploadedBy?: string | null;
  uploadedAt: number;
  latitude?: number | null;
  longitude?: number | null;
}

export interface PublicUser {
  id: string;
  email: string;
  name: string;
  role: "owner" | "crew" | "adjuster";
  createdAt: number;
}

export const STATUS_LABELS: Record<string, string> = {
  new: "New",
  scanning: "Scanning",
  in_review: "In Review",
  supplement_built: "Supplement Built",
  submitted: "Submitted",
  approved: "Approved",
  denied: "Denied",
  closed: "Closed",
};

export const STATUS_PILL_CLASS: Record<string, string> = {
  new: "pill-new",
  scanning: "pill-scanning",
  in_review: "pill-review",
  supplement_built: "pill-built",
  submitted: "pill-submitted",
  approved: "pill-approved",
  denied: "pill-denied",
  closed: "pill-closed",
};

export const CARRIERS = [
  "Country Financial", "State Farm", "Allstate", "Farmers", "Liberty Mutual",
  "USAA", "Travelers", "Nationwide", "American Family", "Progressive",
  "Erie", "Auto-Owners", "Shelter", "Safeco", "Other",
];

export const LOSS_TYPES = ["Wind", "Hail", "Weather-Hail", "Fire", "Hurricane", "Tornado", "Other"];

export function lastName(full: string): string {
  const parts = (full || "").trim().split(/\s+/);
  return parts[parts.length - 1]?.toLowerCase() || "";
}

export function fmtMoney(n?: number | null) {
  if (n == null || isNaN(Number(n))) return "—";
  return Number(n).toLocaleString("en-US", { style: "currency", currency: "USD", maximumFractionDigits: 0 });
}

export function fmtMoneyDelta(n?: number | null) {
  if (n == null || isNaN(Number(n))) return "—";
  const sign = n >= 0 ? "+" : "";
  return sign + Number(n).toLocaleString("en-US", { style: "currency", currency: "USD", maximumFractionDigits: 0 });
}
