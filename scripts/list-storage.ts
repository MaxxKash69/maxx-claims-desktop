import "./_bootstrap-cred";
import { supabaseAdmin } from "../server/supabase";

async function listAll(bucket: string, prefix = "", indent = "") {
  const { data, error } = await supabaseAdmin.storage.from(bucket).list(prefix, { limit: 1000 });
  if (error) {
    console.log(`${indent}${bucket}/${prefix} ERROR ${error.message}`);
    return 0;
  }
  let count = 0;
  for (const item of data || []) {
    if (item.id === null) {
      // folder
      const sub = await listAll(bucket, prefix ? `${prefix}/${item.name}` : item.name, indent + "  ");
      count += sub;
    } else {
      count += 1;
    }
  }
  return count;
}

(async () => {
  for (const b of ["claim-photos", "claim-defense-docs", "claim-defense-outputs", "claim-supplements"]) {
    const n = await listAll(b);
    console.log(`${b}: ${n} files`);
  }
  // Cross-check DB rows vs uploaded files
  for (const [table, col] of [["photos", "storage_path"], ["claim_defense_documents", "storage_path"], ["claim_defense_outputs", "storage_path"]] as const) {
    const { data, error } = await supabaseAdmin.from(table).select("id, storage_path");
    if (error) { console.log(`${table}: ERR ${error.message}`); continue; }
    const total = data.length;
    const missing = data.filter((r: any) => !r.storage_path).length;
    console.log(`${table}: rows=${total}, missing storage_path=${missing}`);
  }
})();
