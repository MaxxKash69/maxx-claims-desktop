import { useState, useMemo } from "react";
import { useQuery } from "@tanstack/react-query";
import { Link } from "wouter";
import { MapView, type MapPin } from "@/components/Map";
import type { Claim } from "@/lib/types";
import { STATUS_LABELS, STATUS_PILL_CLASS, fmtMoney } from "@/lib/types";
import { X } from "lucide-react";

const FILTERS: { key: string; label: string }[] = [
  { key: "all", label: "All Claims" },
  { key: "in_review", label: "In Review" },
  { key: "supplement_built", label: "Supplement Built" },
  { key: "submitted", label: "Submitted" },
  { key: "approved", label: "Approved" },
];

interface ZoomPreset { name: string; center: [number, number]; zoom: number; }
const PRESETS: ZoomPreset[] = [
  { name: "Oklahoma", center: [-97.5, 35.5], zoom: 6 },
  { name: "Tulsa Metro", center: [-95.9928, 36.1539], zoom: 10 },
  { name: "United States", center: [-95, 38], zoom: 3.5 },
];

export default function MapPage() {
  const [filter, setFilter] = useState("all");
  const [selected, setSelected] = useState<Claim | null>(null);
  const [preset] = useState<ZoomPreset>(PRESETS[0]);

  const { data } = useQuery<{ claims: Claim[] }>({ queryKey: ["/api/claims"] });
  const claims = data?.claims || [];

  const filtered = useMemo(() => {
    if (filter === "all") return claims;
    return claims.filter((c) => c.status === filter);
  }, [claims, filter]);

  const pins: MapPin[] = filtered
    .filter((c) => c.latitude != null && c.longitude != null)
    .map((c) => ({
      id: c.id,
      lat: c.latitude as number,
      lng: c.longitude as number,
      label: c.insuredName,
      status: c.status,
      onClick: () => setSelected(c),
    }));

  return (
    <div className="h-[calc(100vh-3.5rem)] md:h-screen relative">
      <MapView
        pins={pins}
        center={preset.center}
        zoom={preset.zoom}
        className="h-full w-full"
      />

      {/* Filter chips top-left */}
      <div className="absolute top-3 left-3 right-3 md:right-auto z-10 flex gap-1.5 flex-wrap bg-background/85 backdrop-blur border border-border rounded-md p-1.5">
        {FILTERS.map((f) => (
          <button
            key={f.key}
            onClick={() => setFilter(f.key)}
            data-testid={`map-filter-${f.key}`}
            className={`text-xs uppercase tracking-wider px-2.5 py-1.5 rounded font-medium transition ${
              filter === f.key ? "bg-primary text-primary-foreground" : "text-foreground hover-elevate"
            }`}
          >
            {f.label}
          </button>
        ))}
      </div>

      {/* Pin counter top-right */}
      <div className="hidden md:flex absolute top-3 right-3 z-10 bg-background/85 backdrop-blur border border-border rounded-md px-3 py-2 text-xs text-muted-foreground gap-2 items-center">
        <span><span className="text-foreground font-semibold">{pins.length}</span> pinned</span>
        <span>·</span>
        <span>{claims.length - pins.length} not geocoded</span>
      </div>

      {/* Side panel */}
      {selected && (
        <div className="absolute bottom-0 inset-x-0 md:bottom-3 md:left-3 md:right-auto md:w-96 z-20 bg-card border border-border md:rounded-lg p-4 shadow-xl">
          <div className="flex items-start justify-between gap-2 mb-2">
            <div>
              <div className="text-[10px] uppercase tracking-[0.22em] text-muted-foreground">Claim</div>
              <div className="font-bold text-base leading-tight">{selected.insuredName}</div>
            </div>
            <div className="flex items-center gap-2">
              <span className={`pill ${STATUS_PILL_CLASS[selected.status] || "pill-new"}`}>{STATUS_LABELS[selected.status]}</span>
              <button onClick={() => setSelected(null)} className="p-1 hover-elevate rounded-md" aria-label="Close">
                <X className="h-4 w-4" />
              </button>
            </div>
          </div>
          <div className="text-sm text-muted-foreground mb-3">
            <div>{selected.propertyAddress}</div>
            <div>{[selected.propertyCity, selected.propertyState, selected.propertyZip].filter(Boolean).join(", ")}</div>
          </div>
          <div className="grid grid-cols-2 gap-3 mb-4 text-sm">
            <div>
              <div className="text-[10px] uppercase tracking-wider text-muted-foreground">Carrier</div>
              <div className="font-semibold">{selected.carrier}</div>
            </div>
            <div>
              <div className="text-[10px] uppercase tracking-wider text-muted-foreground">Claim RCV</div>
              <div className="font-semibold">{fmtMoney(selected.carrierRcv)}</div>
            </div>
          </div>
          <Link
            href={`/claim/${selected.id}`}
            data-testid="link-open-claim"
            className="block text-center bg-primary text-primary-foreground rounded-md py-2.5 font-semibold glow-pink hover:brightness-110 transition"
          >
            Open Claim
          </Link>
        </div>
      )}
    </div>
  );
}
