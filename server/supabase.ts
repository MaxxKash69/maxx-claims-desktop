// ============================================================================
// Shared server-side Supabase client + Storage helpers.
//
// Buckets are PRIVATE. The server is a trusted actor, so it uploads/downloads
// on behalf of authenticated users and hands the browser short-lived signed
// URLs. RLS is currently OFF on the public tables, but `storage.objects` DOES
// enforce RLS by default — the anon/publishable key therefore CANNOT write to a
// bucket. For that reason we prefer the SERVICE ROLE key when it is present and
// only fall back to the anon key (which is enough for read/signed-url in some
// configurations). Set SUPABASE_SERVICE_ROLE_KEY in the environment to enable
// server-side writes.
// ============================================================================
import { createClient, type SupabaseClient } from "@supabase/supabase-js";
import WebSocket from "ws";

// supabase-js v2 eagerly constructs a RealtimeClient inside createClient(), which
// requires a global WebSocket constructor. Node < 22 has none, so createClient()
// throws before we can use Storage/Postgres. We never use realtime (Storage is
// HTTP-only and Postgres goes through postgres-js), but we must still hand the
// client a WebSocket ctor so construction succeeds. Provide the `ws` polyfill.
if (typeof (globalThis as any).WebSocket === "undefined") {
  (globalThis as any).WebSocket = WebSocket as unknown as typeof globalThis.WebSocket;
}

const SUPABASE_URL = process.env.SUPABASE_URL;
// Prefer the service_role key for server-side writes to private buckets (RLS on
// storage.objects blocks the anon key). Fall back to the anon/publishable key.
const SUPABASE_KEY =
  process.env.SUPABASE_SERVICE_ROLE_KEY || process.env.SUPABASE_ANON_KEY;

if (!SUPABASE_URL) {
  throw new Error(
    "SUPABASE_URL is not set. Add it to .env (see .env for the project URL).",
  );
}
if (!SUPABASE_KEY) {
  throw new Error(
    "No Supabase key found. Set SUPABASE_SERVICE_ROLE_KEY (preferred, required " +
      "for writing to private Storage buckets) or SUPABASE_ANON_KEY in .env.",
  );
}

export const usingServiceRole = !!process.env.SUPABASE_SERVICE_ROLE_KEY;

export const supabase: SupabaseClient = createClient(SUPABASE_URL, SUPABASE_KEY, {
  auth: { persistSession: false, autoRefreshToken: false },
  // We never open a realtime channel, but supabase-js still needs a WS ctor at
  // construction time on Node < 22. Pass `ws` explicitly so it never falls back
  // to (missing) native WebSocket.
  realtime: { transport: WebSocket as any },
});

// Bucket names (all private).
export const BUCKETS = {
  photos: "claim-photos",
  defenseDocs: "claim-defense-docs",
  defenseOutputs: "claim-defense-outputs",
  supplements: "claim-supplements",
} as const;

/**
 * Upload a buffer to a private bucket at `key`. Upserts so re-running the data
 * migration or re-generating a report overwrites cleanly. Returns the storage
 * key on success; throws on failure.
 */
export async function uploadToBucket(
  bucket: string,
  key: string,
  buffer: Buffer,
  mimeType: string,
): Promise<string> {
  const { error } = await supabase.storage.from(bucket).upload(key, buffer, {
    contentType: mimeType || "application/octet-stream",
    upsert: true,
  });
  if (error) {
    throw new Error(
      `Supabase Storage upload failed (bucket=${bucket}, key=${key}): ${error.message}` +
        (usingServiceRole
          ? ""
          : " — the anon key cannot write to private buckets; set SUPABASE_SERVICE_ROLE_KEY."),
    );
  }
  return key;
}

/** Create a short-lived signed URL for a private object. */
export async function getSignedUrl(
  bucket: string,
  key: string,
  expiresIn = 3600,
): Promise<string> {
  const { data, error } = await supabase.storage
    .from(bucket)
    .createSignedUrl(key, expiresIn);
  if (error || !data?.signedUrl) {
    throw new Error(
      `Supabase Storage signed-url failed (bucket=${bucket}, key=${key}): ${error?.message || "unknown error"}`,
    );
  }
  return data.signedUrl;
}

/** Download a private object as a Buffer (used to stream generated PDFs). */
export async function downloadFromBucket(
  bucket: string,
  key: string,
): Promise<Buffer> {
  const { data, error } = await supabase.storage.from(bucket).download(key);
  if (error || !data) {
    throw new Error(
      `Supabase Storage download failed (bucket=${bucket}, key=${key}): ${error?.message || "unknown error"}`,
    );
  }
  const arrayBuffer = await data.arrayBuffer();
  return Buffer.from(arrayBuffer);
}

/** Remove one or more objects from a bucket. Best-effort; ignores 404s. */
export async function removeFromBucket(
  bucket: string,
  keys: string[],
): Promise<void> {
  if (!keys.length) return;
  await supabase.storage.from(bucket).remove(keys);
}
