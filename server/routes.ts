import type { Express, Request, Response, NextFunction } from "express";
import type { Server } from "node:http";
import { storage } from "./storage";
import bcrypt from "bcryptjs";
import cookieParser from "cookie-parser";
import multer from "multer";
import { randomUUID } from "node:crypto";
import path from "node:path";
import { extractText, extractTextFromBuffer } from "./ocr";
import { extractFields } from "./extractors";
import { geocodeAddress } from "./geocode";
import { insertClaimSchema, DEFENSE_DOC_KINDS, DEFENSE_REPORT_KINDS } from "@shared/schema";
import type { PublicUser } from "@shared/schema";
import { runGenerationPipeline, renderDraftReport } from "./claim_defense";
import {
  BUCKETS,
  uploadToBucket,
  getSignedUrl,
  downloadFromBucket,
  removeFromBucket,
} from "./supabase";

// All uploads are held in memory then streamed to Supabase Storage. Nothing is
// written to the local filesystem on the runtime path anymore.
function memUpload(fileSizeMb: number) {
  return multer({
    storage: multer.memoryStorage(),
    limits: { fileSize: fileSizeMb * 1024 * 1024 },
  });
}
const defenseUpload = memUpload(30);
const reportUpload = memUpload(25);
const photoUpload = memUpload(20);

function sanitizeName(name: string): string {
  // Keep it filesystem/URL friendly for the storage key suffix.
  return (name || "file").replace(/[^a-zA-Z0-9._-]+/g, "_").slice(0, 120) || "file";
}

// ===== COOKIE OPTIONS =====
// In production the app is served over HTTPS behind the deployment proxy inside
// a cross-site iframe, so the session cookie is a third-party cookie. Browsers
// only send third-party cookies when they are SameSite=None + Secure. In local
// dev (plain HTTP on localhost) Secure cookies are rejected, so fall back to Lax.
const IS_PROD = process.env.NODE_ENV === "production";
const COOKIE_OPTS = {
  httpOnly: true,
  sameSite: (IS_PROD ? "none" : "lax") as "none" | "lax",
  secure: IS_PROD,
  maxAge: 30 * 24 * 60 * 60 * 1000,
  path: "/",
};

// ===== AUTH HELPERS =====
declare global {
  namespace Express {
    interface Request {
      user?: PublicUser;
    }
  }
}

// Read the MapTiler key from settings, preferring the new `maptiler_key` row
// and falling back to the legacy `mapbox_token` row so existing data isn't lost.
async function getMapKey(): Promise<string> {
  const next = await storage.getSetting("maptiler_key");
  if (next) return next;
  const legacy = await storage.getSetting("mapbox_token");
  return legacy || "";
}

// Read the session token from the Authorization header (primary, proxy-safe)
// or the session cookie (local-dev fallback).
function getSessionToken(req: Request): string | undefined {
  const auth = req.headers.authorization;
  if (auth && auth.startsWith("Bearer ")) return auth.slice(7).trim();
  return req.cookies?.session_token;
}

async function requireAuth(req: Request, res: Response, next: NextFunction) {
  const token = getSessionToken(req);
  if (!token) return res.status(401).json({ message: "Not authenticated" });
  const session = await storage.getSessionByToken(token);
  if (!session) return res.status(401).json({ message: "Session expired" });
  const u = await storage.getUserById(session.userId);
  if (!u) return res.status(401).json({ message: "User not found" });
  req.user = storage.toPublicUser(u);
  next();
}

function requireRole(roles: string[]) {
  return (req: Request, res: Response, next: NextFunction) => {
    if (!req.user) return res.status(401).json({ message: "Not authenticated" });
    if (!roles.includes(req.user.role)) {
      return res.status(403).json({ message: "Forbidden" });
    }
    next();
  };
}

