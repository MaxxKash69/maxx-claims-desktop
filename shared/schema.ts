// ============================================================================
// Shared data model — plain TypeScript types + Zod schemas.
//
// The app talks to Supabase via PostgREST (@supabase/supabase-js). There is no
// ORM. The DATABASE columns are snake_case (password_hash, created_at, claim_id,
// storage_path, ...). The APPLICATION types below are camelCase — the DB layer
// (server/storage.ts) maps between the two at the query boundary so every
// consumer (routes, claim_defense, the React client) keeps using camelCase and
// no other file needs to change.
//
// Timestamps are epoch seconds (Date.now()/1000|0) stored as bigint/number.
// JSON columns (dispute_matrix_json, ...) are TEXT — callers JSON.stringify on
// write and JSON.parse on read.
// ============================================================================
import { z } from "zod";

const epoch = () => z.number().int();

// ===== USERS =====
export const userSchema = z.object({
  id: z.string(),
  email: z.string().email(),
  passwordHash: z.string(),
  name: z.string(),
  role: z.string(), // 'owner' | 'crew' | 'adjuster'
  createdAt: epoch(),
});
export type User = z.infer<typeof userSchema>;
export type PublicUser = Omit<User, "passwordHash">;

// Insert payload for a user (server sets id/createdAt; password gets hashed).
export const insertUserSchema = userSchema
  .omit({ id: true, createdAt: true, passwordHash: true })
  .extend({ password: z.string().min(6) });
export type InsertUser = z.infer<typeof insertUserSchema>;

// ===== SESSIONS =====
export const sessionSchema = z.object({
  id: z.string(),
  userId: z.string(),
  token: z.string(),
  expiresAt: epoch(),
});
export type Session = z.infer<typeof sessionSchema>;

// ===== CLAIMS =====
export const claimSchema = z.object({
  id: z.string(),
  // identity
  insuredName: z.string(),
  carrier: z.string(),
  claimNumber: z.string().nullable().optional(),
  policyNumber: z.string().nullable().optional(),
  adjusterName: z.string().nullable().optional(),
  adjusterEmail: z.string().nullable().optional(),
  adjusterPhone: z.string().nullable().optional(),
  // property
  propertyAddress: z.string(),
  propertyCity: z.string().nullable().optional(),
  propertyState: z.string().nullable().optional(),
  propertyZip: z.string().nullable().optional(),
  latitude: z.number().nullable().optional(),
  longitude: z.number().nullable().optional(),
  // loss
  dateOfLoss: z.string().nullable().optional(),
  typeOfLoss: z.string().nullable().optional(),
  // financials
  carrierRcv: z.number().nullable().optional(),
  carrierAcv: z.number().nullable().optional(),
  deductible: z.number().nullable().optional(),
  netClaim: z.number().nullable().optional(),
  revisedRcv: z.number().nullable().optional(),
  additionalRecovery: z.number().nullable().optional(),
  status: z.string(),
  // files
  adjusterReportPath: z.string().nullable().optional(),
  supplementPdfPath: z.string().nullable().optional(),
  // meta
  createdBy: z.string().nullable().optional(),
  createdAt: epoch(),
  updatedAt: epoch(),
  notes: z.string().nullable().optional(),
});
export type Claim = z.infer<typeof claimSchema>;

export const insertClaimSchema = claimSchema.omit({
  id: true,
  createdAt: true,
  updatedAt: true,
});
export type InsertClaim = z.infer<typeof insertClaimSchema>;

// ===== PHOTOS =====
export const photoSchema = z.object({
  id: z.string(),
  claimId: z.string(),
  filename: z.string(),
  originalName: z.string().nullable().optional(),
  caption: z.string().nullable().optional(),
  category: z.string().nullable().optional(), // damage|overview|evidence|measurement|other
  takenAt: epoch().nullable().optional(),
  uploadedBy: z.string().nullable().optional(),
  uploadedAt: epoch(),
  latitude: z.number().nullable().optional(),
  longitude: z.number().nullable().optional(),
  // Supabase Storage object key inside the `claim-photos` bucket.
  storagePath: z.string().nullable().optional(),
});
export type Photo = z.infer<typeof photoSchema>;

export const insertPhotoSchema = photoSchema.omit({
  id: true,
  uploadedAt: true,
});
export type InsertPhoto = z.infer<typeof insertPhotoSchema>;

// ===== SETTINGS =====
export const settingSchema = z.object({
  key: z.string(),
  value: z.string(),
});
export type Setting = z.infer<typeof settingSchema>;

// ===== CLAIM DEFENSE =====
export const claimDefensePackageSchema = z.object({
  id: z.string(),
  claimId: z.string().nullable().optional(),
  status: z.string(), // draft|generating|complete|failed
  qcPassed: z.boolean(),
  createdBy: z.string().nullable().optional(),
  createdAt: epoch(),
  executiveSummary: z.string().nullable().optional(),
  disputeMatrixJson: z.string().nullable().optional(),
  varianceReportJson: z.string().nullable().optional(),
  qcAuditJson: z.string().nullable().optional(),
});
export type ClaimDefensePackage = z.infer<typeof claimDefensePackageSchema>;

