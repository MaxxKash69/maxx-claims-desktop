import { useState, useRef } from "react";
import { useQuery, useMutation } from "@tanstack/react-query";
import { useLocation, Link } from "wouter";
import { apiRequest, queryClient } from "@/lib/queryClient";
import {
  ArrowLeft, Edit, Trash2, Upload, FileText, MapPin, Image as ImageIcon,
  StickyNote, Camera, Mail, Phone, X, ExternalLink, Loader2, MapPinned, ShieldCheck,
} from "lucide-react";
import type { Claim, Photo } from "@/lib/types";
import { STATUS_LABELS, STATUS_PILL_CLASS, fmtMoney, fmtMoneyDelta, CARRIERS } from "@/lib/types";
import { MapView } from "@/components/Map";
import { useAuth } from "@/lib/auth";
import { useToast } from "@/hooks/use-toast";

const TABS = ["Map", "Adjuster Report", "Supplement", "Photos", "Notes"] as const;
type Tab = (typeof TABS)[number];

// Files now live in Supabase Storage behind private buckets. The API returns a
// short-lived signed URL ({ url }) which we fetch (with the bearer token) and
// bind to <img>/<iframe>. useQuery caches the signed URL and refetches when the
// component remounts; the 1h TTL comfortably outlives a normal viewing session.
function useSignedUrl(apiPath: string | null) {
  return useQuery({
    queryKey: ["signed-url", apiPath],
    enabled: !!apiPath,
    // Refetch a fresh signed URL every ~50 min so it never expires mid-session.
    staleTime: 50 * 60 * 1000,
    queryFn: async () => {
      const res = await apiRequest("GET", apiPath!);
      const body = await res.json();
      return (body?.url as string) || "";
    },
  });
}

function SignedImg({ apiPath, alt, className }: { apiPath: string; alt?: string; className?: string }) {
  const { data: url, isLoading } = useSignedUrl(apiPath);
  if (isLoading || !url) {
    return <div className={`animate-pulse bg-muted ${className || ""}`} data-testid="img-loading" />;
  }
  return <img src={url} alt={alt || ""} className={className} />;
}