// ===== SEED INITIAL OWNER =====
// SECURITY: never fall back to a fixed, hardcoded password. The seed only runs
// when NO users exist (fresh database). It uses ON CONFLICT (email) DO NOTHING
// semantics via a pre-check so a re-run never clobbers the owner's rotated
// password. If INITIAL_OWNER_PASSWORD is not supplied, generate a random one-time
// password and print it once to the server log.
async function seedInitialOwner() {
  const count = await storage.countUsers();
  if (count > 0) return; // Users already exist — DO NOT reseed / DO NOT reset password.
  const email = (process.env.INITIAL_OWNER_EMAIL || "drjaredshelton@icloud.com").toLowerCase();
  // Extra guard: even on an "empty" count, never overwrite an existing email row.
  const existing = await storage.getUserByEmail(email);
  if (existing) return;
  const generatedPassword = randomUUID().replace(/-/g, "").slice(0, 16);
  const password = process.env.INITIAL_OWNER_PASSWORD || generatedPassword;
  const passwordHash = await bcrypt.hash(password, 10);
  await storage.createUser({
    email,
    passwordHash,
    name: "Jared Shelton",
    role: "owner",
  });
  if (!process.env.INITIAL_OWNER_PASSWORD) {
    console.log(
      `[seed] Initial owner created: ${email} — TEMPORARY PASSWORD: ${password} (change this immediately after first login; set INITIAL_OWNER_PASSWORD env var to control this instead)`,
    );
  } else {
    console.log(`[seed] Initial owner created: ${email}`);
  }
}

