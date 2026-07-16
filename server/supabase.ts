// ============================================================================
// Supabase clients (PostgREST + Storage). No Postgres password, no ORM.
//
// We expose TWO clients:
//   • supabasePublic — anon/publishable key. Safe to describe to the browser.
//     Used only for read-only / signed-URL operations that don't need elevated
//     privileges. RLS applies to it.
//   • supabaseAdmin  — service_role privileges. Bypasses RLS. Used for ALL
//     server-side data mutations and Storage writes. The service_role secret is
//     SERVER-ONLY and is never sent to the browser or baked into a client bundle.
//
// Both disable Supabase-managed auth (persistSession/autoRefreshToken = false):
// this app runs its own bearer-token session table and does NOT use Supabase Auth.
//
// ---------------------------------------------------------------------------
// How the service_role secret reaches Supabase (credential injection)
// ---------------------------------------------------------------------------
// The real service_role JWT is NEVER stored in this repo or in .env. The
// platform injects it at request time. supabaseAdmin supports three modes,
// chosen automatically at construction:
//
//   1. PASS-THROUGH (start_server / website backends): SUPABASE_PASSTHROUGH_URL
//      is set to an agent pass-through base URL and SUPABASE_SERVICE_ROLE_KEY
//      holds a placeholder token. supabaseAdmin points at <PASSTHROUGH_URL>
//      (which forwards /rest/v1, /storage/v1, … to the real project) and sends:
//         apikey:        <anon key>       (satisfies the Supabase gateway; public)
//         Authorization: Bearer <placeholder>  → SWAPPED by the pass-through for
//                                                 the real service_role secret.
//
//   2. HTTPS PROXY (plain bash with api_credentials): HTTPS_PROXY is set. We
//      point at the real Supabase URL through an undici ProxyAgent; the proxy
//      rewrites the Authorization header in flight to the real secret. apikey is
//      the anon key.
//
//   3. DIRECT (ordinary deployment): no proxy/pass-through. SUPABASE_SERVICE_ROLE_KEY
//      is the real service_role JWT and is used directly.
//
// In every mode supabasePublic uses only the anon key and never sees the secret.
// ============================================================================
import { createClient, type SupabaseClient } from "@supabase/supabase-js";
import WebSocket from "ws";
import { ProxyAgent } from "undici";

// supabase-js v2 eagerly constructs a RealtimeClient inside createClient(), which
// requires a global WebSocket constructor. Node < 22 has none, so createClient()
// throws before we can use Storage/PostgREST. We never open a realtime channel,
// but we must still hand the client a WebSocket ctor so construction succeeds.
if (typeof (globalThis as any).WebSocket === "undefined") {
  (globalThis as any).WebSocket = WebSocket as unknown as typeof globalThis.WebSocket;
}

const SUPABASE_URL = process.env.SUPABASE_URL;
const SUPABASE_ANON_KEY = process.env.SUPABASE_ANON_KEY;
const SUPABASE_SERVICE_ROLE_KEY = process.env.SUPABASE_SERVICE_ROLE_KEY;
const PASSTHROUGH_URL = process.env.SUPABASE_PASSTHROUGH_URL;
const HTTPS_PROXY = process.env.HTTPS_PROXY || process.env.https_proxy;

if (!SUPABASE_URL) {
  throw new Error(
    "SUPABASE_URL is not set. Add it to .env (the project URL, e.g. " +
      "https://<ref>.supabase.co).",
  );
}
if (!SUPABASE_ANON_KEY) {
  throw new Error(
    "SUPABASE_ANON_KEY is not set. Add the publishable/anon key to .env.",
  );
}
// SUPABASE_SERVICE_ROLE_KEY is OPTIONAL when RLS is disabled on the app tables.
// If missing, we fall back to using the anon/publishable key server-side, which
// is fine as long as RLS remains off on public.* tables. Log a warning so this
// is visible.
if (!SUPABASE_SERVICE_ROLE_KEY) {
  // eslint-disable-next-line no-console
  console.warn(
    "[supabase] SUPABASE_SERVICE_ROLE_KEY not set \u2014 falling back to anon key for " +
      "server-side operations. This assumes RLS is disabled on public.* tables.",
  );
}

