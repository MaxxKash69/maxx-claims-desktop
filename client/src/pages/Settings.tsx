import { useState } from "react";
import { useQuery, useMutation } from "@tanstack/react-query";
import { apiRequest, queryClient } from "@/lib/queryClient";
import { useAuth, type PublicUser } from "@/lib/auth";
import { useToast } from "@/hooks/use-toast";
import { Plus, Trash2, Save, Loader2 } from "lucide-react";
import logoUrl from "@/assets/maxx_logo.png";

export default function SettingsPage() {
  const { user, refresh } = useAuth();

  return (
    <div className="p-4 md:p-8 max-w-3xl mx-auto space-y-8">
      <div>
        <div className="text-xs uppercase tracking-[0.22em] text-muted-foreground accent-bar">Settings</div>
        <h1 className="text-xl font-bold mt-1">Account &amp; integrations</h1>
      </div>

      <ProfileSection user={user!} onSaved={refresh} />
      <PasswordSection />
      <MapTilerSection />
      {user?.role === "owner" && <UsersSection />}
      <BrandingSection />
    </div>
  );
}

function Section({ title, children, description }: { title: string; description?: string; children: any }) {
  return (
    <section className="border border-border rounded-lg bg-card p-5">
      <div className="text-xs uppercase tracking-[0.22em] text-muted-foreground accent-bar mb-1">{title}</div>
      {description && <div className="text-xs text-muted-foreground mb-4">{description}</div>}
      <div>{children}</div>
    </section>
  );
}

const inputC = "w-full bg-background border border-border rounded-md px-3 py-2 text-sm focus:outline-none focus:border-primary focus:ring-1 focus:ring-primary";

function ProfileSection({ user, onSaved }: { user: PublicUser; onSaved: () => void }) {
  const [name, setName] = useState(user.name);
  const { toast } = useToast();
  const mut = useMutation({
    mutationFn: async () => apiRequest("PATCH", `/api/users/${user.id}`, { name }),
    onSuccess: async () => {
      await onSaved();
      toast({ title: "Profile updated" });
    },
    onError: (e: any) => toast({ title: "Save failed", description: e?.body?.message || e?.message, variant: "destructive" }),
  });
  return (
    <Section title="Profile">
      <label className="block mb-3">
        <span className="text-xs uppercase tracking-wider text-muted-foreground mb-1 block">Name</span>
        <input className={inputC} value={name} onChange={(e) => setName(e.target.value)} data-testid="input-profile-name" />
      </label>
      <label className="block mb-4">
        <span className="text-xs uppercase tracking-wider text-muted-foreground mb-1 block">Email</span>
        <input className={inputC} value={user.email} disabled />
      </label>
      <button
        onClick={() => mut.mutate()}
        disabled={mut.isPending || name === user.name}
        className="inline-flex items-center gap-2 bg-primary text-primary-foreground rounded-md px-4 py-2 text-sm font-semibold disabled:opacity-50"
        data-testid="button-save-profile"
      >
        {mut.isPending ? <Loader2 className="h-3.5 w-3.5 animate-spin" /> : <Save className="h-3.5 w-3.5" />} Save
      </button>
    </Section>
  );
}

function PasswordSection() {
  const [current, setCurrent] = useState("");
  const [next, setNext] = useState("");
  const { toast } = useToast();
  const mut = useMutation({
    mutationFn: async () => apiRequest("POST", "/api/auth/change-password", { currentPassword: current, newPassword: next }),
    onSuccess: () => {
      setCurrent(""); setNext("");
      toast({ title: "Password changed" });
    },
    onError: (e: any) => toast({ title: "Couldn't change password", description: e?.body?.message || e?.message, variant: "destructive" }),
  });
  return (
    <Section title="Change Password">
      <div className="grid grid-cols-1 md:grid-cols-2 gap-3 mb-3">
        <label className="block">
          <span className="text-xs uppercase tracking-wider text-muted-foreground mb-1 block">Current password</span>
          <input type="password" className={inputC} value={current} onChange={(e) => setCurrent(e.target.value)} data-testid="input-current-password" />
        </label>
        <label className="block">
          <span className="text-xs uppercase tracking-wider text-muted-foreground mb-1 block">New password</span>
          <input type="password" className={inputC} value={next} onChange={(e) => setNext(e.target.value)} data-testid="input-new-password" />
        </label>
      </div>
      <button
        onClick={() => mut.mutate()}
        disabled={mut.isPending || !current || !next}
        className="inline-flex items-center gap-2 bg-primary text-primary-foreground rounded-md px-4 py-2 text-sm font-semibold disabled:opacity-50"
        data-testid="button-change-password"
      >
        {mut.isPending ? <Loader2 className="h-3.5 w-3.5 animate-spin" /> : <Save className="h-3.5 w-3.5" />} Update Password
      </button>
    </Section>
  );
}

