import "./_bootstrap-cred";
import { supabaseAdmin, BUCKETS } from "../server/supabase";

async function main() {
  console.log("PROXY:", !!process.env.HTTPS_PROXY);
  // 1. Read via PostgREST (service_role, bypasses RLS)
  const { data: users, error: uErr } = await supabaseAdmin
    .from("users")
    .select("id,email")
    .limit(3);
  console.log("users read:", uErr ? `ERROR ${uErr.message}` : `${users?.length} rows`, users?.map((u:any)=>u.email));

  // 2. Storage list
  const { data: buckets, error: bErr } = await supabaseAdmin.storage.listBuckets();
  console.log("buckets:", bErr ? `ERROR ${bErr.message}` : buckets?.map((b:any)=>b.name));

  // 3. Storage write test (tiny object) + list
  const testKey = `__smoke__/ping-${Date.now()}.txt`;
  const { error: upErr } = await supabaseAdmin.storage
    .from(BUCKETS.photos)
    .upload(testKey, Buffer.from("ping"), { contentType: "text/plain", upsert: true });
  console.log("storage upload:", upErr ? `ERROR ${upErr.message}` : "OK");
  const { data: listed, error: lErr } = await supabaseAdmin.storage
    .from(BUCKETS.photos)
    .list("__smoke__");
  console.log("storage list __smoke__:", lErr ? `ERROR ${lErr.message}` : listed?.map((f:any)=>f.name));
  // cleanup
  await supabaseAdmin.storage.from(BUCKETS.photos).remove([testKey]);
  console.log("SMOKE_DONE");
}
main().catch((e) => { console.error("SMOKE FAILED:", e); process.exit(1); });
