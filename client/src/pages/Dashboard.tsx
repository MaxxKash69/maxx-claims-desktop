import { useMemo, useState } from "react";
import { useQuery } from "@tanstack/react-query";
import { Link } from "wouter";
import { Search, LayoutGrid, List, Map as MapIcon, Plus, ImageIcon, ArrowRight } from "lucide-react";
import type { Claim, Photo } from "@/lib/types";
import { STATUS_LABELS, STATUS_PILL_CLASS, lastName, fmtMoney, fmtMoneyDelta } from "@/lib/types";
import { Skeleton } from "@/components/ui/skeleton";
import { MapView } from "@/components/Map";

type SortKey = "az" | "newest" | "rcv" | "additional";
type ViewMode = "grid" | "list" | "map";

export default function DashboardPage() {
  const [query, setQuery] = useState("");
  const [sort, setSort] = useState<SortKey>("az");
  const [view, setView] = useState<ViewMode>("grid");

  const { data, isLoading } = useQuery<{ claims: Claim[] }>({ queryKey: ["/api/claims"] });

  const claims = data?.claims || [];

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();
    let out = claims;
    if (q) {
      out = out.filter((c) =>
        [c.insuredName, c.propertyAddress, c.claimNumber, c.carrier, c.propertyCity]
          .filter(Boolean)
          .some((s) => (s as string).toLowerCase().includes(q)),
      );
    }
    out = [...out];
    if (sort === "az") out.sort((a, b) => lastName(a.insuredName).localeCompare(lastName(b.insuredName)));
    else if (sort === "newest") out.sort((a, b) => (b.createdAt || 0) - (a.createdAt || 0));
    else if (sort === "rcv") out.sort((a, b) => (b.carrierRcv || 0) - (a.carrierRcv || 0));
    else if (sort === "additional") out.sort((a, b) => (b.additionalRecovery || 0) - (a.additionalRecovery || 0));
    return out;
  }, [claims, query, sort]);

  return (
    <div className="p-4 md:p-8 max-w-[1400px] mx-auto">
      <div className="flex items-end justify-between gap-3 mb-6 flex-wrap">
        <div>
          <div className="text-xs uppercase tracking-[0.22em] text-muted-foreground accent-bar">Claims Desktop</div>
          <h1 className="text-xl font-bold mt-1" data-testid="text-dashboard-title">All Claims</h1>
          <div className="text-sm text-muted-foreground" data-testid="text-claim-count">
            {claims.length} {claims.length === 1 ? "claim" : "claims"}
          </div>
        </div>
      </div>

      {/* Top toolbar */}
      <div className="flex flex-col md:flex-row gap-3 mb-6">
        <div className="relative flex-1">
          <Search className="absolute left-3 top-1/2 -translate-y-1/2 h-4 w-4 text-muted-foreground" />
          <input
            type="search"
            placeholder="Search insured, address, claim #, carrier…"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            data-testid="input-search"
            className="w-full bg-card border border-border rounded-md pl-9 pr-3 py-2 text-sm focus:outline-none focus:border-primary focus:ring-1 focus:ring-primary"
          />
        </div>
        <div className="flex gap-2">
          <select
            value={sort}
            onChange={(e) => setSort(e.target.value as SortKey)}
            data-testid="select-sort"
            className="bg-card border border-border rounded-md px-3 py-2 text-sm focus:outline-none focus:border-primary"
          >
            <option value="az">Sort: A–Z</option>
            <option value="newest">Newest</option>
            <option value="rcv">Highest RCV</option>
            <option value="additional">Highest Δ Recovery</option>
          </select>
          <div className="inline-flex border border-border rounded-md overflow-hidden bg-card">
            {(["grid", "list", "map"] as ViewMode[]).map((v) => (
              <button
                key={v}
                onClick={() => setView(v)}
                data-testid={`button-view-${v}`}
                className={"flex items-center justify-center px-3 text-sm gap-1 transition " + (view === v ? "bg-primary text-primary-foreground" : "hover-elevate")}
                aria-label={v}
              >
                {v === "grid" && <LayoutGrid className="h-4 w-4" />}
                {v === "list" && <List className="h-4 w-4" />}
                {v === "map" && <MapIcon className="h-4 w-4" />}
              </button>
            ))}
          </div>
        </div>
      </div>

      {isLoading ? (
        <div className="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-4 gap-4">
          {Array.from({ length: 6 }).map((_, i) => (
            <Skeleton key={i} className="h-44 rounded-lg" />
          ))}
        </div>
      ) : claims.length === 0 ? (
        <EmptyState />
      ) : filtered.length === 0 ? (
        <div className="border border-dashed border-border rounded-lg p-10 text-center text-muted-foreground">
          No matches for "{query}".
        </div>
      ) : view === "grid" ? (
        <div className="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 2xl:grid-cols-4 gap-4">
          {filtered.map((c) => <ClaimCard key={c.id} c={c} />)}
        </div>
      ) : view === "list" ? (
        <ClaimList claims={filtered} />
      ) : (
        <DashboardMap claims={filtered} />
      )}

      {/* FAB */}
      <Link
        href="/new"
        data-testid="link-new-claim-fab"
        className="fixed bottom-24 md:bottom-8 right-6 md:right-8 z-20 bg-primary text-primary-foreground rounded-full px-5 py-4 md:py-3.5 font-semibold shadow-lg glow-pink flex items-center gap-2 hover:brightness-110 transition"
      >
        <Plus className="h-5 w-5" />
        <span className="hidden md:inline">New Claim</span>
      </Link>
    </div>
  );
}

