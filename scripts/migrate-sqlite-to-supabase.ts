/**
 * One-shot, idempotent migration from the legacy SQLite database (data.db) and
 * on-disk uploads (server/uploads/) to Supabase (PostgREST tables + Storage).
 *
 * Usage:
 *   tsx scripts/migrate-sqlite-to-supabase.ts
 *
 * Requires in the environment (via .env or the credential proxy):
 *   SUPABASE_URL              https://<ref>.supabase.co
 *   SUPABASE_ANON_KEY         publishable/anon key
 *   SUPABASE_SERVICE_ROLE_KEY service_role key (required to write tables + Storage)
 *
 * Idempotent: every table upsert targets its natural key (id, or email/key),
 * and file uploads use upsert. Re-running never duplicates rows or corrupts
 * data. Files that no longer exist on disk are reported as skipped (not fatal).
 *
 * Skips gracefully if data.db does not exist.
 */
// IMPORTANT: this side-effect import must come FIRST — it maps the credential-
// proxy env var to SUPABASE_SERVICE_ROLE_KEY before ../server/supabase loads and
// validates it. ESM hoists imports in source order.
import "./_bootstrap-cred";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
const __dirname = path.dirname(fileURLToPath(import.meta.url));
import Database from "better-sqlite3";
import { supabaseAdmin, BUCKETS, uploadToBucket } from "../server/supabase";

const ROOT = path.resolve(__dirname, "..");
const SQLITE_PATH = path.join(ROOT, "data.db");
const UPLOADS_DIR = path.join(ROOT, "server", "uploads");

function sanitizeName(name: string): string {
  return (name || "file").replace(/[^a-zA-Z0-9._-]+/g, "_").slice(0, 120) || "file";
}

// Upsert snake_case rows into a Supabase table. Batched: large single upserts
// through the credential pass-through can fail opaquely (empty error), so we
// send rows in small chunks. Idempotent regardless of chunk size.
const UPSERT_CHUNK = 25;
async function upsertRows(
  table: string,
  rows: Record<string, any>[],
  onConflict: string,
): Promise<number> {
  if (!rows.length) return 0;
  for (let i = 0; i < rows.length; i += UPSERT_CHUNK) {
    const chunk = rows.slice(i, i + UPSERT_CHUNK);
    const { error } = await supabaseAdmin.from(table).upsert(chunk, { onConflict });
    if (error) {
      throw new Error(
        `upsert into ${table} failed (rows ${i}-${i + chunk.length}): ` +
          `${error.message || "(empty)"} (code=${error.code || "?"}, details=${error.details || "?"})`,
      );
    }
  }
  return rows.length;
}

type Counts = { read: number; upserted: number };
const summary: Record<string, Counts> = {};
const failedUploads: string[] = [];
const skippedUploads: string[] = [];
const uploadedOk: Record<string, number> = {};

function note(table: string, read: number, upserted: number) {
  summary[table] = { read, upserted };
}
function bump(bucketTag: string) {
  uploadedOk[bucketTag] = (uploadedOk[bucketTag] || 0) + 1;
}