export default function ClaimDetailPage({ id }: { id: string }) {
  const [tab, setTab] = useState<Tab>("Map");
  const [editing, setEditing] = useState(false);
  const [, navigate] = useLocation();
  const { user } = useAuth();
  const { toast } = useToast();

  const { data, isLoading } = useQuery<{ claim: Claim; photos: Photo[] }>({
    queryKey: ["/api/claims", id],
  });

  const deleteMut = useMutation({
    mutationFn: async () => apiRequest("DELETE", `/api/claims/${id}`),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ["/api/claims"] });
      toast({ title: "Claim deleted" });
      navigate("/");
    },
  });

  const geocodeMut = useMutation({
    mutationFn: async () => apiRequest("POST", `/api/claims/${id}/geocode`),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ["/api/claims", id] });
      toast({ title: "Address geocoded", description: "Pin updated on the map." });
    },
    onError: (e: any) => toast({ title: "Geocoding failed", description: e?.body?.message || e?.message, variant: "destructive" }),
  });

  if (isLoading) return <div className="p-8 flex items-center gap-2 text-muted-foreground"><Loader2 className="h-4 w-4 animate-spin" /> Loading…</div>;
  if (!data?.claim) return <div className="p-8">Claim not found. <Link href="/" className="text-primary underline">Back</Link></div>;
  const c = data.claim;
  const photos = data.photos || [];
  const additional = c.additionalRecovery;

  return (
    <div className="p-4 md:p-8 max-w-[1400px] mx-auto">
      <div className="mb-6 flex flex-wrap items-end justify-between gap-3">
        <div>
          <Link href="/" className="text-xs uppercase tracking-wider text-muted-foreground hover:text-primary flex items-center gap-1 mb-2">
            <ArrowLeft className="h-3 w-3" /> Back to Desktop
          </Link>
          <div className="text-xs uppercase tracking-[0.22em] text-muted-foreground accent-bar">Claim</div>
          <h1 className="text-2xl font-bold mt-1" data-testid="text-claim-title">{c.insuredName}</h1>
          <div className="text-sm text-muted-foreground">{c.propertyAddress}{c.propertyCity ? `, ${c.propertyCity}` : ""}{c.propertyState ? `, ${c.propertyState}` : ""}{c.propertyZip ? ` ${c.propertyZip}` : ""}</div>
        </div>
        <div className="flex items-center gap-3">
          <Link
            href={`/claims/${c.id}/defense`}
            data-testid="link-claim-defense"
            className="flex items-center gap-2 rounded-md bg-primary text-primary-foreground px-3 py-2 text-sm font-semibold hover-elevate"
          >
            <ShieldCheck className="h-4 w-4" /> Claim Defense
          </Link>
          <span className={`pill ${STATUS_PILL_CLASS[c.status] || "pill-new"} text-sm`}>{STATUS_LABELS[c.status] || c.status}</span>
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-5 gap-6">
        {/* Left column */}
        <div className="lg:col-span-2 space-y-4">
          {editing ? (
            <ClaimEditForm claim={c} onClose={() => setEditing(false)} />
          ) : (
            <ClaimMetaCard c={c} />
          )}

          <FinancialsCard c={c} />

          <div className="grid grid-cols-2 gap-2">
            <button onClick={() => setEditing((v) => !v)} className="flex items-center justify-center gap-2 rounded-md border border-border px-3 py-2.5 text-sm hover-elevate" data-testid="button-edit">
              <Edit className="h-4 w-4" /> {editing ? "Cancel" : "Edit"}
            </button>
            <button onClick={() => geocodeMut.mutate()} disabled={geocodeMut.isPending} className="flex items-center justify-center gap-2 rounded-md border border-border px-3 py-2.5 text-sm hover-elevate disabled:opacity-50" data-testid="button-geocode">
              {geocodeMut.isPending ? <Loader2 className="h-4 w-4 animate-spin" /> : <MapPinned className="h-4 w-4" />} Geocode
            </button>
            <UploadReportButton claimId={c.id} />
            <button
              disabled
              title="Coming soon — supplement generation runs in the agent terminal."
              className="flex items-center justify-center gap-2 rounded-md border border-border px-3 py-2.5 text-sm opacity-50 cursor-not-allowed"
            >
              <FileText className="h-4 w-4" /> Generate Supplement
            </button>
            {user?.role === "owner" && (
              <button
                onClick={() => { if (confirm("Delete this claim and all photos?")) deleteMut.mutate(); }}
                className="col-span-2 flex items-center justify-center gap-2 rounded-md border border-destructive/40 text-destructive px-3 py-2.5 text-sm hover:bg-destructive/10"
                data-testid="button-delete"
              >
                <Trash2 className="h-4 w-4" /> Delete Claim
              </button>
            )}
          </div>
        </div>

        {/* Right column */}
        <div className="lg:col-span-3">
          <div className="border border-border rounded-lg bg-card overflow-hidden">
            <div className="border-b border-border flex overflow-x-auto">
              {TABS.map((t) => (
                <button
                  key={t}
                  onClick={() => setTab(t)}
                  data-testid={`tab-${t.toLowerCase().replace(/\s+/g, "-")}`}
                  className={`px-4 py-3 text-sm font-medium whitespace-nowrap transition border-b-2 ${
                    tab === t ? "border-primary text-primary" : "border-transparent text-muted-foreground hover:text-foreground"
                  }`}
                >
                  {tabIcon(t)}
                  <span className="ml-1.5">{t}</span>
                </button>
              ))}
            </div>
            <div className="p-4 md:p-5">
              {tab === "Map" && <MapTab c={c} />}
              {tab === "Adjuster Report" && <ReportTab c={c} />}
              {tab === "Supplement" && <SupplementTab c={c} />}
              {tab === "Photos" && <PhotosTab claimId={c.id} photos={photos} />}
              {tab === "Notes" && <NotesTab c={c} />}
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}

function tabIcon(t: Tab) {
  const cls = "inline h-4 w-4 -mt-0.5";
  if (t === "Map") return <MapPin className={cls} />;
  if (t === "Adjuster Report") return <FileText className={cls} />;
  if (t === "Supplement") return <FileText className={cls} />;
  if (t === "Photos") return <ImageIcon className={cls} />;
  return <StickyNote className={cls} />;
}