export async function registerRoutes(
  httpServer: Server,
  app: Express,
): Promise<Server> {
  app.use(cookieParser());
  await seedInitialOwner();

  // ===== AUTH =====
  app.post("/api/auth/login", async (req, res) => {
    const { email, password } = req.body || {};
    if (!email || !password) return res.status(400).json({ message: "Email and password required" });
    const user = await storage.getUserByEmail(email);
    if (!user) return res.status(401).json({ message: "Invalid credentials" });
    const ok = await bcrypt.compare(password, user.passwordHash);
    if (!ok) return res.status(401).json({ message: "Invalid credentials" });
    const token = randomUUID() + randomUUID();
    await storage.createSession(user.id, token);
    // Cookie kept for local-dev convenience; the deployment proxy strips it, so the
    // token is also returned in the body for header-based auth (Authorization: Bearer).
    res.cookie("session_token", token, COOKIE_OPTS);
    res.json({ user: storage.toPublicUser(user), token });
  });

  app.post("/api/auth/logout", async (req, res) => {
    const token = getSessionToken(req);
    if (token) await storage.deleteSessionByToken(token);
    res.clearCookie("session_token", { path: "/", sameSite: COOKIE_OPTS.sameSite, secure: COOKIE_OPTS.secure });
    res.json({ ok: true });
  });

  app.get("/api/auth/me", async (req, res) => {
    const token = getSessionToken(req);
    if (!token) return res.json({ user: null });
    const session = await storage.getSessionByToken(token);
    if (!session) return res.json({ user: null });
    const u = await storage.getUserById(session.userId);
    if (!u) return res.json({ user: null });
    res.json({ user: storage.toPublicUser(u) });
  });

  app.post("/api/auth/register", requireAuth, requireRole(["owner"]), async (req, res) => {
    const { email, password, name, role } = req.body || {};
    if (!email || !password || !name || !role) return res.status(400).json({ message: "Missing fields" });
    if (!["owner", "crew", "adjuster"].includes(role)) return res.status(400).json({ message: "Invalid role" });
    const existing = await storage.getUserByEmail(email);
    if (existing) return res.status(409).json({ message: "Email already in use" });
    const passwordHash = await bcrypt.hash(password, 10);
    const u = await storage.createUser({ email, passwordHash, name, role });
    res.status(201).json({ user: u });
  });

  app.post("/api/auth/change-password", requireAuth, async (req, res) => {
    const { currentPassword, newPassword } = req.body || {};
    if (!currentPassword || !newPassword) return res.status(400).json({ message: "Missing fields" });
    if (newPassword.length < 6) return res.status(400).json({ message: "Password too short" });
    const u = await storage.getUserById(req.user!.id);
    if (!u) return res.status(404).json({ message: "User not found" });
    const ok = await bcrypt.compare(currentPassword, u.passwordHash);
    if (!ok) return res.status(401).json({ message: "Wrong current password" });
    const passwordHash = await bcrypt.hash(newPassword, 10);
    await storage.updateUser(u.id, { passwordHash });
    res.json({ ok: true });
  });

  // ===== USERS LIST =====
  app.get("/api/users", requireAuth, requireRole(["owner"]), async (_req, res) => {
    const users = await storage.listUsers();
    res.json({ users });
  });

  app.patch("/api/users/:id", requireAuth, requireRole(["owner"]), async (req, res) => {
    const { name, role } = req.body || {};
    const patch: any = {};
    if (name) patch.name = name;
    if (role && ["owner", "crew", "adjuster"].includes(role)) patch.role = role;
    const u = await storage.updateUser(String(req.params.id), patch);
    res.json({ user: u });
  });

  app.delete("/api/users/:id", requireAuth, requireRole(["owner"]), async (req, res) => {
    if (String(req.params.id) === req.user!.id) return res.status(400).json({ message: "Cannot delete yourself" });
    await storage.deleteUser(String(req.params.id));
    res.json({ ok: true });
  });

  // ===== CLAIMS =====
  app.get("/api/claims", requireAuth, async (_req, res) => {
    const claims = await storage.listClaims();
    res.json({ claims });
  });

  app.get("/api/claims/:id", requireAuth, async (req, res) => {
    const claim = await storage.getClaim(String(req.params.id));
    if (!claim) return res.status(404).json({ message: "Not found" });
    const photos = await storage.listPhotosForClaim(claim.id);
    res.json({ claim, photos });
  });

  app.post("/api/claims", requireAuth, requireRole(["owner", "crew"]), async (req, res) => {
    const parsed = insertClaimSchema.partial({
      claimNumber: true, policyNumber: true, adjusterName: true, adjusterEmail: true,
      adjusterPhone: true, propertyCity: true, propertyState: true, propertyZip: true,
      latitude: true, longitude: true, dateOfLoss: true, typeOfLoss: true,
      carrierRcv: true, carrierAcv: true, deductible: true, netClaim: true,
      revisedRcv: true, additionalRecovery: true, adjusterReportPath: true,
      supplementPdfPath: true, createdBy: true, notes: true,
    }).safeParse(req.body);
    if (!parsed.success) {
      return res.status(400).json({ message: "Invalid claim data", errors: parsed.error.flatten() });
    }
    const data = parsed.data as any;
    if (!data.status) data.status = "new";
    data.createdBy = req.user!.id;
    // Try geocoding if no lat/lng and we have address + key
    if (!data.latitude || !data.longitude) {
      const key = await getMapKey();
      const fullAddr = [data.propertyAddress, data.propertyCity, data.propertyState, data.propertyZip].filter(Boolean).join(", ");
      if (key && fullAddr) {
        const geo = await geocodeAddress(fullAddr, key);
        if (geo) {
          data.latitude = geo.latitude;
          data.longitude = geo.longitude;
        }
      }
    }
    const c = await storage.createClaim(data);
    res.status(201).json({ claim: c });
  });

  app.patch("/api/claims/:id", requireAuth, requireRole(["owner", "crew"]), async (req, res) => {
    const c = await storage.updateClaim(String(req.params.id), req.body || {});
    if (!c) return res.status(404).json({ message: "Not found" });
    res.json({ claim: c });
  });

  app.delete("/api/claims/:id", requireAuth, requireRole(["owner"]), async (req, res) => {
    // Best-effort: remove the claim's photo objects from Storage first.
    const existingPhotos = await storage.listPhotosForClaim(String(req.params.id));
    const keys = existingPhotos.map((p) => p.storagePath).filter((k): k is string => !!k);
    if (keys.length) await removeFromBucket(BUCKETS.photos, keys);
    await storage.deleteClaim(String(req.params.id));
    res.json({ ok: true });
  });

  // Geocode endpoint (manual trigger)
  app.post("/api/claims/:id/geocode", requireAuth, async (req, res) => {
    const claim = await storage.getClaim(String(req.params.id));
    if (!claim) return res.status(404).json({ message: "Not found" });
    const key = await getMapKey();
    if (!key) return res.status(400).json({ message: "No MapTiler key set" });
    const fullAddr = [claim.propertyAddress, claim.propertyCity, claim.propertyState, claim.propertyZip].filter(Boolean).join(", ");
    const geo = await geocodeAddress(fullAddr, key);
    if (!geo) return res.status(404).json({ message: "Could not geocode" });
    const c = await storage.updateClaim(claim.id, { latitude: geo.latitude, longitude: geo.longitude });
    res.json({ claim: c });
  });

  // ===== OCR =====
  // OCR runs on the uploaded buffer via a short-lived temp file; nothing is
  // persisted to disk. (Adjuster reports are stored via /api/claims/:id/report.)
  app.post("/api/ocr", requireAuth, reportUpload.single("file"), async (req, res) => {
    if (!req.file) return res.status(400).json({ message: "No file uploaded" });
    const ext = path.extname(req.file.originalname).toLowerCase() || ".bin";
    const ocr = await extractTextFromBuffer(req.file.buffer, ext);
    const fields = ocr.text ? extractFields(ocr.text) : null;
    res.json({
      filename: req.file.originalname,
      originalName: req.file.originalname,
      ocrSource: ocr.source,
      text: ocr.text.slice(0, 5000),
      fields,
    });
  });

  // ===== REPORTS (adjuster report) — stored in claim-supplements bucket =====
  // Returns a signed URL for a stored report/supplement object. `key` is the
  // storage key (URL-encoded). This replaces the old on-disk /api/reports/:filename.
  app.get("/api/reports", requireAuth, async (req, res) => {
    const key = String(req.query.key || "");
    if (!key) return res.status(400).json({ message: "Missing key" });
    try {
      const url = await getSignedUrl(BUCKETS.supplements, key, 3600);
      res.json({ url });
    } catch (e: any) {
      res.status(404).json({ message: "Not found", error: String(e?.message || e) });
    }
  });

  app.post("/api/claims/:id/report", requireAuth, requireRole(["owner", "crew"]), reportUpload.single("file"), async (req, res) => {
    const claim = await storage.getClaim(String(req.params.id));
    if (!claim) return res.status(404).json({ message: "Not found" });
    if (!req.file) return res.status(400).json({ message: "No file" });
    const ext = path.extname(req.file.originalname).toLowerCase() || ".bin";
    const key = `${claim.id}/reports/${randomUUID()}-${sanitizeName(req.file.originalname)}${ext.startsWith(".") ? "" : ext}`;
    await uploadToBucket(BUCKETS.supplements, key, req.file.buffer, req.file.mimetype);
    const c = await storage.updateClaim(claim.id, { adjusterReportPath: key });
    res.json({ claim: c, key });
  });

  // ===== PHOTOS =====
  app.post("/api/claims/:id/photos", requireAuth, requireRole(["owner", "crew"]), photoUpload.array("photos", 20), async (req, res) => {
    const claim = await storage.getClaim(String(req.params.id));
    if (!claim) return res.status(404).json({ message: "Not found" });
    const files = (req.files as Express.Multer.File[]) || [];
    if (!files.length) return res.status(400).json({ message: "No files" });
    const created = [];
    for (const f of files) {
      const photoId = randomUUID();
      const displayName = f.originalname || `${photoId}.jpg`;
      // storage key: claim-photos/<claim_id>/<photo_id>-<filename>
      const key = `${claim.id}/${photoId}-${sanitizeName(displayName)}`;
      await uploadToBucket(BUCKETS.photos, key, f.buffer, f.mimetype);
      const p = await storage.createPhoto({
        claimId: claim.id,
        filename: displayName, // keep original filename for display
        originalName: f.originalname,
        caption: null,
        category: (req.body?.category as string) || "damage",
        takenAt: Math.floor(Date.now() / 1000),
        uploadedBy: req.user!.id,
        latitude: null,
        longitude: null,
        storagePath: key,
      } as any);
      created.push(p);
    }
    res.status(201).json({ photos: created });
  });

  // Return a signed URL for a photo (1h TTL) instead of streaming from disk.
  app.get("/api/photos/:id", requireAuth, async (req, res) => {
    const p = await storage.getPhoto(String(req.params.id));
    if (!p) return res.status(404).json({ message: "Not found" });
    if (!p.storagePath) return res.status(404).json({ message: "Missing storage path" });
    try {
      const url = await getSignedUrl(BUCKETS.photos, p.storagePath, 3600);
      res.json({ url });
    } catch (e: any) {
      res.status(404).json({ message: "Missing file", error: String(e?.message || e) });
    }
  });

  app.patch("/api/photos/:id", requireAuth, async (req, res) => {
    const p = await storage.getPhoto(String(req.params.id));
    if (!p) return res.status(404).json({ message: "Not found" });
    const { caption, category } = req.body || {};
    const patch: any = {};
    if (caption !== undefined) patch.caption = caption;
    if (category !== undefined) patch.category = category;
    if (Object.keys(patch).length) {
      await storage.updatePhoto(p.id, patch);
    }
    const updated = await storage.getPhoto(String(req.params.id));
    res.json({ photo: updated });
  });

  app.delete("/api/photos/:id", requireAuth, requireRole(["owner", "crew"]), async (req, res) => {
    const p = await storage.getPhoto(String(req.params.id));
    if (!p) return res.status(404).json({ message: "Not found" });
    if (p.storagePath) await removeFromBucket(BUCKETS.photos, [p.storagePath]);
    await storage.deletePhoto(p.id);
    res.json({ ok: true });
  });

  // ===== SETTINGS =====
  app.get("/api/settings", requireAuth, async (_req, res) => {
    const maptiler = await getMapKey();
    const default_map_style = (await storage.getSetting("default_map_style")) || "hybrid";
    // Return only fields safe for any signed-in user. The MapTiler key is needed for client map rendering, so expose it (users are already authenticated).
    res.json({ maptiler_key: maptiler, default_map_style });
  });

  app.put("/api/settings", requireAuth, requireRole(["owner"]), async (req, res) => {
    const { maptiler_key, default_map_style } = req.body || {};
    // Save to the new maptiler_key row. Existing mapbox_token rows are left
    // untouched so prior data isn't lost.
    if (typeof maptiler_key === "string") {
      await storage.setSetting("maptiler_key", maptiler_key.trim());
    }
    if (typeof default_map_style === "string" && ["hybrid", "satellite", "streets-v2"].includes(default_map_style)) {
      await storage.setSetting("default_map_style", default_map_style);
    }
    res.json({ ok: true });
  });

  // ===== CLAIM DEFENSE =====
  // Create a new package
  app.post("/api/claim-defense/packages", requireAuth, async (req, res) => {
    const { claimId } = req.body || {};
    if (claimId) {
      const c = await storage.getClaim(String(claimId));
      if (!c) return res.status(404).json({ message: "Linked claim not found" });
    }
    const pkg = await storage.createDefensePackage({
      claimId: claimId ? String(claimId) : null,
      createdBy: req.user!.id,
    });
    res.status(201).json({ package: pkg });
  });

  // List packages (auth-scoped)
  app.get("/api/claim-defense/packages", requireAuth, async (_req, res) => {
    const packages = await storage.listDefensePackages();
    res.json({ packages });
  });

  // Get full package + documents + outputs
  app.get("/api/claim-defense/packages/:id", requireAuth, async (req, res) => {
    const pkg = await storage.getDefensePackage(String(req.params.id));
    if (!pkg) return res.status(404).json({ message: "Not found" });
    const documents = await storage.listDefenseDocuments(pkg.id);
    const outputs = await storage.listDefenseOutputs(pkg.id);
    let claim = null;
    let photos: any[] = [];
    if (pkg.claimId) {
      claim = (await storage.getClaim(pkg.claimId)) || null;
      if (claim) photos = await storage.listPhotosForClaim(claim.id);
    }
    res.json({
      package: pkg,
      documents: documents.map(({ ocrText, ...d }) => ({ ...d, hasOcr: !!ocrText })),
      outputs,
      claim,
      photos,
    });
  });

  // Upload a document to a package (multipart). Streams file to Storage then runs
  // OCR asynchronously.
  app.post(
    "/api/claim-defense/packages/:id/documents",
    requireAuth,
    defenseUpload.single("file"),
    async (req, res) => {
      const pkg = await storage.getDefensePackage(String(req.params.id));
      if (!pkg) return res.status(404).json({ message: "Package not found" });
      if (!req.file) return res.status(400).json({ message: "No file uploaded" });
      const kind = String(req.body?.kind || "carrier_estimate");
      if (!(DEFENSE_DOC_KINDS as readonly string[]).includes(kind)) {
        return res.status(400).json({ message: "Invalid document kind" });
      }
      const CARRIER = new Set([
        "denial_letter", "partial_denial", "reservation_of_rights",
        "carrier_estimate", "engineer_report", "adjuster_email", "carrier_photos",
      ]);
      const docId = randomUUID();
      const ext = path.extname(req.file.originalname).toLowerCase();
      // storage key: claim-defense-docs/<package_id>/<doc_id>-<filename>
      const key = `${pkg.id}/${docId}-${sanitizeName(req.file.originalname)}${ext && !req.file.originalname.endsWith(ext) ? ext : ""}`;
      await uploadToBucket(BUCKETS.defenseDocs, key, req.file.buffer, req.file.mimetype);
      const buffer = req.file.buffer;
      const doc = await storage.createDefenseDocument({
        packageId: pkg.id,
        kind,
        filename: req.file.originalname,
        originalName: req.file.originalname,
        mimeType: req.file.mimetype,
        filePath: key, // legacy column now holds the storage key
        ocrText: null,
        side: CARRIER.has(kind) ? "carrier" : "contractor",
        storagePath: key,
      } as any);
      // Kick off OCR asynchronously so the response is fast.
      (async () => {
        try {
          const r = await extractTextFromBuffer(buffer, ext || ".bin");
          await storage.updateDefenseDocument(doc.id, { ocrText: (r.text || "").slice(0, 50000) });
        } catch (e) {
          console.error("defense OCR failed", e);
        }
      })();
      res.status(201).json({ document: { ...doc, ocrText: undefined } });
    },
  );

  // Delete a document
  app.delete("/api/claim-defense/documents/:docId", requireAuth, async (req, res) => {
    const doc = await storage.getDefenseDocument(String(req.params.docId));
    if (!doc) return res.status(404).json({ message: "Not found" });
    const key = doc.storagePath || doc.filePath;
    if (key) await removeFromBucket(BUCKETS.defenseDocs, [key]);
    await storage.deleteDefenseDocument(doc.id);
    res.json({ ok: true });
  });

  // Serve the raw uploaded document via a signed URL (auth-gated). With ?json=1
  // it returns { url } (used by the authenticated frontend fetch); otherwise it
  // 302-redirects straight to the signed URL for direct <a href> links.
  app.get("/api/claim-defense/documents/:docId/raw", requireAuth, async (req, res) => {
    const doc = await storage.getDefenseDocument(String(req.params.docId));
    if (!doc) return res.status(404).json({ message: "Not found" });
    const key = doc.storagePath || doc.filePath;
    if (!key) return res.status(404).json({ message: "Missing file" });
    try {
      const url = await getSignedUrl(BUCKETS.defenseDocs, key, 3600);
      if (String(req.query.json || "") === "1") return res.json({ url });
      res.redirect(url);
    } catch (e: any) {
      res.status(404).json({ message: "Missing file", error: String(e?.message || e) });
    }
  });

  // Kick off generation pipeline (synchronous; stubbed analysis + real PDFs).
  // Generated PDFs are written to the claim-defense-outputs bucket.
  app.post("/api/claim-defense/packages/:id/generate", requireAuth, async (req, res) => {
    const pkg = await storage.getDefensePackage(String(req.params.id));
    if (!pkg) return res.status(404).json({ message: "Not found" });
    await storage.updateDefensePackage(pkg.id, { status: "generating" });
    try {
      await runGenerationPipeline(pkg.id);
    } catch (e: any) {
      console.error("generation failed", e);
      await storage.updateDefensePackage(pkg.id, { status: "failed" });
      return res.status(500).json({ message: "Generation failed", error: String(e?.message || e) });
    }
    const updated = await storage.getDefensePackage(pkg.id);
    const outputs = await storage.listDefenseOutputs(pkg.id);
    res.json({ package: updated, outputs });
  });

  // Download a generated report PDF (blocked when QC failed; ?draft=1 yields a
  // watermarked draft). Files are pulled from the claim-defense-outputs bucket.
  app.get("/api/claim-defense/packages/:id/outputs/:reportKind", requireAuth, async (req, res) => {
    const pkg = await storage.getDefensePackage(String(req.params.id));
    if (!pkg) return res.status(404).json({ message: "Not found" });
    const reportKind = String(req.params.reportKind);
    if (!(DEFENSE_REPORT_KINDS as readonly string[]).includes(reportKind)) {
      return res.status(400).json({ message: "Invalid report kind" });
    }
    // DRAFT export path: when ?draft=1 is requested, produce a watermarked,
    // clearly-unverified copy on demand. This gives the user a usable file even
    // when QC fails WITHOUT weakening the carrier-ready export gate below.
    const wantDraft = String(req.query.draft || "") === "1";
    if (wantDraft) {
      let pdf: Buffer;
      try {
        pdf = await renderDraftReport(pkg.id, reportKind);
      } catch (e: any) {
        console.error("draft render failed", e);
        return res.status(500).json({ message: "Draft generation failed", error: String(e?.message || e) });
      }
      res.setHeader("Content-Type", "application/pdf");
      res.setHeader("Content-Disposition", `inline; filename="${reportKind}.DRAFT.pdf"`);
      return res.send(pdf);
    }
    // Enforce QC gate: if the audit failed, carrier-ready exports are blocked.
    if (!pkg.qcPassed) {
      return res.status(409).json({
        message: "QC AUDIT FAILED \u2014 package blocked from export. Manual review by a licensed adjuster/contractor is required before sending to carrier.",
      });
    }
    const outputs = await storage.listDefenseOutputs(pkg.id);
    const out = outputs.find((o) => o.reportKind === reportKind);
    const key = out?.storagePath || out?.filePath;
    if (!out || !key) return res.status(404).json({ message: "Report not generated" });
    let pdf: Buffer;
    try {
      pdf = await downloadFromBucket(BUCKETS.defenseOutputs, key);
    } catch (e: any) {
      return res.status(404).json({ message: "Report not generated", error: String(e?.message || e) });
    }
    res.setHeader("Content-Type", "application/pdf");
    res.setHeader("Content-Disposition", `inline; filename="${reportKind}.pdf"`);
    res.send(pdf);
  });

  return httpServer;
}