function EmptyState() {
  return (
    <div className="border border-dashed border-border rounded-lg p-12 md:p-20 text-center">
      <div className="text-xs uppercase tracking-[0.24em] text-muted-foreground mb-2 accent-bar inline-block">Empty</div>
      <h2 className="text-lg font-bold mb-2">No claims yet</h2>
      <p className="text-muted-foreground mb-6 text-sm max-w-sm mx-auto">
        Upload an adjuster report or add a claim manually. Everything you add lives in the desktop and on the map.
      </p>
      <Link
        href="/new"
        data-testid="link-empty-new"
        className="inline-flex items-center gap-2 bg-primary text-primary-foreground rounded-md px-5 py-3 font-semibold glow-pink hover:brightness-110 transition"
      >
        <Plus className="h-4 w-4" /> Add Your First Claim
      </Link>
    </div>
  );
}

function ClaimCard({ c }: { c: Claim }) {
  const { data } = useQuery<{ claim: Claim; photos: Photo[] }>({
    queryKey: ["/api/claims", c.id],
    enabled: false, // photos loaded lazily on detail; keep card light
  });
  const additional = c.additionalRecovery ?? null;
  const additionalPositive = (additional ?? 0) > 0;
  return (
    <Link href={`/claim/${c.id}`} data-testid={`card-claim-${c.id}`}>
      <div className="group bg-card border border-card-border rounded-lg p-4 transition hover:border-primary hover:shadow-[0_0_0_1px_hsl(var(--primary)/0.6),0_8px_24px_-8px_hsl(var(--primary)/0.4)] hover:-translate-y-0.5 duration-200 cursor-pointer h-full flex flex-col">
        <div className="flex items-start justify-between gap-2 mb-2">
          <div className="font-bold text-base leading-tight">{c.insuredName}</div>
          <span className={`pill ${STATUS_PILL_CLASS[c.status] || "pill-new"}`}>{STATUS_LABELS[c.status] || c.status}</span>
        </div>
        <div className="text-xs text-muted-foreground leading-snug mb-3">
          <div>{c.propertyAddress}</div>
          <div>{[c.propertyCity, c.propertyState, c.propertyZip].filter(Boolean).join(", ")}</div>
        </div>
        <div className="text-[11px] font-mono text-muted-foreground mb-3 flex items-center gap-2">
          <span className="text-foreground/80">{c.carrier}</span>
          <span>·</span>
          <span>{c.claimNumber || "—"}</span>
        </div>
        <div className="grid grid-cols-3 gap-2 mt-auto">
          <Stat label="Carrier RCV" value={fmtMoney(c.carrierRcv)} />
          <Stat label="Revised RCV" value={fmtMoney(c.revisedRcv)} />
          <Stat
            label="Δ Recovery"
            value={additional == null ? "—" : fmtMoneyDelta(additional)}
            tone={additional == null ? undefined : additionalPositive ? "lime" : "pink"}
          />
        </div>
      </div>
    </Link>
  );
}