export const claimDefenseDocumentSchema = z.object({
  id: z.string(),
  packageId: z.string(),
  kind: z.string(),
  filename: z.string(),
  originalName: z.string().nullable().optional(),
  mimeType: z.string().nullable().optional(),
  filePath: z.string(),
  ocrText: z.string().nullable().optional(),
  side: z.string().nullable().optional(), // carrier|contractor
  uploadedAt: epoch(),
  // Supabase Storage object key inside the `claim-defense-docs` bucket.
  storagePath: z.string().nullable().optional(),
});
export type ClaimDefenseDocument = z.infer<typeof claimDefenseDocumentSchema>;

export const claimDefenseOutputSchema = z.object({
  id: z.string(),
  packageId: z.string(),
  reportKind: z.string(),
  filePath: z.string(),
  createdAt: epoch(),
  // Supabase Storage object key inside the `claim-defense-outputs` bucket.
  storagePath: z.string().nullable().optional(),
});
export type ClaimDefenseOutput = z.infer<typeof claimDefenseOutputSchema>;

// ===== ENUMS / CONSTANTS =====
export const DEFENSE_DOC_KINDS = [
  "denial_letter",
  "partial_denial",
  "reservation_of_rights",
  "carrier_estimate",
  "engineer_report",
  "adjuster_email",
  "carrier_photos",
  "contractor_estimate",
  "eagleview",
  "hover",
  "contractor_photos",
] as const;
export type DefenseDocKind = (typeof DEFENSE_DOC_KINDS)[number];

export const DEFENSE_REPORT_KINDS = [
  "carrier_response_letter",
  "supplement_justification",
  "code_analysis",
  "manufacturer_compliance",
  "scope_variance",
  "executive_summary",
  "full_package",
] as const;
export type DefenseReportKind = (typeof DEFENSE_REPORT_KINDS)[number];

export const CLAIM_STATUSES = [
  "new",
  "scanning",
  "in_review",
  "supplement_built",
  "submitted",
  "approved",
  "denied",
  "closed",
] as const;
export type ClaimStatus = (typeof CLAIM_STATUSES)[number];

export const PHOTO_CATEGORIES = [
  "damage",
  "overview",
  "evidence",
  "measurement",
  "other",
] as const;

// ============================================================================
// Column maps: camelCase application field <-> snake_case Postgres column.
// Used by server/storage.ts to translate at the PostgREST boundary. Kept here
// next to the schema so the two never drift.
// ============================================================================
export const COLUMN_MAPS = {
  users: {
    id: "id",
    email: "email",
    passwordHash: "password_hash",
    name: "name",
    role: "role",
    createdAt: "created_at",
  },
  sessions: {
    id: "id",
    userId: "user_id",
    token: "token",
    expiresAt: "expires_at",
  },
  claims: {
    id: "id",
    insuredName: "insured_name",
    carrier: "carrier",
    claimNumber: "claim_number",
    policyNumber: "policy_number",
    adjusterName: "adjuster_name",
    adjusterEmail: "adjuster_email",
    adjusterPhone: "adjuster_phone",
    propertyAddress: "property_address",
    propertyCity: "property_city",
    propertyState: "property_state",
    propertyZip: "property_zip",
    latitude: "latitude",
    longitude: "longitude",
    dateOfLoss: "date_of_loss",
    typeOfLoss: "type_of_loss",
    carrierRcv: "carrier_rcv",
    carrierAcv: "carrier_acv",
    deductible: "deductible",
    netClaim: "net_claim",
    revisedRcv: "revised_rcv",
    additionalRecovery: "additional_recovery",
    status: "status",
    adjusterReportPath: "adjuster_report_path",
    supplementPdfPath: "supplement_pdf_path",
    createdBy: "created_by",
    createdAt: "created_at",
    updatedAt: "updated_at",
    notes: "notes",
  },
  photos: {
    id: "id",
    claimId: "claim_id",
    filename: "filename",
    originalName: "original_name",
    caption: "caption",
    category: "category",
    takenAt: "taken_at",
    uploadedBy: "uploaded_by",
    uploadedAt: "uploaded_at",
    latitude: "latitude",
    longitude: "longitude",
    storagePath: "storage_path",
  },
  settings: {
    key: "key",
    value: "value",
  },
  claim_defense_packages: {
    id: "id",
    claimId: "claim_id",
    status: "status",
    qcPassed: "qc_passed",
    createdBy: "created_by",
    createdAt: "created_at",
    executiveSummary: "executive_summary",
    disputeMatrixJson: "dispute_matrix_json",
    varianceReportJson: "variance_report_json",
    qcAuditJson: "qc_audit_json",
  },
  claim_defense_documents: {
    id: "id",
    packageId: "package_id",
    kind: "kind",
    filename: "filename",
    originalName: "original_name",
    mimeType: "mime_type",
    filePath: "file_path",
    ocrText: "ocr_text",
    side: "side",
    uploadedAt: "uploaded_at",
    storagePath: "storage_path",
  },
  claim_defense_outputs: {
    id: "id",
    packageId: "package_id",
    reportKind: "report_kind",
    filePath: "file_path",
    createdAt: "created_at",
    storagePath: "storage_path",
  },
} as const;

export type TableName = keyof typeof COLUMN_MAPS;
