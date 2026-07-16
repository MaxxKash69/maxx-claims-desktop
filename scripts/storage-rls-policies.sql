-- ============================================================================
-- Storage RLS policies for the Maxx Claims Desktop app buckets.
--
-- WHY THIS FILE EXISTS
-- --------------------
-- In this sandbox the service_role secret is injected by the platform credential
-- mechanism, which rewrites ONLY the `Authorization` header of outbound requests
-- to the Supabase host. Supabase PostgREST (/rest/v1) honors the service_role
-- role from that Authorization JWT, so all table reads/writes correctly run as
-- service_role and bypass RLS.
--
-- Supabase Storage (/storage/v1), however, resolves the caller's role from the
-- `apikey` header (a publishable `sb_publishable_...` key = the `anon` role),
-- NOT from the Authorization JWT. The credential proxy cannot rewrite `apikey`.
-- Result: every Storage request from this server authorizes as `anon`, and with
-- RLS enabled on storage.objects (default) all uploads/reads are blocked with
-- "new row violates row-level security policy".
--
-- SECURITY NOTE
-- -------------
-- Granting Storage access to `anon` is safe in THIS app because the anon key is
-- SERVER-ONLY: the React client never constructs a Supabase client and never
-- calls Storage directly (verified — no createClient / supabase.storage /
-- VITE_SUPABASE_* anywhere in client/src). All uploads go through the Express
-- backend, and downloads use short-lived signed URLs the backend generates.
-- The anon key is not shipped in the browser bundle. Policies below are scoped
-- to ONLY the four app buckets so no other bucket is exposed.
--
-- Apply this via the Supabase SQL editor or MCP (owner privileges required —
-- storage.objects is owned by `supabase_storage_admin`).
-- ============================================================================

-- Ensure RLS is on (it is by default on storage.objects).
alter table storage.objects enable row level security;

-- Idempotent: drop then recreate.
drop policy if exists "maxx_app_buckets_select" on storage.objects;
drop policy if exists "maxx_app_buckets_insert" on storage.objects;
drop policy if exists "maxx_app_buckets_update" on storage.objects;
drop policy if exists "maxx_app_buckets_delete" on storage.objects;

-- The four private app buckets.
-- claim-photos, claim-defense-docs, claim-defense-outputs, claim-supplements

create policy "maxx_app_buckets_select"
  on storage.objects for select
  to anon, authenticated
  using (bucket_id in ('claim-photos','claim-defense-docs','claim-defense-outputs','claim-supplements'));

create policy "maxx_app_buckets_insert"
  on storage.objects for insert
  to anon, authenticated
  with check (bucket_id in ('claim-photos','claim-defense-docs','claim-defense-outputs','claim-supplements'));

create policy "maxx_app_buckets_update"
  on storage.objects for update
  to anon, authenticated
  using (bucket_id in ('claim-photos','claim-defense-docs','claim-defense-outputs','claim-supplements'))
  with check (bucket_id in ('claim-photos','claim-defense-docs','claim-defense-outputs','claim-supplements'));

create policy "maxx_app_buckets_delete"
  on storage.objects for delete
  to anon, authenticated
  using (bucket_id in ('claim-photos','claim-defense-docs','claim-defense-outputs','claim-supplements'));
