# Pre-Publish Security Review — MAXX Claims Desktop

Project: `/home/user/workspace/maxx-claims-desktop`
Context: Multi-user insurance claims management app for Maxx Roofing & Construction LLC (Express + Vite + React + Drizzle/SQLite). Bearer-token auth, employee-only login, business-critical claims/photo/denial-letter data, no runtime LLM calls.

## Security Review Results

### BLOCK (must fix before publishing)

- **Hardcoded fallback owner password shipped in source and compiled server bundle** — `server/routes.ts:141` (compiled into `dist/index.cjs`) — The `seedInitialOwner()` function fell back to a fixed, known password (`MaxxKash82!`) and fixed email (`drjaredshelton@icloud.com`) whenever the `INITIAL_OWNER_PASSWORD` env var wasn't set. Since this seeds the **owner** role (full admin: user management, all claims, settings, MapTiler key), and the value was baked into the published server bundle, anyone with the source or bundle could log in as owner on any fresh deployment that didn't set the env var. **Fixed:** replaced the static fallback with a randomly generated 16-character one-time password (via `randomUUID()`), printed once to the server console log on first boot so the deploying owner can retrieve and change it immediately. Rebuilt `dist/index.cjs` to include the fix — confirmed the string `MaxxKash82!` no longer appears anywhere in source or the compiled bundle. **Remaining user action:** for a real production deployment, explicitly set `INITIAL_OWNER_EMAIL` and `INITIAL_OWNER_PASSWORD` env vars rather than relying on the generated fallback, so the owner login is fully under your control.

### WARN (inform user, let them decide)

- **Existing local `data.db` already contains an owner account seeded with the old hardcoded password** — `data.db` (gitignored, not part of source control, contains live account `drjaredshelton@icloud.com` / role `owner`) — This database file predates the fix above, so if it's reused when the app goes live, that owner account's password is still the old known value (`MaxxKash82!`) until changed. **Recommended action:** log in once with that account via `/api/auth/change-password` (or delete `data.db*` before first production boot so the app reseeds with a fresh random password) before publishing.
- **Session tokens appear in server console logs** — `server/index.ts` (request-logging middleware, lines ~40-60) — The middleware logs the full JSON response body for all `/api/*` calls, including the `/api/auth/login` response which contains the bearer `token`. If server logs are ever exposed (e.g. shipped to a third-party log aggregator or exposed dashboard), session tokens could leak. Low risk for this internal, employee-only tool with no public log access today, but worth trimming — e.g. redact `token`/`passwordHash`-shaped fields before logging, or skip logging `/api/auth/*` response bodies.
- **`multer` (high, CVSS 7.5) and `vite` (high, CVSS 7.5) dependency vulnerabilities** — `npm audit` — `multer` <2.2.0 has a DoS vulnerability via deeply nested multipart field names ([GHSA-72gw-mp4g-v24j](https://github.com/advisories/GHSA-72gw-mp4g-v24j)); `vite` 7.0.0–7.3.3 has an `server.fs.deny` bypass on Windows alt-data-stream paths ([GHSA-fx2h-pf6j-xcff](https://github.com/advisories/GHSA-fx2h-pf6j-xcff)). The `vite` issue only affects the dev server (not used in the published production build, which runs `node dist/index.cjs`), so its real-world impact here is minimal. The `multer` DoS is more relevant since it's used at runtime for photo/document uploads (`server/routes.ts`) — a malicious multipart request with deeply nested field names could hang the process. Recommend running `npm audit fix` to update `multer` to ≥2.2.0 before or shortly after publishing.

### PASS

- No hardcoded API keys, AWS keys, GitHub/GitLab tokens, private keys, or Slack tokens found anywhere in source.
- No `.env` file present in the project (only `.env.example`, which contains only the `VITE_MAPTILER_KEY` build-time placeholder — safe, client-side, and expected to be public per Vite convention).
- All sensitive routes (claims CRUD, user management, settings, photo/document upload & serving, Claim Defense package generation/export) are gated behind `requireAuth` and, where appropriate, `requireRole(["owner"])` / `requireRole(["owner","crew"])` — verified in `server/routes.ts`.
- File-serving endpoints (`/api/reports/:filename`, `/api/photos/:id`, `/api/claim-defense/documents/:docId/raw`) use `path.basename()` on user-supplied filenames and resolve paths from database-stored records rather than raw request input — no path traversal identified.
- No `eval`, `new Function`, `document.write`, or unsafe string-built SQL/shell patterns found. The one `dangerouslySetInnerHTML` usage (`client/src/components/ui/chart.tsx:81`) is standard shadcn/ui chart theming boilerplate driven by developer-defined chart config, not user input — not exploitable.
- No open CORS (`Access-Control-Allow-Origin: *`) or permissive `cors()` middleware found anywhere in the codebase.
- Confirmed no outbound calls to LLM/AI APIs (OpenAI, Anthropic, etc.) at runtime — matches the stated design that Claim Defense analysis is deterministic, rule-based text extraction (`server/claim_defense.ts`, `server/extractors.ts`).
- OCR module (`server/ocr.ts`) uses the `pdf-parse` library for text extraction — no shell/`exec`/`child_process` usage, no command injection surface.
- Passwords are hashed with `bcryptjs` before storage; `toPublicUser()` (`server/storage.ts`) strips `passwordHash` from every API response that returns user objects.
- Dependency audit: only 1 low-severity issue (`esbuild`, dev-only path, fix available) beyond the two high findings reported above — no critical vulnerabilities.

## Fixes applied in this review
- `server/routes.ts`: Removed hardcoded fallback owner password `MaxxKash82!`; replaced with a randomly generated one-time password logged once to the server console when `INITIAL_OWNER_PASSWORD` is not set.
- Rebuilt the production bundle (`npm run build`) so `dist/index.cjs` reflects the fix — verified the old password string is no longer present in the compiled output.

## Remaining actions for the user
1. Set `INITIAL_OWNER_EMAIL` / `INITIAL_OWNER_PASSWORD` env vars explicitly for the production deployment (recommended), or retrieve the generated one-time password from the server log on first boot and change it immediately.
2. Rotate the existing local `data.db` owner account's password (or delete `data.db*` to force a fresh reseed) before the app is publicly reachable, since that account was created under the old hardcoded-password code path.
3. Optionally run `npm audit fix` to patch the `multer` DoS vulnerability, and avoid logging full response bodies for `/api/auth/*` endpoints.