function ClaimMetaCard({ c }: { c: Claim }) {
  return (
    <div className="border border-border rounded-lg bg-card p-4 text-sm">
      <div className="text-xs uppercase tracking-[0.22em] text-muted-foreground accent-bar mb-3">Claim Info</div>
      <dl className="space-y-2">
        <Row label="Carrier" value={c.carrier} />
        <Row label="Claim #" value={c.claimNumber || "—"} mono />
        <Row label="Policy #" value={c.policyNumber || "—"} mono />
        <Row label="Date of loss" value={c.dateOfLoss || "—"} />
        <Row label="Type of loss" value={c.typeOfLoss || "—"} />
      </dl>
      <div className="border-t border-border mt-4 pt-3">
        <div className="text-xs uppercase tracking-[0.22em] text-muted-foreground accent-bar mb-3">Adjuster</div>
        <dl className="space-y-2">
          <Row label="Name" value={c.adjusterName || "—"} />
          <Row label="Email" value={c.adjusterEmail ? <a href={`mailto:${c.adjusterEmail}`} className="text-primary hover:underline inline-flex items-center gap-1"><Mail className="h-3 w-3" />{c.adjusterEmail}</a> : "—"} />
          <Row label="Phone" value={c.adjusterPhone ? <a href={`tel:${c.adjusterPhone}`} className="text-primary hover:underline inline-flex items-center gap-1"><Phone className="h-3 w-3" />{c.adjusterPhone}</a> : "—"} />
        </dl>
      </div>
    </div>
  );
}

function Row({ label, value, mono }: { label: string; value: any; mono?: boolean }) {
  return (
    <div className="flex justify-between gap-3 items-baseline">
      <dt className="text-[11px] uppercase tracking-wider text-muted-foreground">{label}</dt>
      <dd className={`text-sm text-right ${mono ? "font-mono" : ""}`}>{value}</dd>
    </div>
  );
}

function FinancialsCard({ c }: { c: Claim }) {
  const additional = c.additionalRecovery;
  const isPos = (additional ?? 0) > 0;
  return (
    <div className="border border-border rounded-lg bg-card p-4">
      <div className="text-xs uppercase tracking-[0.22em] text-muted-foreground accent-bar mb-3">Financials</div>
      <div className="grid grid-cols-2 gap-3">
        <Stat label="Carrier RCV" value={fmtMoney(c.carrierRcv)} />
        <Stat label="Carrier ACV" value={fmtMoney(c.carrierAcv)} />
        <Stat label="Deductible" value={fmtMoney(c.deductible)} />
        <Stat label="Net claim" value={fmtMoney(c.netClaim)} />
        <Stat label="Revised RCV" value={fmtMoney(c.revisedRcv)} />
        <Stat label="Δ Recovery" value={additional == null ? "—" : fmtMoneyDelta(additional)} tone={additional == null ? undefined : isPos ? "lime" : "pink"} />
      </div>
    </div>
  );
}

function Stat({ label, value, tone }: { label: string; value: string; tone?: "lime" | "pink" }) {
  return (
    <div>
      <div className="text-[10px] uppercase tracking-wider text-muted-foreground mb-0.5">{label}</div>
      <div className={`font-bold text-base ${tone === "lime" ? "text-[hsl(78_82%_43%)]" : tone === "pink" ? "text-primary" : ""}`}>{value}</div>
    </div>
  );
}

function MapTab({ c }: { c: Claim }) {
  if (c.latitude == null || c.longitude == null) {
    return (
      <div className="border border-dashed border-border rounded-md p-8 text-center text-sm text-muted-foreground">
        No coordinates yet. Use the <span className="text-foreground font-semibold">Geocode</span> button on the left to drop a pin from the address.
      </div>
    );
  }
  return (
    <MapView
      pins={[{ id: c.id, lat: c.latitude, lng: c.longitude, label: c.insuredName, status: c.status }]}
      center={[c.longitude, c.latitude]}
      zoom={14}
      className="h-[420px] w-full rounded-md overflow-hidden border border-border"
    />
  );
}

