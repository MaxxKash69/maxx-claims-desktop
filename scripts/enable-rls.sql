-- ============================================================================
-- Enable Row Level Security on all 8 application tables, with NO policies.
--
-- The server talks to Supabase with the service_role key, which BYPASSES RLS
-- entirely, so enabling RLS with zero policies has no effect on the server.
-- What it DOES do: it locks the anon/publishable key out of direct table access
-- completely (no policy => no rows readable/writable via PostgREST for anon).
-- This is the desired posture: the publishable key is safe to ship to the
-- browser, and it cannot read or write these tables directly.
--
-- Apply this manually via the Supabase MCP / SQL editor AFTER the code lands.
-- Do NOT run it from application code.
-- ============================================================================

ALTER TABLE public.users                    ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.sessions                 ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.claims                   ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.photos                   ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.settings                 ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.claim_defense_packages   ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.claim_defense_documents  ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.claim_defense_outputs    ENABLE ROW LEVEL SECURITY;

-- (Intentionally no CREATE POLICY statements. Zero policies + RLS enabled =
--  anon key is fully locked out; service_role bypasses RLS and is unaffected.)
--
-- Optional hardening — also forces RLS for the table owner (does NOT affect
-- service_role, which uses BYPASSRLS). Uncomment if desired:
-- ALTER TABLE public.users                    FORCE ROW LEVEL SECURITY;
-- ALTER TABLE public.sessions                 FORCE ROW LEVEL SECURITY;
-- ALTER TABLE public.claims                   FORCE ROW LEVEL SECURITY;
-- ALTER TABLE public.photos                   FORCE ROW LEVEL SECURITY;
-- ALTER TABLE public.settings                 FORCE ROW LEVEL SECURITY;
-- ALTER TABLE public.claim_defense_packages   FORCE ROW LEVEL SECURITY;
-- ALTER TABLE public.claim_defense_documents  FORCE ROW LEVEL SECURITY;
-- ALTER TABLE public.claim_defense_outputs    FORCE ROW LEVEL SECURITY;