type AdminMode = "passthrough" | "proxy" | "direct" | "direct-anon";
const ADMIN_MODE: AdminMode = SUPABASE_SERVICE_ROLE_KEY
  ? PASSTHROUGH_URL
    ? "passthrough"
    : HTTPS_PROXY
      ? "proxy"
      : "direct"
  : "direct-anon";

// Build the (url, clientKey, options) tuple for supabaseAdmin per mode.
// createClient(url, key) sets BOTH `apikey: key` and `Authorization: Bearer key`.
let adminUrl: string;
let adminClientKey: string;
let adminOptsExtra: Record<string, any> = {};

if (ADMIN_MODE === "passthrough") {
  // Talk to the pass-through base URL. Authorization carries the placeholder
  // (client key), which the pass-through swaps for the real secret. Override the
  // apikey header to the anon key so the Supabase gateway accepts the request.
  adminUrl = (PASSTHROUGH_URL as string).replace(/\/$/, "");
  adminClientKey = SUPABASE_SERVICE_ROLE_KEY; // placeholder → Authorization: Bearer
  adminOptsExtra = { global: { headers: { apikey: SUPABASE_ANON_KEY } } };
} else if (ADMIN_MODE === "proxy") {
  // Real Supabase URL through an undici ProxyAgent. The proxy rewrites the
  // Authorization header to the real secret. Node's global fetch ignores
  // HTTPS_PROXY, so bind fetch to a ProxyAgent explicitly. apikey = anon.
  adminUrl = SUPABASE_URL;
  adminClientKey = SUPABASE_ANON_KEY;
  const dispatcher = new ProxyAgent(HTTPS_PROXY as string);
  const proxyFetch: typeof fetch = (input: any, init: any = {}) =>
    fetch(input, { ...init, dispatcher } as any);
  adminOptsExtra = { global: { fetch: proxyFetch } };
} else if (ADMIN_MODE === "direct") {
  // Ordinary deployment: the service_role JWT is real; use it directly.
  adminUrl = SUPABASE_URL;
  adminClientKey = SUPABASE_SERVICE_ROLE_KEY as string;
} else {
  // direct-anon: no service_role available; use the anon/publishable key.
  // Requires RLS to be OFF on public.* tables (or permissive policies).
  adminUrl = SUPABASE_URL;
  adminClientKey = SUPABASE_ANON_KEY;
}

const baseOpts = {
  auth: { persistSession: false, autoRefreshToken: false },
  // Never open a realtime channel, but supabase-js still needs a WS ctor at
  // construction time on Node < 22. Pass `ws` explicitly.
  realtime: { transport: WebSocket as any },
};

function mergeOpts(extra: Record<string, any>) {
  const merged: any = { ...baseOpts };
  if (extra.global) merged.global = { ...(merged.global || {}), ...extra.global };
  return merged;
}

/** anon key — RLS applies. Public reads / signed URLs only. */
export const supabasePublic: SupabaseClient = createClient(
  SUPABASE_URL,
  SUPABASE_ANON_KEY,
  baseOpts,
);

/**
 * service_role privileges — bypasses RLS. Server-side mutations + Storage writes.
 * The real secret is injected by the platform (see file header); it is never
 * present in this module's source or in the client bundle.
 */
export const supabaseAdmin: SupabaseClient = createClient(
  adminUrl,
  adminClientKey,
  mergeOpts(adminOptsExtra),
);

// One-line startup breadcrumb (no secrets): which injection mode is active.
// eslint-disable-next-line no-console
console.log(`[supabase] admin client mode=${ADMIN_MODE}`);

// Bucket names (all private).
export const BUCKETS = {
  photos: "claim-photos",
  defenseDocs: "claim-defense-docs",
  defenseOutputs: "claim-defense-outputs",
  supplements: "claim-supplements",
} as const;

// ----------------------------------------------------------------------------
// Backwards-compatible Storage helper re-exports. The concrete implementations
// live in server/storage-files.ts; re-exporting here keeps existing imports in
// routes.ts / claim_defense.ts stable.
// ----------------------------------------------------------------------------
export {
  uploadFile,
  uploadFile as uploadToBucket,
  getSignedUrl,
  downloadFile as downloadFromBucket,
  removeFiles as removeFromBucket,
} from "./storage-files";
