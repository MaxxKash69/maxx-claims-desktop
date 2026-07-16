// ============================================================================
// Credential bootstrap — SIDE-EFFECT MODULE. Must be the FIRST import in
// server/index.ts, before anything that transitively imports ./supabase.
//
// ES module imports are hoisted and evaluated in source order regardless of
// where other top-level statements appear. supabase.ts throws at module-eval
// time if SUPABASE_SERVICE_ROLE_KEY is unset, so the env-var mapping MUST run in
// a module that is imported before supabase.ts. Putting the mapping inline in
// index.ts does NOT work: `import ... from "./routes"` (which pulls in supabase)
// is hoisted above the inline block and evaluates first.
//
// See server/supabase.ts for the full explanation of how the real service_role
// secret is injected (pass-through vs HTTPS-proxy modes).
// ============================================================================
import "dotenv/config";

{
  const credToken = process.env.CUSTOM_CRED_IUBOARYBYBHSMGGDAWNB_SUPABASE_CO_TOKEN;
  const credUrl = process.env.CUSTOM_CRED_IUBOARYBYBHSMGGDAWNB_SUPABASE_CO_URL;
  // In pass-through/proxy mode this token is a placeholder the platform swaps for
  // the real secret at request time; in a plain deployment it is the real
  // service_role JWT. Either way supabase.ts reads it from SUPABASE_SERVICE_ROLE_KEY.
  if (credToken && !process.env.SUPABASE_SERVICE_ROLE_KEY) {
    process.env.SUPABASE_SERVICE_ROLE_KEY = credToken;
  }
  if (credUrl && !process.env.SUPABASE_PASSTHROUGH_URL) {
    process.env.SUPABASE_PASSTHROUGH_URL = credUrl;
  }
}

// Fail fast with a clear message if a required Supabase env var is missing,
// before any Supabase client is constructed. SUPABASE_SERVICE_ROLE_KEY is
// OPTIONAL \u2014 supabase.ts falls back to the anon key when it isn't set
// (safe while RLS is off on public.* tables).
for (const key of ["SUPABASE_URL", "SUPABASE_ANON_KEY"]) {
  if (!process.env[key]) {
    throw new Error(
      `Missing required env var ${key}. SUPABASE_URL and SUPABASE_ANON_KEY come ` +
        `from .env. SUPABASE_SERVICE_ROLE_KEY is optional \u2014 when unset the ` +
        `server uses the anon key (works while RLS is disabled on public.*).`,
    );
  }
}
