import "./_bootstrap-cred";
import path from "node:path";
import { fileURLToPath } from "node:url";
const __dirname = path.dirname(fileURLToPath(import.meta.url));
import Database from "better-sqlite3";
import { supabaseAdmin } from "../server/supabase";

async function main() {
  const db = new Database(path.resolve(__dirname, "..", "data.db"), { readonly: true });
  const rows = db.prepare("select * from claim_defense_outputs").all() as any[];
  console.log("rows:", rows.length);
  const mapped = rows.map((r) => ({
    id: r.id,
    package_id: r.package_id,
    report_kind: r.report_kind,
    file_path: `${r.package_id}/${r.report_kind}.pdf`,
    created_at: Number(r.created_at),
    storage_path: `${r.package_id}/${r.report_kind}.pdf`,
  }));

  // Try one row first to get a clear error
  const one = await supabaseAdmin.from("claim_defense_outputs").upsert([mapped[0]], { onConflict: "id" });
  console.log("single upsert:", JSON.stringify({ error: one.error, status: one.status, statusText: one.statusText }));

  // Try in chunks of 10
  for (let i = 0; i < mapped.length; i += 10) {
    const chunk = mapped.slice(i, i + 10);
    const res = await supabaseAdmin.from("claim_defense_outputs").upsert(chunk, { onConflict: "id" });
    console.log(`chunk ${i}-${i + chunk.length}:`, res.error ? `ERR status=${res.status} msg=${res.error.message} details=${res.error.details}` : "OK");
  }
  const { count } = await supabaseAdmin.from("claim_defense_outputs").select("*", { count: "exact", head: true });
  console.log("final count:", count);
  console.log("DEBUG_DONE");
}
main().catch((e) => { console.error("DEBUG FAILED:", e?.message || e); process.exit(1); });
