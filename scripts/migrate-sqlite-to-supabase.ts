/**
 * One-shot, idempotent migration from the legacy SQLite database (data.db) and
 * on-disk uploads (server/uploads/) to Supabase Postgres + Supabase Storage.
 *
 * Usage:
 *   tsx scripts/migrate-sqlite-to-supabase.ts
 *
 * Requires in .env:
 *   DATABASE_URL              Session-Pooler Postgres URL (IPv4)
 *   SUPABASE_URL              https://<ref>.supabase.co
 *   SUPABASE_SERVICE_ROLE_KEY (preferred) or SUPABASE_ANON_KEY  — needed to write to Storage
 *
 * Idempotent: all row inserts use .onConflictDoNothing() on the primary key, and
 * file uploads use upsert. Re-running will not duplicate rows or corrupt data.
 * Files that no longer exist on disk are reported as skipped (not fatal).
 */
import "dotenv/config";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
const __dirname = path.dirname(fileURLToPath(import.meta.url));
import Database from "better-sqlite3";
import { db } from "../server/storage";
import { BUCKETS, uploadToBucket } from "../server/supabase";
import {
  users,
  sessions,
  claims,
  photos,
  settings,
  claimDefensePackages,
  claimDefenseDocuments,
  claimDefenseOutputs,
} from "../shared/schema";

const ROOT = path.resolve(__dirname, "..");
const SQLITE_PATH = path.join(ROOT, "data.db");
const UPLOADS_DIR = path.join(ROOT, "server", "uploads");

function sanitizeName(name: string): string {
  return (name || "file").replace(/[^a-zA-Z0-9._-]+/g, "_").slice(0, 120) || "file";
}

type Counts = { read: number; inserted: number };
const summary: Record<string, Counts> = {};
const failedUploads: string[] = [];
const skippedUploads: string[] = [];

function note(table: string, read: number, inserted: number) {
  summary[table] = { read, inserted };
}