function MapTilerSection() {
  const { data } = useQuery<{ maptiler_key: string }>({ queryKey: ["/api/settings"] });
  const [token, setToken] = useState("");
  const [seeded, setSeeded] = useState(false);
  const { toast } = useToast();
  const { user } = useAuth();

  if (!seeded && data) {
    setToken(data.maptiler_key || "");
    setSeeded(true);
  }

  const mut = useMutation({
    mutationFn: async () => apiRequest("PUT", "/api/settings", { maptiler_key: token.trim() }),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ["/api/settings"] });
      toast({ title: "MapTiler key saved" });
    },
    onError: (e: any) => toast({ title: "Save failed", description: e?.body?.message || e?.message, variant: "destructive" }),
  });

  const canEdit = user?.role === "owner";

  return (
    <Section title="MapTiler" description="Used for the map view, geocoding addresses, and dropping pins.">
      <label className="block mb-1">
        <span className="text-xs uppercase tracking-wider text-muted-foreground mb-1 block">MapTiler API Key</span>
        <input
          className={inputC + " font-mono"}
          value={token}
          onChange={(e) => setToken(e.target.value)}
          placeholder="your MapTiler key…"
          disabled={!canEdit}
          data-testid="input-maptiler-key"
        />
      </label>
      <p className="text-xs text-muted-foreground mb-3">Get a free key at maptiler.com — no card required, 100k loads/month free tier</p>
      {!canEdit && <p className="text-xs text-muted-foreground">Ask the owner to set this.</p>}
      {canEdit && (
        <button
          onClick={() => mut.mutate()}
          disabled={mut.isPending}
          className="inline-flex items-center gap-2 bg-primary text-primary-foreground rounded-md px-4 py-2 text-sm font-semibold disabled:opacity-50"
          data-testid="button-save-maptiler"
        >
          {mut.isPending ? <Loader2 className="h-3.5 w-3.5 animate-spin" /> : <Save className="h-3.5 w-3.5" />} Save Key
        </button>
      )}
    </Section>
  );
}

