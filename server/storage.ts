import {
  users,
  sessions,
  claims,
  photos,
  settings,
  claimDefensePackages,
  claimDefenseDocuments,
  claimDefenseOutputs,
} from "@shared/schema";
import type {
  User,
  PublicUser,
  Claim,
  InsertClaim,
  Photo,
  Session,
  ClaimDefensePackage,
  ClaimDefenseDocument,
  ClaimDefenseOutput,
} from "@shared/schema";
import * as schema from "@shared/schema";
import postgres from "postgres";
import { drizzle } from "drizzle-orm/postgres-js";
import { eq, and, gt } from "drizzle-orm";
import { randomUUID } from "node:crypto";

// ============================================================================
// Supabase Postgres client (Drizzle + postgres.js).
//
// DATABASE_URL MUST be the Supabase *Session Pooler* connection string, which
// is IPv4-reachable from this environment. Get it from the Supabase Dashboard →
// Project Settings → Database → "Session pooler". It looks like:
//   postgresql://postgres.iuboarybybhsmggdawnb:<PASSWORD>@aws-0-us-east-1.pooler.supabase.com:5432/postgres
//
// The legacy direct connection (db.<ref>.supabase.co:5432) is IPv6-only and will
// fail with ENETUNREACH here — always use the pooler URL.
//
// We fail fast if DATABASE_URL is missing. We NEVER silently fall back to SQLite.
// ============================================================================
const DATABASE_URL = process.env.DATABASE_URL;
if (!DATABASE_URL) {
  throw new Error(
    "DATABASE_URL is not set. Set it to the Supabase Session-Pooler connection " +
      "string (Dashboard → Project Settings → Database → Session pooler), e.g. " +
      "postgresql://postgres.iuboarybybhsmggdawnb:<PASSWORD>@aws-0-us-east-1.pooler.supabase.com:5432/postgres . " +
      "This app no longer supports SQLite.",
  );
}

// `prepare: false` is required for the Supabase transaction/session pooler
// (PgBouncer) which does not support prepared statements.
const client = postgres(DATABASE_URL, { prepare: false });
export const db = drizzle(client, { schema });

function toPublicUser(u: User): PublicUser {
  const { passwordHash, ...rest } = u;
  return rest;
}

