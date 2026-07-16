import "./_bootstrap-cred";
import fs from "node:fs";
import path from "node:path";
import Database from "better-sqlite3";
import { supabaseAdmin, BUCKETS, uploadToBucket } from "../server/supabase";

const SQLITE_PATH = path.resolve(process.cwd(), "data.db");
const UPLOADS_ROOT = path.resolve(process.cwd(), "server/uploads");

async function main() {
  const sqlite = new Database(SQLITE_PATH, { readonly: true });
  const outputs = sqlite.prepare(
    "SELECT id, package_id, report_kind, file_path FROM claim_defense_outputs",
  ).all() as any[];

  // For each row, check whether the file exists in Storage; if not, upload.
  let uploaded = 0;
  let failed = 0;
  for (const row of outputs) {
    const key = `${row.package_id}/${row.report_kind}.pdf`;
    // Test whether object exists via signed URL (returns 404 if missing)
    const { data: exists } = await supabaseAdmin.storage
      .from(BUCKETS.defenseOutputs)
      .createSignedUrl(key, 60);
    if (exists) {
      // signed URL created OK, but that doesn't guarantee object exists.
      // Try HEAD via list().
      const parts = key.split("/");
      const folder = parts.slice(0, -1).join("/");
      const name = parts[parts.length - 1];
      const { data: listing } = await supabaseAdmin.storage
        .from(BUCKETS.defenseOutputs)
        .list(folder, { limit: 100 });
      if (listing && listing.some((o) => o.name === name)) {
        // already uploaded — skip
        continue;
      }
    }
    // Not present, try upload
    const abs = path.isAbsolute(row.file_path) ? row.file_path : path.join(UPLOADS_ROOT, row.file_path);
    if (!fs.existsSync(abs)) {
      console.log(`SKIP ${row.id}: source missing at ${abs}`);
      failed++;
      continue;
    }
    const buf = fs.readFileSync(abs);
    // retry up to 3 times
    let ok = false;
    for (let attempt = 1; attempt <= 3; attempt++) {
      try {
        await uploadToBucket(BUCKETS.defenseOutputs, key, buf, "application/pdf");
        ok = true;
        break;
      } catch (e: any) {
        console.log(`retry ${attempt} for ${row.id}: ${e.message}`);
        await new Promise((r) => setTimeout(r, 2000 * attempt));
      }
    }
    if (ok) {
      uploaded++;
      // Ensure Supabase row has storage_path set
      await supabaseAdmin.from("claim_defense_outputs").update({ storage_path: key }).eq("id", row.id);
    } else {
      failed++;
      console.log(`FAILED ${row.id} at ${key}`);
    }
  }
  console.log(`\nRESULT: uploaded=${uploaded}, failed=${failed}`);
}

main().catch((e) => {
  console.error("script error:", e.message);
  process.exit(1);
});