async function main() {
  if (!fs.existsSync(SQLITE_PATH)) {
    console.log("no legacy data.db, skipping migration.");
    process.exit(0);
  }
  const sqlite = new Database(SQLITE_PATH, { readonly: true });

  const tableExists = (name: string): boolean =>
    !!sqlite
      .prepare("SELECT name FROM sqlite_master WHERE type='table' AND name=?")
      .get(name);

  const selectAll = (name: string): any[] =>
    tableExists(name) ? (sqlite.prepare(`SELECT * FROM ${name}`).all() as any[]) : [];

  // ---- users (conflict on id) ----
  {
    const rows = selectAll("users");
    const mapped = rows.map((r) => ({
      id: r.id,
      email: r.email,
      password_hash: r.password_hash,
      name: r.name,
      role: r.role,
      created_at: Number(r.created_at),
    }));
    note("users", rows.length, await upsertRows("users", mapped, "id"));
  }

  // ---- sessions (conflict on id) ----
  {
    const rows = selectAll("sessions");
    const mapped = rows.map((r) => ({
      id: r.id,
      user_id: r.user_id,
      token: r.token,
      expires_at: Number(r.expires_at),
    }));
    note("sessions", rows.length, await upsertRows("sessions", mapped, "id"));
  }

  // ---- claims (conflict on id) ----
  {
    const rows = selectAll("claims");
    const mapped = rows.map((r) => ({
      id: r.id,
      insured_name: r.insured_name,
      carrier: r.carrier,
      claim_number: r.claim_number ?? null,
      policy_number: r.policy_number ?? null,
      adjuster_name: r.adjuster_name ?? null,
      adjuster_email: r.adjuster_email ?? null,
      adjuster_phone: r.adjuster_phone ?? null,
      property_address: r.property_address,
      property_city: r.property_city ?? null,
      property_state: r.property_state ?? null,
      property_zip: r.property_zip ?? null,
      latitude: r.latitude ?? null,
      longitude: r.longitude ?? null,
      date_of_loss: r.date_of_loss ?? null,
      type_of_loss: r.type_of_loss ?? null,
      carrier_rcv: r.carrier_rcv ?? null,
      carrier_acv: r.carrier_acv ?? null,
      deductible: r.deductible ?? null,
      net_claim: r.net_claim ?? null,
      revised_rcv: r.revised_rcv ?? null,
      additional_recovery: r.additional_recovery ?? null,
      status: r.status,
      adjuster_report_path: r.adjuster_report_path ?? null,
      supplement_pdf_path: r.supplement_pdf_path ?? null,
      created_by: r.created_by ?? null,
      created_at: Number(r.created_at),
      updated_at: Number(r.updated_at),
      notes: r.notes ?? null,
    }));
    note("claims", rows.length, await upsertRows("claims", mapped, "id"));
  }

  // ---- photos (+ upload to claim-photos) ----
  {
    const rows = selectAll("photos");
    const mapped: Record<string, any>[] = [];
    for (const r of rows) {
      const displayName = r.filename;
      const key = `${r.claim_id}/${r.id}-${sanitizeName(displayName)}`;
      const diskPath = path.join(UPLOADS_DIR, "photos", r.filename);
      let storagePath: string | null = key;
      if (fs.existsSync(diskPath)) {
        try {
          const buf = fs.readFileSync(diskPath);
          const mime = displayName.toLowerCase().endsWith(".png") ? "image/png" : "image/jpeg";
          await uploadToBucket(BUCKETS.photos, key, buf, mime);
          bump("photos");
        } catch (e: any) {
          failedUploads.push(`photo ${r.id}: ${String(e?.message || e)}`);
        }
      } else {
        skippedUploads.push(`photo ${r.id} (${diskPath} missing)`);
      }
      mapped.push({
        id: r.id,
        claim_id: r.claim_id,
        filename: displayName,
        original_name: r.original_name ?? null,
        caption: r.caption ?? null,
        category: r.category ?? null,
        taken_at: r.taken_at != null ? Number(r.taken_at) : null,
        uploaded_by: r.uploaded_by ?? null,
        uploaded_at: Number(r.uploaded_at),
        latitude: r.latitude ?? null,
        longitude: r.longitude ?? null,
        storage_path: storagePath,
      });
    }
    note("photos", rows.length, await upsertRows("photos", mapped, "id"));
  }

  // ---- settings (conflict on key) ----
  {
    const rows = selectAll("settings");
    const mapped = rows.map((r) => ({ key: r.key, value: r.value }));
    note("settings", rows.length, await upsertRows("settings", mapped, "key"));
  }

  // ---- claim_defense_packages (conflict on id) ----
  {
    const rows = selectAll("claim_defense_packages");
    const mapped = rows.map((r) => ({
      id: r.id,
      claim_id: r.claim_id ?? null,
      status: r.status,
      qc_passed: !!r.qc_passed,
      created_by: r.created_by ?? null,
      created_at: Number(r.created_at),
      executive_summary: r.executive_summary ?? null,
      dispute_matrix_json: r.dispute_matrix_json ?? null,
      variance_report_json: r.variance_report_json ?? null,
      qc_audit_json: r.qc_audit_json ?? null,
    }));
    note(
      "claim_defense_packages",
      rows.length,
      await upsertRows("claim_defense_packages", mapped, "id"),
    );
  }

  // ---- claim_defense_documents (+ upload to claim-defense-docs) ----
  {
    const rows = selectAll("claim_defense_documents");
    const mapped: Record<string, any>[] = [];
    for (const r of rows) {
      const displayName = r.filename;
      const key = `${r.package_id}/${r.id}-${sanitizeName(displayName)}`;
      const diskPath =
        r.file_path && path.isAbsolute(r.file_path)
          ? r.file_path
          : path.join(UPLOADS_DIR, "claim_defense", r.package_id, r.filename);
      if (diskPath && fs.existsSync(diskPath)) {
        try {
          const buf = fs.readFileSync(diskPath);
          await uploadToBucket(BUCKETS.defenseDocs, key, buf, r.mime_type || "application/pdf");
          bump("defenseDocs");
        } catch (e: any) {
          failedUploads.push(`defense doc ${r.id}: ${String(e?.message || e)}`);
        }
      } else {
        skippedUploads.push(`defense doc ${r.id} (${diskPath} missing)`);
      }
      mapped.push({
        id: r.id,
        package_id: r.package_id,
        kind: r.kind,
        filename: displayName,
        original_name: r.original_name ?? null,
        mime_type: r.mime_type ?? null,
        file_path: key,
        ocr_text: r.ocr_text ?? null,
        side: r.side ?? null,
        uploaded_at: Number(r.uploaded_at),
        storage_path: key,
      });
    }
    note(
      "claim_defense_documents",
      rows.length,
      await upsertRows("claim_defense_documents", mapped, "id"),
    );
  }

  // ---- claim_defense_outputs (+ upload to claim-defense-outputs) ----
  {
    const rows = selectAll("claim_defense_outputs");
    const mapped: Record<string, any>[] = [];
    for (const r of rows) {
      const key = `${r.package_id}/${r.report_kind}.pdf`;
      const diskPath =
        r.file_path && path.isAbsolute(r.file_path)
          ? r.file_path
          : path.join(UPLOADS_DIR, "claim_defense", r.package_id, "outputs", `${r.report_kind}.pdf`);
      if (diskPath && fs.existsSync(diskPath)) {
        try {
          const buf = fs.readFileSync(diskPath);
          await uploadToBucket(BUCKETS.defenseOutputs, key, buf, "application/pdf");
          bump("defenseOutputs");
        } catch (e: any) {
          failedUploads.push(`defense output ${r.id}: ${String(e?.message || e)}`);
        }
      } else {
        skippedUploads.push(`defense output ${r.id} (${diskPath} missing)`);
      }
      mapped.push({
        id: r.id,
        package_id: r.package_id,
        report_kind: r.report_kind,
        file_path: key,
        created_at: Number(r.created_at),
        storage_path: key,
      });
    }
    note(
      "claim_defense_outputs",
      rows.length,
      await upsertRows("claim_defense_outputs", mapped, "id"),
    );
  }

  sqlite.close();

  // ---- Report ----
  const g = (t: string) => summary[t] || { read: 0, upserted: 0 };
  const photosUp = uploadedOk["photos"] || 0;
  const docsUp = uploadedOk["defenseDocs"] || 0;
  const outsUp = uploadedOk["defenseOutputs"] || 0;
  const photosMissing = g("photos").read - photosUp;

  console.log("\n===== MIGRATION SUMMARY =====");
  console.log(
    `users=${g("users").upserted}, ` +
      `claims=${g("claims").upserted}, ` +
      `photos=${g("photos").upserted} (${photosUp} uploaded, ${photosMissing} skipped-missing), ` +
      `settings=${g("settings").upserted}, ` +
      `packages=${g("claim_defense_packages").upserted}, ` +
      `docs=${g("claim_defense_documents").upserted} (${docsUp} uploaded), ` +
      `outputs=${g("claim_defense_outputs").upserted} (${outsUp} uploaded)`,
  );
  console.log(`\n  sessions upserted=${g("sessions").upserted}`);
  console.log(`  Skipped uploads (missing on disk): ${skippedUploads.length}`);
  skippedUploads.slice(0, 50).forEach((s) => console.log(`    - ${s}`));
  console.log(`  FAILED uploads: ${failedUploads.length}`);
  failedUploads.forEach((s) => console.log(`    - ${s}`));
  console.log("\nDone. Re-running is safe (idempotent).");
  process.exit(0);
}

main().catch((e) => {
  console.error("MIGRATION FAILED:", e);
  process.exit(1);
});
