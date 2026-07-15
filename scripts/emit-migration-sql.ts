/**
 * Emits idempotent Postgres INSERT statements from the legacy SQLite data so the
 * relational rows can be loaded into Supabase via the MCP execute_sql path when a
 * direct DATABASE_URL connection isn't available. File uploads (Storage) are NOT
 * handled here — they require the service_role key and are done by the main
 * migration script (scripts/migrate-sqlite-to-supabase.ts).
 *
 * Storage-path columns are populated with the DESTINATION keys so that once the
 * files are uploaded (by the main script) the app resolves them correctly.
 */
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
const __dirname = path.dirname(fileURLToPath(import.meta.url));
import Database from "better-sqlite3";

const ROOT = path.resolve(__dirname, "..");
const sqlite = new Database(path.join(ROOT, "data.db"), { readonly: true });

function q(v: any): string {
  if (v === null || v === undefined) return "NULL";
  if (typeof v === "number") return String(v);
  if (typeof v === "boolean") return v ? "true" : "false";
  return "'" + String(v).replace(/'/g, "''") + "'";
}
function sanitizeName(name: string): string {
  return (name || "file").replace(/[^a-zA-Z0-9._-]+/g, "_").slice(0, 120) || "file";
}

const out: string[] = [];

function emit(table: string, cols: string[], rows: any[][], conflictTarget = "id") {
  for (const r of rows) {
    out.push(
      `INSERT INTO ${table} (${cols.join(", ")}) VALUES (${r.map(q).join(", ")}) ON CONFLICT (${conflictTarget}) DO NOTHING;`,
    );
  }
}

// users
emit("users", ["id", "email", "password_hash", "name", "role", "created_at"],
  (sqlite.prepare("SELECT * FROM users").all() as any[]).map((r) => [r.id, r.email, r.password_hash, r.name, r.role, Number(r.created_at)]));

// sessions
emit("sessions", ["id", "user_id", "token", "expires_at"],
  (sqlite.prepare("SELECT * FROM sessions").all() as any[]).map((r) => [r.id, r.user_id, r.token, Number(r.expires_at)]));

// claims
emit("claims", [
  "id", "insured_name", "carrier", "claim_number", "policy_number", "adjuster_name", "adjuster_email", "adjuster_phone",
  "property_address", "property_city", "property_state", "property_zip", "latitude", "longitude", "date_of_loss", "type_of_loss",
  "carrier_rcv", "carrier_acv", "deductible", "net_claim", "revised_rcv", "additional_recovery", "status",
  "adjuster_report_path", "supplement_pdf_path", "created_by", "created_at", "updated_at", "notes",
], (sqlite.prepare("SELECT * FROM claims").all() as any[]).map((r) => [
  r.id, r.insured_name, r.carrier, r.claim_number, r.policy_number, r.adjuster_name, r.adjuster_email, r.adjuster_phone,
  r.property_address, r.property_city, r.property_state, r.property_zip, r.latitude, r.longitude, r.date_of_loss, r.type_of_loss,
  r.carrier_rcv, r.carrier_acv, r.deductible, r.net_claim, r.revised_rcv, r.additional_recovery, r.status,
  r.adjuster_report_path, r.supplement_pdf_path, r.created_by, Number(r.created_at), Number(r.updated_at), r.notes,
]));

// photos (storage_path = destination key)
emit("photos", ["id", "claim_id", "filename", "original_name", "caption", "category", "taken_at", "uploaded_by", "uploaded_at", "latitude", "longitude", "storage_path"],
  (sqlite.prepare("SELECT * FROM photos").all() as any[]).map((r) => [
    r.id, r.claim_id, r.filename, r.original_name, r.caption, r.category,
    r.taken_at != null ? Number(r.taken_at) : null, r.uploaded_by, Number(r.uploaded_at), r.latitude, r.longitude,
    `${r.claim_id}/${r.id}-${sanitizeName(r.filename)}`,
  ]));

// settings
emit("settings", ["key", "value"],
  (sqlite.prepare("SELECT * FROM settings").all() as any[]).map((r) => [r.key, r.value]), "key");

// claim_defense_packages
emit("claim_defense_packages", ["id", "claim_id", "status", "qc_passed", "created_by", "created_at", "executive_summary", "dispute_matrix_json", "variance_report_json", "qc_audit_json"],
  (sqlite.prepare("SELECT * FROM claim_defense_packages").all() as any[]).map((r) => [
    r.id, r.claim_id, r.status, !!r.qc_passed, r.created_by, Number(r.created_at), r.executive_summary, r.dispute_matrix_json, r.variance_report_json, r.qc_audit_json,
  ]));

// claim_defense_documents (file_path + storage_path = destination key)
emit("claim_defense_documents", ["id", "package_id", "kind", "filename", "original_name", "mime_type", "file_path", "ocr_text", "side", "uploaded_at", "storage_path"],
  (sqlite.prepare("SELECT * FROM claim_defense_documents").all() as any[]).map((r) => {
    const key = `${r.package_id}/${r.id}-${sanitizeName(r.filename)}`;
    return [r.id, r.package_id, r.kind, r.filename, r.original_name, r.mime_type, key, r.ocr_text, r.side, Number(r.uploaded_at), key];
  }));

// claim_defense_outputs (file_path + storage_path = destination key)
emit("claim_defense_outputs", ["id", "package_id", "report_kind", "file_path", "created_at", "storage_path"],
  (sqlite.prepare("SELECT * FROM claim_defense_outputs").all() as any[]).map((r) => {
    const key = `${r.package_id}/${r.report_kind}.pdf`;
    return [r.id, r.package_id, r.report_kind, key, Number(r.created_at), key];
  }));

sqlite.close();
fs.writeFileSync(path.join(ROOT, "scripts", "migration.sql"), out.join("\n") + "\n");
console.log(`Wrote ${out.length} statements to scripts/migration.sql`);