function UsersSection() {
  const { data, refetch } = useQuery<{ users: PublicUser[] }>({ queryKey: ["/api/users"] });
  const [showAdd, setShowAdd] = useState(false);
  const [form, setForm] = useState({ name: "", email: "", password: "", role: "crew" as "owner" | "crew" | "adjuster" });
  const { toast } = useToast();
  const { user } = useAuth();

  const add = useMutation({
    mutationFn: async () => apiRequest("POST", "/api/auth/register", form),
    onSuccess: () => {
      setShowAdd(false);
      setForm({ name: "", email: "", password: "", role: "crew" });
      toast({ title: "User added", description: "Tell them their initial password." });
      refetch();
    },
    onError: (e: any) => toast({ title: "Add failed", description: e?.body?.message || e?.message, variant: "destructive" }),
  });

  const del = useMutation({
    mutationFn: async (id: string) => apiRequest("DELETE", `/api/users/${id}`),
    onSuccess: () => { toast({ title: "User removed" }); refetch(); },
  });

  const updateRole = useMutation({
    mutationFn: async ({ id, role }: { id: string; role: string }) => apiRequest("PATCH", `/api/users/${id}`, { role }),
    onSuccess: () => refetch(),
  });

  return (
    <Section title="Users">
      <div className="space-y-2 mb-4">
        {data?.users?.map((u) => (
          <div key={u.id} className="flex items-center justify-between gap-3 border border-border rounded-md p-3">
            <div className="min-w-0">
              <div className="font-semibold text-sm truncate">{u.name}</div>
              <div className="text-xs text-muted-foreground truncate">{u.email}</div>
            </div>
            <div className="flex items-center gap-2">
              <select
                value={u.role}
                onChange={(e) => updateRole.mutate({ id: u.id, role: e.target.value })}
                className="text-xs bg-background border border-border rounded px-2 py-1"
                disabled={u.id === user?.id}
              >
                <option value="owner">Owner</option>
                <option value="crew">Crew</option>
                <option value="adjuster">Adjuster</option>
              </select>
              {u.id !== user?.id && (
                <button onClick={() => { if (confirm(`Delete ${u.name}?`)) del.mutate(u.id); }} className="p-1.5 text-destructive hover-elevate rounded">
                  <Trash2 className="h-3.5 w-3.5" />
                </button>
              )}
            </div>
          </div>
        ))}
      </div>

      {!showAdd ? (
        <button onClick={() => setShowAdd(true)} className="inline-flex items-center gap-2 border border-border rounded-md px-3 py-2 text-sm hover-elevate" data-testid="button-add-user">
          <Plus className="h-3.5 w-3.5" /> Invite User
        </button>
      ) : (
        <div className="border border-border rounded-md p-4 space-y-2 bg-background">
          <div className="grid grid-cols-2 gap-2">
            <input className={inputC} placeholder="Name" value={form.name} onChange={(e) => setForm({ ...form, name: e.target.value })} />
            <input className={inputC} placeholder="Email" value={form.email} onChange={(e) => setForm({ ...form, email: e.target.value })} />
            <input type="password" className={inputC} placeholder="Initial password" value={form.password} onChange={(e) => setForm({ ...form, password: e.target.value })} />
            <select className={inputC} value={form.role} onChange={(e) => setForm({ ...form, role: e.target.value as any })}>
              <option value="owner">Owner</option>
              <option value="crew">Crew</option>
              <option value="adjuster">Adjuster</option>
            </select>
          </div>
          <div className="flex gap-2">
            <button onClick={() => add.mutate()} disabled={add.isPending} className="bg-primary text-primary-foreground rounded-md px-4 py-2 text-sm font-semibold disabled:opacity-50">
              {add.isPending ? "Adding…" : "Add User"}
            </button>
            <button onClick={() => setShowAdd(false)} className="px-4 py-2 text-sm rounded-md border border-border hover-elevate">Cancel</button>
          </div>
        </div>
      )}
    </Section>
  );
}

function BrandingSection() {
  const swatches: { name: string; hex: string }[] = [
    { name: "Black", hex: "#040303" },
    { name: "Sky Blue", hex: "#5BD5E9" },
    { name: "Neon Pink", hex: "#D0097A" },
    { name: "Lime", hex: "#8EC613" },
    { name: "Deep Aqua", hex: "#288BA2" },
    { name: "Neon Mint", hex: "#D5F87D" },
    { name: "White", hex: "#FFFFFF" },
  ];
  return (
    <Section title="Branding" description="Read-only reference of the Maxx brand kit used throughout the app.">
      <div className="flex items-center gap-4 mb-4">
        <div className="bg-brand-black rounded-md p-3 flex items-center gap-3">
          <img src={logoUrl} alt="Maxx" className="h-10 w-10 object-contain" />
          <div className="text-white">
            <div className="font-bold tracking-wide">MAXX</div>
            <div className="text-[10px] uppercase tracking-[0.18em] opacity-60">Roofing &amp; Construction</div>
          </div>
        </div>
      </div>
      <div className="grid grid-cols-3 md:grid-cols-7 gap-2">
        {swatches.map((s) => (
          <div key={s.name} className="text-center">
            <div className="aspect-square rounded-md border border-border" style={{ background: s.hex }} />
            <div className="text-[10px] uppercase tracking-wider text-muted-foreground mt-1.5">{s.name}</div>
            <div className="text-[10px] font-mono">{s.hex}</div>
          </div>
        ))}
      </div>
    </Section>
  );
}
