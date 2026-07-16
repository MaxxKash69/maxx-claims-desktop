// ============================================================================
// Supabase Storage helpers. All buckets are PRIVATE. The server (service_role)
// uploads/downloads on behalf of authenticated users and hands the browser
// short-lived signed URLs. Writes require service_role (RLS on storage.objects
// blocks the anon key), so we always use supabaseAdmin here.
// ============================================================================
import { supabaseAdmin } from "./supabase";

/**
 * Upload a buffer to a private bucket at `key`. Upserts so re-running the data
 * migration or re-generating a report overwrites cleanly. Returns the storage
 * key on success; throws on failure.
 */
export async function uploadFile(
  bucket: string,
  key: string,
  buffer: Buffer,
  mimeType: string,
): Promise<string> {
  const { error } = await supabaseAdmin.storage.from(bucket).upload(key, buffer, {
    contentType: mimeType || "application/octet-stream",
    upsert: true,
  });
  if (error) {
    throw new Error(
      `Supabase Storage upload failed (bucket=${bucket}, key=${key}): ${error.message}`,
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
  const { data, error } = await supabaseAdmin.storage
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
export async function downloadFile(
  bucket: string,
  key: string,
): Promise<Buffer> {
  const { data, error } = await supabaseAdmin.storage.from(bucket).download(key);
  if (error || !data) {
    throw new Error(
      `Supabase Storage download failed (bucket=${bucket}, key=${key}): ${error?.message || "unknown error"}`,
    );
  }
  const arrayBuffer = await data.arrayBuffer();
  return Buffer.from(arrayBuffer);
}

/** Remove one or more objects from a bucket. Best-effort; ignores 404s. */
export async function removeFiles(bucket: string, keys: string[]): Promise<void> {
  if (!keys.length) return;
  await supabaseAdmin.storage.from(bucket).remove(keys);
}