function ReportTab({ c }: { c: Claim }) {
  const key = c.adjusterReportPath || null;
  const filename = key ? key.split(/[\\/]/).pop()! : "";
  const apiPath = key ? `/api/reports?key=${encodeURIComponent(key)}` : null;
  const { data: url, isLoading } = useSignedUrl(apiPath);
  const isPdf = /\.pdf$/i.test(filename);
  if (!key) {
    return <div className="text-sm text-muted-foreground border border-dashed border-border rounded-md p-8 text-center">No adjuster report uploaded. Use the "Upload Report" button on the left.</div>;
  }
  if (isLoading || !url) {
    return <div className="h-[60vh] w-full rounded-md border border-border animate-pulse bg-muted" data-testid="report-loading" />;
  }
  return (
    <div className="space-y-3">
      <div className="flex items-center justify-between gap-2 text-sm">
        <div className="font-mono text-xs text-muted-foreground truncate">{filename}</div>
        <a href={url} target="_blank" rel="noreferrer" className="text-primary hover:underline inline-flex items-center gap-1" data-testid="link-open-report">
          Open <ExternalLink className="h-3 w-3" />
        </a>
      </div>
      {isPdf ? (
        <iframe src={url} className="w-full h-[60vh] rounded-md border border-border bg-white" title="Adjuster report" />
      ) : (
        <img src={url} alt="Report" className="w-full rounded-md border border-border max-h-[60vh] object-contain bg-white" />
      )}
    </div>
  );
}

function SupplementTab({ c }: { c: Claim }) {
  if (!c.supplementPdfPath) {
    return (
      <div className="text-sm text-muted-foreground border border-dashed border-border rounded-md p-8 text-center space-y-2">
        <div>No supplement generated yet.</div>
        <div className="text-xs">Run the Maxx Supplement Agent in the terminal to produce a PDF; place the file path here once available.</div>
      </div>
    );
  }
  const key = c.supplementPdfPath;
  const filename = key.split(/[\\/]/).pop()!;
  const { data: url, isLoading } = useSignedUrl(`/api/reports?key=${encodeURIComponent(key)}`);
  if (isLoading || !url) {
    return <div className="h-[60vh] w-full rounded-md border border-border animate-pulse bg-muted" data-testid="supplement-loading" />;
  }
  return (
    <div className="space-y-3">
      <div className="text-sm flex justify-between"><div className="font-mono text-xs text-muted-foreground">{filename}</div><a href={url} target="_blank" rel="noreferrer" className="text-primary hover:underline">Open</a></div>
      <iframe src={url} className="w-full h-[60vh] rounded-md border border-border bg-white" />
    </div>
  );
}

function PhotosTab({ claimId, photos }: { claimId: string; photos: Photo[] }) {
  const [filter, setFilter] = useState<string>("all");
  const [lightbox, setLightbox] = useState<Photo | null>(null);
  const { toast } = useToast();
  const fileInput = useRef<HTMLInputElement>(null);
  const cameraInput = useRef<HTMLInputElement>(null);

  const filtered = photos.filter((p) => filter === "all" || (p.category || "damage") === filter);

  const uploadMut = useMutation({
    mutationFn: async (files: File[]) => {
      const fd = new FormData();
      files.forEach((f) => fd.append("photos", f));
      fd.append("category", filter === "all" ? "damage" : filter);
      return apiRequest("POST", `/api/claims/${claimId}/photos`, fd);
    },
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ["/api/claims", claimId] });
      toast({ title: "Photos uploaded" });
    },
    onError: (e: any) => toast({ title: "Upload failed", description: e?.message, variant: "destructive" }),
  });

  const onPick = (files: FileList | null) => {
    if (!files || !files.length) return;
    uploadMut.mutate(Array.from(files));
  };

  return (
    <div>
      <div className="flex items-center justify-between gap-2 mb-3 flex-wrap">
        <div className="flex gap-1 flex-wrap">
          {["all", "damage", "overview", "evidence", "measurement", "other"].map((cat) => (
            <button
              key={cat}
              onClick={() => setFilter(cat)}
              data-testid={`filter-${cat}`}
              className={`text-xs uppercase tracking-wider px-3 py-1.5 rounded-full border transition ${
                filter === cat ? "bg-primary text-primary-foreground border-primary" : "border-border text-muted-foreground hover:text-foreground"
              }`}
            >
              {cat}
            </button>
          ))}
        </div>
        <div className="flex gap-2">
          <button onClick={() => cameraInput.current?.click()} className="text-sm flex items-center gap-1.5 px-3 py-2 border border-border rounded-md hover-elevate" data-testid="button-take-photo">
            <Camera className="h-4 w-4" /> Take
          </button>
          <button onClick={() => fileInput.current?.click()} className="text-sm flex items-center gap-1.5 px-3 py-2 border border-border rounded-md hover-elevate" data-testid="button-add-photos">
            <Upload className="h-4 w-4" /> Add
          </button>
          <input ref={fileInput} type="file" accept="image/*" multiple hidden onChange={(e) => onPick(e.target.files)} />
          <input ref={cameraInput} type="file" accept="image/*" capture="environment" multiple hidden onChange={(e) => onPick(e.target.files)} />
        </div>
      </div>
      {uploadMut.isPending && <div className="text-xs text-muted-foreground mb-2 flex items-center gap-2"><Loader2 className="h-3 w-3 animate-spin" /> Uploading…</div>}

      {filtered.length === 0 ? (
        <div className="border border-dashed border-border rounded-md p-10 text-center text-sm text-muted-foreground">
          No photos in this category yet.
        </div>
      ) : (
        <div className="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-3">
          {filtered.map((p) => (
            <button
              key={p.id}
              onClick={() => setLightbox(p)}
              data-testid={`photo-${p.id}`}
              className="group relative aspect-square overflow-hidden rounded-md border border-border bg-muted"
            >
              <SignedImg apiPath={`/api/photos/${p.id}`} alt={p.caption || ""} className="w-full h-full object-cover transition group-hover:scale-105" />
              <div className="absolute inset-x-0 bottom-0 bg-gradient-to-t from-black/70 to-transparent p-2 text-[10px] text-white">
                <div className="uppercase tracking-wider">{p.category || "damage"}</div>
                {p.caption && <div className="truncate">{p.caption}</div>}
              </div>
            </button>
          ))}
        </div>
      )}

      {lightbox && (
        <div className="fixed inset-0 bg-black/80 z-50 flex items-center justify-center p-4" onClick={() => setLightbox(null)}>
          <button className="absolute top-4 right-4 text-white p-2" onClick={() => setLightbox(null)}><X className="h-5 w-5" /></button>
          <SignedImg apiPath={`/api/photos/${lightbox.id}`} alt="" className="max-h-[90vh] max-w-full object-contain rounded" />
        </div>
      )}
    </div>
  );
}

