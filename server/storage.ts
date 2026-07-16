// ============================================================================
// Data layer — Supabase via PostgREST (@supabase/supabase-js), service_role.
//
// The application uses camelCase field names everywhere (routes, claim_defense,
// the React client). The Postgres columns are snake_case. This module maps
// between them at the query boundary via COLUMN_MAPS in @shared/schema, so no
// other file needs to change. All queries use supabaseAdmin (bypasses RLS).
//
// Every function is async and throws on the Supabase `error`. No SQLite, no
// Drizzle, no direct Postgres connection.
// ============================================================================
import { COLUMN_MAPS, type TableName } from "@shared/schema";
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
import { supabaseAdmin } from "./supabase";
import { randomUUID } from "node:crypto";
import type { PostgrestError } from "@supabase/supabase-js";

// ----------------------------------------------------------------------------
// camelCase <-> snake_case mapping helpers, driven by COLUMN_MAPS.
// ----------------------------------------------------------------------------
function reverseMap(table: TableName): Record<string, string> {
  const fwd = COLUMN_MAPS[table] as Record<string, string>;
  const rev: Record<string, string> = {};
  for (const [camel, snake] of Object.entries(fwd)) rev[snake] = camel;
  return rev;
}

/** Convert a camelCase app object to a snake_case DB row (only mapped keys). */
function toDb<T extends Record<string, any>>(
  table: TableName,
  obj: Partial<T>,
): Record<string, any> {
  const fwd = COLUMN_MAPS[table] as Record<string, string>;
  const out: Record<string, any> = {};
  for (const [camel, value] of Object.entries(obj)) {
    const snake = fwd[camel];
    if (snake !== undefined) out[snake] = value;
  }
  return out;
}

/** Convert a snake_case DB row back to a camelCase app object. */
function fromDb<T>(table: TableName, row: Record<string, any> | null | undefined): T | undefined {
  if (!row) return undefined;
  const rev = reverseMap(table);
  const out: Record<string, any> = {};
  for (const [snake, value] of Object.entries(row)) {
    const camel = rev[snake] ?? snake;
    out[camel] = value;
  }
  return out as T;
}

function fromDbList<T>(table: TableName, rows: Record<string, any>[] | null | undefined): T[] {
  return (rows || []).map((r) => fromDb<T>(table, r) as T);
}

function throwIf(error: PostgrestError | null, ctx: string): void {
  if (error) {
    throw new Error(`Supabase ${ctx} failed: ${error.message} (code=${error.code})`);
  }
}

