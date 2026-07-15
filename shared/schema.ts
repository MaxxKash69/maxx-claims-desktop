import {
  pgTable,
  text,
  bigint,
  doublePrecision,
  boolean,
} from "drizzle-orm/pg-core";
import { createInsertSchema } from "drizzle-zod";
import { z } from "zod";

// NOTE: This app stores epoch-second timestamps (Date.now()/1000|0) as integers.
// Postgres has no unsigned 32-bit int, so we use bigint({ mode: "number" }) which
// maps to JS `number` and comfortably holds epoch seconds. `doublePrecision`
// mirrors the previous SQLite `real` columns (float8). Booleans use the native
// Postgres `boolean` type (the old SQLite "integer boolean" hack is gone).

// Epoch-second integer timestamps. bigint({mode:'number'}) maps to JS number and
// holds epoch seconds comfortably (Postgres has no unsigned 32-bit int).
const epoch = (col: string) => bigint(col, { mode: "number" });

export const users = pgTable("users", {
  id: text("id").primaryKey(),
  email: text("email").notNull().unique(),
  passwordHash: text("password_hash").notNull(),
  name: text("name").notNull(),
  role: text("role").notNull(), // 'owner' | 'crew' | 'adjuster'
  createdAt: epoch("created_at").notNull(),
});

export const sessions = pgTable("sessions", {
  id: text("id").primaryKey(),
  userId: text("user_id").notNull(),
  token: text("token").notNull().unique(),
  expiresAt: epoch("expires_at").notNull(),
});

export const claims = pgTable("claims", {
  id: text("id").primaryKey(),
  // identity
  insuredName: text("insured_name").notNull(),
  carrier: text("carrier").notNull(),
  claimNumber: text("claim_number"),
  policyNumber: text("policy_number"),
  adjusterName: text("adjuster_name"),
  adjusterEmail: text("adjuster_email"),
  adjusterPhone: text("adjuster_phone"),
  // property
  propertyAddress: text("property_address").notNull(),
  propertyCity: text("property_city"),
  propertyState: text("property_state"),
  propertyZip: text("property_zip"),
  latitude: doublePrecision("latitude"),
  longitude: doublePrecision("longitude"),
  // loss
  dateOfLoss: text("date_of_loss"),
  typeOfLoss: text("type_of_loss"),
  // financials
  carrierRcv: doublePrecision("carrier_rcv"),
  carrierAcv: doublePrecision("carrier_acv"),
  deductible: doublePrecision("deductible"),
  netClaim: doublePrecision("net_claim"),
  revisedRcv: doublePrecision("revised_rcv"),
  additionalRecovery: doublePrecision("additional_recovery"),
  status: text("status").notNull(), // see status set
  // files
  adjusterReportPath: text("adjuster_report_path"),
  supplementPdfPath: text("supplement_pdf_path"),
  // meta
  createdBy: text("created_by"),
  createdAt: epoch("created_at").notNull(),
  updatedAt: epoch("updated_at").notNull(),
  notes: text("notes"),
});

export const photos = pgTable("photos", {
  id: text("id").primaryKey(),
  claimId: text("claim_id").notNull(),
  filename: text("filename").notNull(),
  originalName: text("original_name"),
  caption: text("caption"),
  category: text("category"), // 'damage' | 'overview' | 'evidence' | 'measurement' | 'other'
  takenAt: epoch("taken_at"),
  uploadedBy: text("uploaded_by"),
  uploadedAt: epoch("uploaded_at").notNull(),
  latitude: doublePrecision("latitude"),
  longitude: doublePrecision("longitude"),
  // Supabase Storage object key inside the `claim-photos` bucket.
  storagePath: text("storage_path"),
});

export const settings = pgTable("settings", {
  key: text("key").primaryKey(),
  value: text("value").notNull(),
});

// ===== CLAIM DEFENSE =====
export const claimDefensePackages = pgTable("claim_defense_packages", {
  id: text("id").primaryKey(),
  claimId: text("claim_id"), // nullable
  status: text("status").notNull(), // 'draft' | 'generating' | 'complete' | 'failed'
  qcPassed: boolean("qc_passed").notNull().default(false),
  createdBy: text("created_by"),
  createdAt: epoch("created_at").notNull(),
  executiveSummary: text("executive_summary"),
  disputeMatrixJson: text("dispute_matrix_json"),
  varianceReportJson: text("variance_report_json"),
  qcAuditJson: text("qc_audit_json"),
});

export const claimDefenseDocuments = pgTable("claim_defense_documents", {
  id: text("id").primaryKey(),
  packageId: text("package_id").notNull(),
  kind: text("kind").notNull(), // see DEFENSE_DOC_KINDS
  filename: text("filename").notNull(),
  originalName: text("original_name"),
  mimeType: text("mime_type"),
  filePath: text("file_path").notNull(),
  ocrText: text("ocr_text"),
  side: text("side"), // 'carrier' | 'contractor'
  uploadedAt: epoch("uploaded_at").notNull(),
  // Supabase Storage object key inside the `claim-defense-docs` bucket.
  storagePath: text("storage_path"),
});

export const claimDefenseOutputs = pgTable("claim_defense_outputs", {
  id: text("id").primaryKey(),
  packageId: text("package_id").notNull(),
  reportKind: text("report_kind").notNull(), // see DEFENSE_REPORT_KINDS
  filePath: text("file_path").notNull(),
  createdAt: epoch("created_at").notNull(),
  // Supabase Storage object key inside the `claim-defense-outputs` bucket.
  storagePath: text("storage_path"),
});

// Insert schemas
export const insertUserSchema = createInsertSchema(users).omit({
  id: true,
  createdAt: true,
  passwordHash: true,
}).extend({
  password: z.string().min(6),
});

export const insertClaimSchema = createInsertSchema(claims).omit({
  id: true,
  createdAt: true,
  updatedAt: true,
});

export const insertPhotoSchema = createInsertSchema(photos).omit({
  id: true,
  uploadedAt: true,
});

// Types
export type User = typeof users.$inferSelect;
export type InsertUser = z.infer<typeof insertUserSchema>;
export type PublicUser = Omit<User, "passwordHash">;

export type Claim = typeof claims.$inferSelect;
export type InsertClaim = z.infer<typeof insertClaimSchema>;

export type Photo = typeof photos.$inferSelect;
export type InsertPhoto = z.infer<typeof insertPhotoSchema>;

export type Session = typeof sessions.$inferSelect;
export type Setting = typeof settings.$inferSelect;

export type ClaimDefensePackage = typeof claimDefensePackages.$inferSelect;
export type ClaimDefenseDocument = typeof claimDefenseDocuments.$inferSelect;
export type ClaimDefenseOutput = typeof claimDefenseOutputs.$inferSelect;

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