function NotesTab({ c }: { c: Claim }) {
  const [v, setV] = useState(c.notes || "");
  const [saved, setSaved] = useState<"idle" | "saving" | "saved">("idle");
  const debounceRef = useRef<NodeJS.Timeout>();

  const onChange = (val: string) => {
    setV(val);
    setSaved("saving");
    if (debounceRef.current) clearTimeout(debounceRef.current);
    debounceRef.current = setTimeout(async () => {
      try {
        await apiRequest("PATCH", `/api/claims/${c.id}`, { notes: val });
        queryClient.invalidateQueries({ queryKey: ["/api/claims", c.id] });
        setSaved("saved");
        setTimeout(() => setSaved("idle"), 1500);
      } catch {
        setSaved("idle");
      }
    }, 800);
  };

  return (
    <div>
      <div className="flex justify-between mb-2 items-center text-xs text-muted-foreground">
        <span>Markdown supported. Autosaves as you type.</span>
        <span data-testid="status-notes-save">{saved === "saving" ? "Saving…" : saved === "saved" ? "Saved ✓" : ""}</span>
      </div>
      <textarea
        value={v}
        onChange={(e) => onChange(e.target.value)}
        rows={14}
        data-testid="textarea-claim-notes"
        className="w-full font-mono text-sm bg-card border border-border rounded-md p-3 focus:outline-none focus:border-primary focus:ring-1 focus:ring-primary"
        placeholder="Type notes about this claim…"
      />
    </div>
  );
}

function UploadReportButton({ claimId }: { claimId: string }) {
  const ref = useRef<HTMLInputElement>(null);
  const { toast } = useToast();
  const mut = useMutation({
    mutationFn: async (file: File) => {
      const fd = new FormData();
      fd.append("file", file);
      return apiRequest("POST", `/api/claims/${claimId}/report`, fd);
    },
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ["/api/claims", claimId] });
      toast({ title: "Report uploaded" });
    },
    onError: (e: any) => toast({ title: "Upload failed", description: e?.message, variant: "destructive" }),
  });
  return (
    <>
      <button onClick={() => ref.current?.click()} className="flex items-center justify-center gap-2 rounded-md border border-border px-3 py-2.5 text-sm hover-elevate" data-testid="button-upload-report">
        {mut.isPending ? <Loader2 className="h-4 w-4 animate-spin" /> : <Upload className="h-4 w-4" />} Upload Report
      </button>
      <input ref={ref} type="file" accept="application/pdf,image/*" hidden onChange={(e) => {
        const f = e.target.files?.[0]; if (f) mut.mutate(f);
      }} />
    </>
  );
}