function now(): number {
  return Math.floor(Date.now() / 1000);
}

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
      createdAt: now(),
    };
    const { error } = await supabaseAdmin.from("users").insert(toDb<User>("users", u));
    throwIf(error, "createUser insert");
    return toPublicUser(u);
  },

  async getUserByEmail(email: string): Promise<User | undefined> {
    const { data, error } = await supabaseAdmin
      .from("users")
      .select()
      .eq("email", email.toLowerCase())
      .maybeSingle();
    throwIf(error, "getUserByEmail");
    return fromDb<User>("users", data);
  },

  async getUserById(id: string): Promise<User | undefined> {
    const { data, error } = await supabaseAdmin
      .from("users")
      .select()
      .eq("id", id)
      .maybeSingle();
    throwIf(error, "getUserById");
    return fromDb<User>("users", data);
  },

  async listUsers(): Promise<PublicUser[]> {
    const { data, error } = await supabaseAdmin.from("users").select();
    throwIf(error, "listUsers");
    return fromDbList<User>("users", data).map(toPublicUser);
  },

  async countUsers(): Promise<number> {
    const { count, error } = await supabaseAdmin
      .from("users")
      .select("id", { count: "exact", head: true });
    throwIf(error, "countUsers");
    return count ?? 0;
  },

  async updateUser(id: string, patch: Partial<User>): Promise<PublicUser | undefined> {
    const { error } = await supabaseAdmin
      .from("users")
      .update(toDb<User>("users", patch))
      .eq("id", id);
    throwIf(error, "updateUser");
    const u = await this.getUserById(id);
    return u ? toPublicUser(u) : undefined;
  },

  async deleteUser(id: string) {
    const { error } = await supabaseAdmin.from("users").delete().eq("id", id);
    throwIf(error, "deleteUser");
  },

  // ===== SESSIONS =====
  async createSession(
    userId: string,
    token: string,
    ttlSeconds = 60 * 60 * 24 * 30,
  ): Promise<Session> {
    const s: Session = {
      id: randomUUID(),
      userId,
      token,
      expiresAt: now() + ttlSeconds,
    };
    const { error } = await supabaseAdmin
      .from("sessions")
      .insert(toDb<Session>("sessions", s));
    throwIf(error, "createSession");
    return s;
  },

  async getSessionByToken(token: string): Promise<Session | undefined> {
    const { data, error } = await supabaseAdmin
      .from("sessions")
      .select()
      .eq("token", token)
      .gt("expires_at", now())
      .maybeSingle();
    throwIf(error, "getSessionByToken");
    return fromDb<Session>("sessions", data);
  },

  async deleteSessionByToken(token: string) {
    const { error } = await supabaseAdmin.from("sessions").delete().eq("token", token);
    throwIf(error, "deleteSessionByToken");
  },

  // ===== CLAIMS =====
  async createClaim(
    data: Partial<InsertClaim> & {
      insuredName: string;
      carrier: string;
      propertyAddress: string;
      status: string;
      createdBy?: string | null;
    },
  ): Promise<Claim> {
    const ts = now();
    const c: Claim = {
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
      createdAt: ts,
      updatedAt: ts,
      notes: data.notes ?? null,
    };
    const { data: row, error } = await supabaseAdmin
      .from("claims")
      .insert(toDb<Claim>("claims", c))
      .select()
      .single();
    throwIf(error, "createClaim");
    return fromDb<Claim>("claims", row)!;
  },

  async listClaims(): Promise<Claim[]> {
    const { data, error } = await supabaseAdmin
      .from("claims")
      .select()
      .order("created_at", { ascending: false });
    throwIf(error, "listClaims");
    return fromDbList<Claim>("claims", data);
  },

  async listClaimsPage(from: number, to: number): Promise<Claim[]> {
    const { data, error } = await supabaseAdmin
      .from("claims")
      .select()
      .order("created_at", { ascending: false })
      .range(from, to);
    throwIf(error, "listClaimsPage");
    return fromDbList<Claim>("claims", data);
  },

  async getClaim(id: string): Promise<Claim | undefined> {
    const { data, error } = await supabaseAdmin
      .from("claims")
      .select()
      .eq("id", id)
      .maybeSingle();
    throwIf(error, "getClaim");
    return fromDb<Claim>("claims", data);
  },

  async updateClaim(id: string, patch: Partial<Claim>): Promise<Claim | undefined> {
    const dbPatch = toDb<Claim>("claims", patch);
    dbPatch.updated_at = now();
    const { data, error } = await supabaseAdmin
      .from("claims")
      .update(dbPatch)
      .eq("id", id)
      .select()
      .maybeSingle();
    throwIf(error, "updateClaim");
    return fromDb<Claim>("claims", data);
  },

  async deleteClaim(id: string) {
    const { error: pErr } = await supabaseAdmin.from("photos").delete().eq("claim_id", id);
    throwIf(pErr, "deleteClaim photos");
    const { error } = await supabaseAdmin.from("claims").delete().eq("id", id);
    throwIf(error, "deleteClaim");
  },

  // ===== PHOTOS =====
  async createPhoto(data: Omit<Photo, "id" | "uploadedAt">): Promise<Photo> {
    const p: Photo = {
      ...data,
      id: randomUUID(),
      uploadedAt: now(),
    } as Photo;
    const { data: row, error } = await supabaseAdmin
      .from("photos")
      .insert(toDb<Photo>("photos", p))
      .select()
      .single();
    throwIf(error, "createPhoto");
    return fromDb<Photo>("photos", row)!;
  },

  async listPhotosForClaim(claimId: string): Promise<Photo[]> {
    const { data, error } = await supabaseAdmin
      .from("photos")
      .select()
      .eq("claim_id", claimId)
      .order("uploaded_at", { ascending: false });
    throwIf(error, "listPhotosForClaim");
    return fromDbList<Photo>("photos", data);
  },

  async getPhoto(id: string): Promise<Photo | undefined> {
    const { data, error } = await supabaseAdmin
      .from("photos")
      .select()
      .eq("id", id)
      .maybeSingle();
    throwIf(error, "getPhoto");
    return fromDb<Photo>("photos", data);
  },

  async updatePhoto(id: string, patch: Partial<Photo>): Promise<Photo | undefined> {
    const { data, error } = await supabaseAdmin
      .from("photos")
      .update(toDb<Photo>("photos", patch))
      .eq("id", id)
      .select()
      .maybeSingle();
    throwIf(error, "updatePhoto");
    return fromDb<Photo>("photos", data);
  },

  async deletePhoto(id: string) {
    const { error } = await supabaseAdmin.from("photos").delete().eq("id", id);
    throwIf(error, "deletePhoto");
  },

  // ===== CLAIM DEFENSE PACKAGES =====
  async createDefensePackage(data: {
    claimId?: string | null;
    createdBy?: string | null;
  }): Promise<ClaimDefensePackage> {
    const p: ClaimDefensePackage = {
      id: randomUUID(),
      claimId: data.claimId ?? null,
      status: "draft",
      qcPassed: false,
      createdBy: data.createdBy ?? null,
      createdAt: now(),
      executiveSummary: null,
      disputeMatrixJson: null,
      varianceReportJson: null,
      qcAuditJson: null,
    };
    const { data: row, error } = await supabaseAdmin
      .from("claim_defense_packages")
      .insert(toDb<ClaimDefensePackage>("claim_defense_packages", p))
      .select()
      .single();
    throwIf(error, "createDefensePackage");
    return fromDb<ClaimDefensePackage>("claim_defense_packages", row)!;
  },

  async listDefensePackages(): Promise<ClaimDefensePackage[]> {
    const { data, error } = await supabaseAdmin
      .from("claim_defense_packages")
      .select()
      .order("created_at", { ascending: false });
    throwIf(error, "listDefensePackages");
    return fromDbList<ClaimDefensePackage>("claim_defense_packages", data);
  },

  async listDefensePackagesByClaim(claimId: string): Promise<ClaimDefensePackage[]> {
    const { data, error } = await supabaseAdmin
      .from("claim_defense_packages")
      .select()
      .eq("claim_id", claimId)
      .order("created_at", { ascending: false });
    throwIf(error, "listDefensePackagesByClaim");
    return fromDbList<ClaimDefensePackage>("claim_defense_packages", data);
  },

  async getDefensePackage(id: string): Promise<ClaimDefensePackage | undefined> {
    const { data, error } = await supabaseAdmin
      .from("claim_defense_packages")
      .select()
      .eq("id", id)
      .maybeSingle();
    throwIf(error, "getDefensePackage");
    return fromDb<ClaimDefensePackage>("claim_defense_packages", data);
  },

  async updateDefensePackage(
    id: string,
    patch: Partial<ClaimDefensePackage>,
  ): Promise<ClaimDefensePackage | undefined> {
    const { data, error } = await supabaseAdmin
      .from("claim_defense_packages")
      .update(toDb<ClaimDefensePackage>("claim_defense_packages", patch))
      .eq("id", id)
      .select()
      .maybeSingle();
    throwIf(error, "updateDefensePackage");
    return fromDb<ClaimDefensePackage>("claim_defense_packages", data);
  },

  // ===== CLAIM DEFENSE DOCUMENTS =====
  async createDefenseDocument(
    data: Omit<ClaimDefenseDocument, "id" | "uploadedAt">,
  ): Promise<ClaimDefenseDocument> {
    const d: ClaimDefenseDocument = {
      ...data,
      id: randomUUID(),
      uploadedAt: now(),
    } as ClaimDefenseDocument;
    const { data: row, error } = await supabaseAdmin
      .from("claim_defense_documents")
      .insert(toDb<ClaimDefenseDocument>("claim_defense_documents", d))
      .select()
      .single();
    throwIf(error, "createDefenseDocument");
    return fromDb<ClaimDefenseDocument>("claim_defense_documents", row)!;
  },

  async listDefenseDocuments(packageId: string): Promise<ClaimDefenseDocument[]> {
    const { data, error } = await supabaseAdmin
      .from("claim_defense_documents")
      .select()
      .eq("package_id", packageId)
      .order("uploaded_at", { ascending: true });
    throwIf(error, "listDefenseDocuments");
    return fromDbList<ClaimDefenseDocument>("claim_defense_documents", data);
  },

  async getDefenseDocument(id: string): Promise<ClaimDefenseDocument | undefined> {
    const { data, error } = await supabaseAdmin
      .from("claim_defense_documents")
      .select()
      .eq("id", id)
      .maybeSingle();
    throwIf(error, "getDefenseDocument");
    return fromDb<ClaimDefenseDocument>("claim_defense_documents", data);
  },

  async updateDefenseDocument(id: string, patch: Partial<ClaimDefenseDocument>) {
    const { error } = await supabaseAdmin
      .from("claim_defense_documents")
      .update(toDb<ClaimDefenseDocument>("claim_defense_documents", patch))
      .eq("id", id);
    throwIf(error, "updateDefenseDocument");
  },

  async deleteDefenseDocument(id: string) {
    const { error } = await supabaseAdmin
      .from("claim_defense_documents")
      .delete()
      .eq("id", id);
    throwIf(error, "deleteDefenseDocument");
  },

  // ===== CLAIM DEFENSE OUTPUTS =====
  async createDefenseOutput(data: {
    packageId: string;
    reportKind: string;
    filePath: string;
    storagePath?: string | null;
  }): Promise<ClaimDefenseOutput> {
    const o: ClaimDefenseOutput = {
      id: randomUUID(),
      packageId: data.packageId,
      reportKind: data.reportKind,
      filePath: data.filePath,
      storagePath: data.storagePath ?? null,
      createdAt: now(),
    };
    const { data: row, error } = await supabaseAdmin
      .from("claim_defense_outputs")
      .insert(toDb<ClaimDefenseOutput>("claim_defense_outputs", o))
      .select()
      .single();
    throwIf(error, "createDefenseOutput");
    return fromDb<ClaimDefenseOutput>("claim_defense_outputs", row)!;
  },

  async listDefenseOutputs(packageId: string): Promise<ClaimDefenseOutput[]> {
    const { data, error } = await supabaseAdmin
      .from("claim_defense_outputs")
      .select()
      .eq("package_id", packageId)
      .order("created_at", { ascending: true });
    throwIf(error, "listDefenseOutputs");
    return fromDbList<ClaimDefenseOutput>("claim_defense_outputs", data);
  },

  async deleteDefenseOutputs(packageId: string) {
    const { error } = await supabaseAdmin
      .from("claim_defense_outputs")
      .delete()
      .eq("package_id", packageId);
    throwIf(error, "deleteDefenseOutputs");
  },

  // ===== SETTINGS =====
  async getSetting(key: string): Promise<string | undefined> {
    const { data, error } = await supabaseAdmin
      .from("settings")
      .select()
      .eq("key", key)
      .maybeSingle();
    throwIf(error, "getSetting");
    return data?.value as string | undefined;
  },

  async setSetting(key: string, value: string) {
    const { error } = await supabaseAdmin
      .from("settings")
      .upsert({ key, value }, { onConflict: "key" });
    throwIf(error, "setSetting");
  },

  toPublicUser,
};