async function main() {
  if (!fs.existsSync(SQLITE_PATH)) {
    throw new Error(`SQLite database not found at ${SQLITE_PATH} — nothing to migrate.`);
  }
  if (!process.env.DATABASE_URL) {
    throw new Error("DATABASE_URL is not set. Provide the Supabase Session-Pooler URL before migrating.");
  }
  const sqlite = new Database(SQLITE_PATH, { readonly: true });

  // ---- users ----
  {
    const rows = sqlite.prepare("SELECT * FROM users").all() as any[];
    let inserted = 0;
    for (const r of rows) {
      const res = await db.insert(users).values({
        id: r.id,
        email: r.email,
        passwordHash: r.password_hash,
        name: r.name,
        role: r.role,
        createdAt: Number(r.created_at),
      }).onConflictDoNothing().returning({ id: users.id });
      inserted += res.length;
    }
    note("users", rows.length, inserted);
  }

  // ---- sessions ----
  {
    const rows = sqlite.prepare("SELECT * FROM sessions").all() as any[];
    let inserted = 0;
    for (const r of rows) {
      const res = await db.insert(sessions).values({
        id: r.id,
        userId: r.user_id,
        token: r.token,
        expiresAt: Number(r.expires_at),
      }).onConflictDoNothing().returning({ id: sessions.id });
      inserted += res.length;
    }
    note("sessions", rows.length, inserted);
  }

  // ---- claims ----
  {
    const rows = sqlite.prepare("SELECT * FROM claims").all() as any[];
    let inserted = 0;
    for (const r of rows) {
      const res = await db.insert(claims).values({
        id: r.id,
        insuredName: r.insured_name,
        carrier: r.carrier,
        claimNumber: r.claim_number ?? null,
        policyNumber: r.policy_number ?? null,
        adjusterName: r.adjuster_name ?? null,
        adjusterEmail: r.adjuster_email ?? null,
        adjusterPhone: r.adjuster_phone ?? null,
        propertyAddress: r.property_address,
        propertyCity: r.property_city ?? null,
        propertyState: r.property_state ?? null,
        propertyZip: r.property_zip ?? null,
        latitude: r.latitude ?? null,
        longitude: r.longitude ?? null,
        dateOfLoss: r.date_of_loss ?? null,
        typeOfLoss: r.type_of_loss ?? null,
        carrierRcv: r.carrier_rcv ?? null,
        carrierAcv: r.carrier_acv ?? null,
        deductible: r.deductible ?? null,
        netClaim: r.net_claim ?? null,
        revisedRcv: r.revised_rcv ?? null,
        additionalRecovery: r.additional_recovery ?? null,
        status: r.status,
        adjusterReportPath: r.adjuster_report_path ?? null,
        supplementPdfPath: r.supplement_pdf_path ?? null,
        createdBy: r.created_by ?? null,
        createdAt: Number(r.created_at),
        updatedAt: Number(r.updated_at),
        notes: r.notes ?? null,
      }).onConflictDoNothing().returning({ id: claims.id });
      inserted += res.length;
    }
    note("claims", rows.length, inserted);
  }

  // ---- photos (+ file upload to claim-photos) ----
  {
    const rows = sqlite.prepare("SELECT * FROM photos").all() as any[];
    let inserted = 0;
    for (const r of rows) {
      // Old on-disk photos lived at server/uploads/photos/<filename>. Compute the
      // new storage key and upload the file if it still exists.
      let storagePath: string | null = null;
      const displayName = r.filename;
      const diskPath = path.join(UPLOADS_DIR, "photos", r.filename);
      const key = `${r.claim_id}/${r.id}-${sanitizeName(displayName)}`;
      if (fs.existsSync(diskPath)) {
        try {
          const buf = fs.readFileSync(diskPath);
          const mime = displayName.toLowerCase().endsWith(".png") ? "image/png" : "image/jpeg";
          await uploadToBucket(BUCKETS.photos, key, buf, mime);
          storagePath = key;
        } catch (e: any) {
          failedUploads.push(`photo ${r.id}: ${String(e?.message || e)}`);
        }
      } else {
        skippedUploads.push(`photo ${r.id} (${diskPath} missing)`);
        storagePath = key; // preserve intended key even if the file is gone
      }
      const res = await db.insert(photos).values({
        id: r.id,
        claimId: r.claim_id,
        filename: displayName,
        originalName: r.original_name ?? null,
        caption: r.caption ?? null,
        category: r.category ?? null,
        takenAt: r.taken_at != null ? Number(r.taken_at) : null,
        uploadedBy: r.uploaded_by ?? null,
        uploadedAt: Number(r.uploaded_at),
        latitude: r.latitude ?? null,
        longitude: r.longitude ?? null,
        storagePath,
      }).onConflictDoNothing().returning({ id: photos.id });
      inserted += res.length;
    }
    note("photos", rows.length, inserted);
  }

  // ---- settings ----
  {
    const rows = sqlite.prepare("SELECT * FROM settings").all() as any[];
    let inserted = 0;
    for (const r of rows) {
      const res = await db.insert(settings).values({
        key: r.key,
        value: r.value,
      }).onConflictDoNothing().returning({ key: settings.key });
      inserted += res.length;
    }
    note("settings", rows.length, inserted);
  }

  // ---- claim_defense_packages ----
  {
    const rows = sqlite.prepare("SELECT * FROM claim_defense_packages").all() as any[];
    let inserted = 0;
    for (const r of rows) {
      const res = await db.insert(claimDefensePackages).values({
        id: r.id,
        claimId: r.claim_id ?? null,
        status: r.status,
        qcPassed: !!r.qc_passed,
        createdBy: r.created_by ?? null,
        createdAt: Number(r.created_at),
        executiveSummary: r.executive_summary ?? null,
        disputeMatrixJson: r.dispute_matrix_json ?? null,
        varianceReportJson: r.variance_report_json ?? null,
        qcAuditJson: r.qc_audit_json ?? null,
      }).onConflictDoNothing().returning({ id: claimDefensePackages.id });
      inserted += res.length;
    }
    note("claim_defense_packages", rows.length, inserted);
  }

  // ---- claim_defense_documents (+ upload to claim-defense-docs) ----
  {
    const rows = sqlite.prepare("SELECT * FROM claim_defense_documents").all() as any[];
    let inserted = 0;
    for (const r of rows) {
      const displayName = r.filename;
      const key = `${r.package_id}/${r.id}-${sanitizeName(displayName)}`;
      let storagePath: string | null = key;
      // Old file_path is an absolute disk path; upload the file if present.
      const diskPath = r.file_path && path.isAbsolute(r.file_path)
        ? r.file_path
        : path.join(UPLOADS_DIR, "claim_defense", r.package_id, r.filename);
      if (diskPath && fs.existsSync(diskPath)) {
        try {
          const buf = fs.readFileSync(diskPath);
          await uploadToBucket(BUCKETS.defenseDocs, key, buf, r.mime_type || "application/pdf");
        } catch (e: any) {
          failedUploads.push(`defense doc ${r.id}: ${String(e?.message || e)}`);
        }
      } else {
        skippedUploads.push(`defense doc ${r.id} (${diskPath} missing)`);
      }
      const res = await db.insert(claimDefenseDocuments).values({
        id: r.id,
        packageId: r.package_id,
        kind: r.kind,
        filename: displayName,
        originalName: r.original_name ?? null,
        mimeType: r.mime_type ?? null,
        filePath: key, // legacy column now holds the storage key
        ocrText: r.ocr_text ?? null,
        side: r.side ?? null,
        uploadedAt: Number(r.uploaded_at),
        storagePath,
      }).onConflictDoNothing().returning({ id: claimDefenseDocuments.id });
      inserted += res.length;
    }
    note("claim_defense_documents", rows.length, inserted);
  }

  // ---- claim_defense_outputs (+ upload to claim-defense-outputs) ----
  {
    const rows = sqlite.prepare("SELECT * FROM claim_defense_outputs").all() as any[];
    let inserted = 0;
    for (const r of rows) {
      const key = `${r.package_id}/${r.report_kind}.pdf`;
      let storagePath: string | null = key;
      const diskPath = r.file_path && path.isAbsolute(r.file_path)
        ? r.file_path
        : path.join(UPLOADS_DIR, "claim_defense", r.package_id, "outputs", `${r.report_kind}.pdf`);
      if (diskPath && fs.existsSync(diskPath)) {
        try {
          const buf = fs.readFileSync(diskPath);
          await uploadToBucket(BUCKETS.defenseOutputs, key, buf, "application/pdf");
        } catch (e: any) {
          failedUploads.push(`defense output ${r.id}: ${String(e?.message || e)}`);
        }
      } else {
        skippedUploads.push(`defense output ${r.id} (${diskPath} missing)`);
      }
      const res = await db.insert(claimDefenseOutputs).values({
        id: r.id,
        packageId: r.package_id,
        reportKind: r.report_kind,
        filePath: key,
        createdAt: Number(r.created_at),
        storagePath,
      }).onConflictDoNothing().returning({ id: claimDefenseOutputs.id });
      inserted += res.length;
    }
    note("claim_defense_outputs", rows.length, inserted);
  }

  sqlite.close();

  // ---- Report ----
  console.log("\n===== MIGRATION SUMMARY =====");
  for (const [table, c] of Object.entries(summary)) {
    console.log(`  ${table.padEnd(28)} read=${c.read}  inserted=${c.inserted}  (skipped-existing=${c.read - c.inserted})`);
  }
  console.log(`\n  Files uploaded OK / attempted: see per-table counts above.`);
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