function Stat({ label, value, tone }: { label: string; value: string; tone?: "lime" | "pink" }) {
  return (
    <div>
      <div className="text-[10px] uppercase tracking-wider text-muted-foreground mb-0.5">{label}</div>
      <div className={`font-semibold text-sm ${tone === "lime" ? "text-[hsl(78_82%_43%)]" : tone === "pink" ? "text-primary" : ""}`}>{value}</div>
    </div>
  );
}

function ClaimList({ claims }: { claims: Claim[] }) {
  return (
    <div className="overflow-x-auto border border-border rounded-lg">
      <table className="w-full text-sm">
        <thead className="bg-muted text-muted-foreground text-xs uppercase tracking-wider">
          <tr>
            <th className="text-left px-4 py-3">Insured</th>
            <th className="text-left px-4 py-3 hidden md:table-cell">Address</th>
            <th className="text-left px-4 py-3 hidden md:table-cell">Carrier</th>
            <th className="text-right px-4 py-3">Carrier RCV</th>
            <th className="text-right px-4 py-3">Δ Recovery</th>
            <th className="text-left px-4 py-3">Status</th>
          </tr>
        </thead>
        <tbody>
          {claims.map((c) => (
            <tr key={c.id} className="border-t border-border hover:bg-muted/50 transition">
              <td className="px-4 py-3 font-semibold">
                <Link href={`/claim/${c.id}`} data-testid={`row-link-${c.id}`} className="hover:text-primary inline-flex items-center gap-1">
                  {c.insuredName} <ArrowRight className="h-3 w-3 opacity-40" />
                </Link>
              </td>
              <td className="px-4 py-3 text-muted-foreground hidden md:table-cell">{[c.propertyAddress, c.propertyCity, c.propertyState].filter(Boolean).join(", ")}</td>
              <td className="px-4 py-3 hidden md:table-cell">{c.carrier}</td>
              <td className="px-4 py-3 text-right">{fmtMoney(c.carrierRcv)}</td>
              <td className="px-4 py-3 text-right font-semibold text-[hsl(78_82%_43%)]">{c.additionalRecovery ? fmtMoneyDelta(c.additionalRecovery) : "—"}</td>
              <td className="px-4 py-3"><span className={`pill ${STATUS_PILL_CLASS[c.status] || "pill-new"}`}>{STATUS_LABELS[c.status] || c.status}</span></td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}

function DashboardMap({ claims }: { claims: Claim[] }) {
  const pins = claims
    .filter((c) => c.latitude != null && c.longitude != null)
    .map((c) => ({
      id: c.id,
      lat: c.latitude as number,
      lng: c.longitude as number,
      label: c.insuredName,
      status: c.status,
    }));
  return (
    <div className="space-y-3">
      <div className="text-sm text-muted-foreground">{pins.length} mapped · {claims.length - pins.length} not geocoded</div>
      <MapView pins={pins} className="h-[560px] w-full rounded-lg overflow-hidden border border-border" onPinClick={(id) => (window.location.hash = `#/claim/${id}`)} />
    </div>
  );
}