function ClaimEditForm({ claim, onClose }: { claim: Claim; onClose: () => void }) {
  const [f, setF] = useState(claim);
  const { toast } = useToast();
  const mut = useMutation({
    mutationFn: async () => apiRequest("PATCH", `/api/claims/${claim.id}`, f),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ["/api/claims", claim.id] });
      queryClient.invalidateQueries({ queryKey: ["/api/claims"] });
      toast({ title: "Claim saved" });
      onClose();
    },
  });
  const num = (v: any) => (v === "" || v == null ? null : Number(v));
  const upd = (k: keyof Claim, v: any) => setF({ ...f, [k]: v });
  const I = "w-full bg-background border border-border rounded-md px-2.5 py-1.5 text-sm focus:outline-none focus:border-primary";
  return (
    <div className="border border-border rounded-lg bg-card p-4 space-y-2 text-sm">
      <div className="text-xs uppercase tracking-[0.22em] text-muted-foreground accent-bar mb-2">Edit Claim</div>
      <label className="block">Insured<input className={I} value={f.insuredName} onChange={(e) => upd("insuredName", e.target.value)} /></label>
      <label className="block">Carrier
        <input list="carriers-edit" className={I} value={f.carrier} onChange={(e) => upd("carrier", e.target.value)} />
        <datalist id="carriers-edit">{CARRIERS.map((x) => <option key={x} value={x} />)}</datalist>
      </label>
      <div className="grid grid-cols-2 gap-2">
        <label className="block">Claim #<input className={I + " font-mono"} value={f.claimNumber || ""} onChange={(e) => upd("claimNumber", e.target.value)} /></label>
        <label className="block">Policy #<input className={I + " font-mono"} value={f.policyNumber || ""} onChange={(e) => upd("policyNumber", e.target.value)} /></label>
      </div>
      <label className="block">Address<input className={I} value={f.propertyAddress} onChange={(e) => upd("propertyAddress", e.target.value)} /></label>
      <div className="grid grid-cols-3 gap-2">
        <label>City<input className={I} value={f.propertyCity || ""} onChange={(e) => upd("propertyCity", e.target.value)} /></label>
        <label>State<input className={I} value={f.propertyState || ""} onChange={(e) => upd("propertyState", e.target.value)} /></label>
        <label>Zip<input className={I} value={f.propertyZip || ""} onChange={(e) => upd("propertyZip", e.target.value)} /></label>
      </div>
      <div className="grid grid-cols-2 gap-2">
        <label>Date of loss<input className={I} value={f.dateOfLoss || ""} onChange={(e) => upd("dateOfLoss", e.target.value)} /></label>
        <label>Status
          <select className={I} value={f.status} onChange={(e) => upd("status", e.target.value)}>
            {Object.entries(STATUS_LABELS).map(([k, v]) => <option key={k} value={k}>{v}</option>)}
          </select>
        </label>
      </div>
      <div className="grid grid-cols-2 gap-2">
        <label>Carrier RCV<input className={I} value={f.carrierRcv ?? ""} onChange={(e) => upd("carrierRcv", num(e.target.value))} /></label>
        <label>Carrier ACV<input className={I} value={f.carrierAcv ?? ""} onChange={(e) => upd("carrierAcv", num(e.target.value))} /></label>
        <label>Deductible<input className={I} value={f.deductible ?? ""} onChange={(e) => upd("deductible", num(e.target.value))} /></label>
        <label>Net claim<input className={I} value={f.netClaim ?? ""} onChange={(e) => upd("netClaim", num(e.target.value))} /></label>
        <label>Revised RCV<input className={I} value={f.revisedRcv ?? ""} onChange={(e) => upd("revisedRcv", num(e.target.value))} /></label>
        <label>Δ Recovery<input className={I} value={f.additionalRecovery ?? ""} onChange={(e) => upd("additionalRecovery", num(e.target.value))} /></label>
      </div>
      <div className="flex gap-2 pt-2">
        <button onClick={() => mut.mutate()} className="flex-1 bg-primary text-primary-foreground rounded-md py-2 font-semibold glow-pink" data-testid="button-save-edit">
          {mut.isPending ? "Saving…" : "Save"}
        </button>
        <button onClick={onClose} className="px-3 py-2 rounded-md border border-border text-sm hover-elevate">Cancel</button>
      </div>
    </div>
  );
}
