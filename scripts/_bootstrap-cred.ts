// Side-effect module: map the platform credential env vars onto the plain env
// vars the Supabase client reads. Must be imported BEFORE any module that
// constructs the Supabase client (e.g. ../server/supabase). ESM hoists imports,
// so putting this mapping in its own module and importing it first guarantees it
// runs before supabase.ts validates SUPABASE_SERVICE_ROLE_KEY.
//
// Mirrors the bootstrap block in server/index.ts (see there for the full
// explanation of pass-through vs HTTPS-proxy credential injection).
import "dotenv/config";

const credToken = process.env.CUSTOM_CRED_IUBOARYBYBHSMGGDAWNB_SUPABASE_CO_TOKEN;
const credUrl = process.env.CUSTOM_CRED_IUBOARYBYBHSMGGDAWNB_SUPABASE_CO_URL;
if (credToken && !process.env.SUPABASE_SERVICE_ROLE_KEY) {
  process.env.SUPABASE_SERVICE_ROLE_KEY = credToken;
}
if (credUrl && !process.env.SUPABASE_PASSTHROUGH_URL) {
  process.env.SUPABASE_PASSTHROUGH_URL = credUrl;
}