export const storage = {
  // ===== USERS =====
  async createUser(data: {
    email: string;
    passwordHash: string;
    name: string;
    role: string;
  }): Promise<PublicUser> {
    const u: User = {
      id: randomUUID(),
      email: data.email.toLowerCase(),
      passwordHash: data.passwordHash,
      name: data.name,
      role: data.role,
      createdAt: Math.floor(Date.now() / 1000),
    };
    await db.insert(users).values(u);
    return toPublicUser(u);
  },

  async getUserByEmail(email: string): Promise<User | undefined> {
    const rows = await db
      .select()
      .from(users)
      .where(eq(users.email, email.toLowerCase()));
    return rows[0];
  },

  async getUserById(id: string): Promise<User | undefined> {
    const rows = await db.select().from(users).where(eq(users.id, id));
    return rows[0];
  },

  async listUsers(): Promise<PublicUser[]> {
    const rows = await db.select().from(users);
    return rows.map(toPublicUser);
  },

  async countUsers(): Promise<number> {
    const rows = await db.select().from(users);
    return rows.length;
  },

  async updateUser(id: string, patch: Partial<User>): Promise<PublicUser | undefined> {
    await db.update(users).set(patch).where(eq(users.id, id));
    const u = await this.getUserById(id);
    return u ? toPublicUser(u) : undefined;
  },

  async deleteUser(id: string) {
    await db.delete(users).where(eq(users.id, id));
  },

  // ===== SESSIONS =====
  async createSession(userId: string, token: string, ttlSeconds = 60 * 60 * 24 * 30): Promise<Session> {
    const s: Session = {
      id: randomUUID(),
      userId,
      token,
      expiresAt: Math.floor(Date.now() / 1000) + ttlSeconds,
    };
    await db.insert(sessions).values(s);
    return s;
  },

  async getSessionByToken(token: string): Promise<Session | undefined> {
    const now = Math.floor(Date.now() / 1000);
    const rows = await db
      .select()
      .from(sessions)
      .where(and(eq(sessions.token, token), gt(sessions.expiresAt, now)));
    return rows[0];
  },

  async deleteSessionByToken(token: string) {
    await db.delete(sessions).where(eq(sessions.token, token));
  },

  // ===== CLAIMS =====
  async createClaim(data: Partial<InsertClaim> & { insuredName: string; carrier: string; propertyAddress: string; status: string; createdBy?: string | null }): Promise<Claim> {
    const now = Math.floor(Date.now() / 1000);
    const c = {
      id: randomUUID(),
      insuredName: data.insuredName,
      carrier: data.carrier,
      claimNumber: data.claimNumber ?? null,
      policyNumber: data.policyNumber ?? null,
      adjusterName: data.adjusterName ?? null,
      adjusterEmail: data.adjusterEmail ?? null,
      adjusterPhone: data.adjusterPhone ?? null,
      propertyAddress: data.propertyAddress,
      propertyCity: data.propertyCity ?? null,
      propertyState: data.propertyState ?? "OK",
      propertyZip: data.propertyZip ?? null,
      latitude: data.latitude ?? null,
      longitude: data.longitude ?? null,
      dateOfLoss: data.dateOfLoss ?? null,
      typeOfLoss: data.typeOfLoss ?? null,
      carrierRcv: data.carrierRcv ?? null,
      carrierAcv: data.carrierAcv ?? null,
      deductible: data.deductible ?? null,
      netClaim: data.netClaim ?? null,
      revisedRcv: data.revisedRcv ?? null,
      additionalRecovery: data.additionalRecovery ?? null,
      status: data.status || "new",
      adjusterReportPath: data.adjusterReportPath ?? null,
      supplementPdfPath: data.supplementPdfPath ?? null,
      createdBy: data.createdBy ?? null,
      createdAt: now,
      updatedAt: now,
      notes: data.notes ?? null,
    } as Claim;
    await db.insert(claims).values(c);
    return c;
  },

  async listClaims(): Promise<Claim[]> {
    return db.select().from(claims);
  },

  async getClaim(id: string): Promise<Claim | undefined> {
    const rows = await db.select().from(claims).where(eq(claims.id, id));
    return rows[0];
  },

  async updateClaim(id: string, patch: Partial<Claim>): Promise<Claim | undefined> {
    const now = Math.floor(Date.now() / 1000);
    await db
      .update(claims)
      .set({ ...patch, updatedAt: now })
      .where(eq(claims.id, id));
    return this.getClaim(id);
  },

  async deleteClaim(id: string) {
    await db.delete(photos).where(eq(photos.claimId, id));
    await db.delete(claims).where(eq(claims.id, id));
  },

  // ===== PHOTOS =====
  async createPhoto(data: Omit<Photo, "id" | "uploadedAt">): Promise<Photo> {
    const p: Photo = {
      ...data,
      id: randomUUID(),
      uploadedAt: Math.floor(Date.now() / 1000),
    } as Photo;
    await db.insert(photos).values(p);
    return p;
  },

  async listPhotosForClaim(claimId: string): Promise<Photo[]> {
    return db.select().from(photos).where(eq(photos.claimId, claimId));
  },

  async getPhoto(id: string): Promise<Photo | undefined> {
    const rows = await db.select().from(photos).where(eq(photos.id, id));
    return rows[0];
  },

  async updatePhoto(id: string, patch: Partial<Photo>): Promise<Photo | undefined> {
    await db.update(photos).set(patch).where(eq(photos.id, id));
    return this.getPhoto(id);
  },

  async deletePhoto(id: string) {
    await db.delete(photos).where(eq(photos.id, id));
  },

  // ===== CLAIM DEFENSE =====
  async createDefensePackage(data: { claimId?: string | null; createdBy?: string | null }): Promise<ClaimDefensePackage> {
    const p = {
      id: randomUUID(),
      claimId: data.claimId ?? null,
      status: "draft",
      qcPassed: false,
      createdBy: data.createdBy ?? null,
      createdAt: Math.floor(Date.now() / 1000),
      executiveSummary: null,
      disputeMatrixJson: null,
      varianceReportJson: null,
      qcAuditJson: null,
    } as ClaimDefensePackage;
    await db.insert(claimDefensePackages).values(p);
    return p;
  },

  async listDefensePackages(): Promise<ClaimDefensePackage[]> {
    return db.select().from(claimDefensePackages);
  },

  async getDefensePackage(id: string): Promise<ClaimDefensePackage | undefined> {
    const rows = await db
      .select()
      .from(claimDefensePackages)
      .where(eq(claimDefensePackages.id, id));
    return rows[0];
  },

  async updateDefensePackage(id: string, patch: Partial<ClaimDefensePackage>): Promise<ClaimDefensePackage | undefined> {
    await db.update(claimDefensePackages).set(patch).where(eq(claimDefensePackages.id, id));
    return this.getDefensePackage(id);
  },

  async createDefenseDocument(data: Omit<ClaimDefenseDocument, "id" | "uploadedAt">): Promise<ClaimDefenseDocument> {
    const d = {
      ...data,
      id: randomUUID(),
      uploadedAt: Math.floor(Date.now() / 1000),
    } as ClaimDefenseDocument;
    await db.insert(claimDefenseDocuments).values(d);
    return d;
  },

  async listDefenseDocuments(packageId: string): Promise<ClaimDefenseDocument[]> {
    return db.select().from(claimDefenseDocuments).where(eq(claimDefenseDocuments.packageId, packageId));
  },

  async getDefenseDocument(id: string): Promise<ClaimDefenseDocument | undefined> {
    const rows = await db
      .select()
      .from(claimDefenseDocuments)
      .where(eq(claimDefenseDocuments.id, id));
    return rows[0];
  },

  async updateDefenseDocument(id: string, patch: Partial<ClaimDefenseDocument>) {
    await db.update(claimDefenseDocuments).set(patch).where(eq(claimDefenseDocuments.id, id));
  },

  async deleteDefenseDocument(id: string) {
    await db.delete(claimDefenseDocuments).where(eq(claimDefenseDocuments.id, id));
  },

  async createDefenseOutput(data: { packageId: string; reportKind: string; filePath: string; storagePath?: string | null }): Promise<ClaimDefenseOutput> {
    const o = {
      id: randomUUID(),
      packageId: data.packageId,
      reportKind: data.reportKind,
      filePath: data.filePath,
      storagePath: data.storagePath ?? null,
      createdAt: Math.floor(Date.now() / 1000),
    } as ClaimDefenseOutput;
    await db.insert(claimDefenseOutputs).values(o);
    return o;
  },

  async listDefenseOutputs(packageId: string): Promise<ClaimDefenseOutput[]> {
    return db.select().from(claimDefenseOutputs).where(eq(claimDefenseOutputs.packageId, packageId));
  },

  async deleteDefenseOutputs(packageId: string) {
    await db.delete(claimDefenseOutputs).where(eq(claimDefenseOutputs.packageId, packageId));
  },

  // ===== SETTINGS =====
  async getSetting(key: string): Promise<string | undefined> {
    const rows = await db.select().from(settings).where(eq(settings.key, key));
    return rows[0]?.value;
  },

  async setSetting(key: string, value: string) {
    const existing = await db.select().from(settings).where(eq(settings.key, key));
    if (existing[0]) {
      await db.update(settings).set({ value }).where(eq(settings.key, key));
    } else {
      await db.insert(settings).values({ key, value });
    }
  },

  toPublicUser,
};
