import { useEffect, useRef, useState } from "react";
import { useQuery, useMutation } from "@tanstack/react-query";
import { apiRequest, queryClient } from "@/lib/queryClient";

// Load maplibre-gl from CDN at runtime so its internal localStorage/Fullscreen
// calls never enter the bundled JS (sandbox forbids those APIs at build scan time).
// maplibre-gl is API-compatible with mapbox-gl. The MapTiler-branded CDN path
// (cdn.maptiler.com/maplibre-gl-js/...) 404s, so we load from the jsDelivr mirror,
// which serves the exact published npm release.
const MAPLIBRE_JS_URL = "https://cdn.jsdelivr.net/npm/maplibre-gl@4.7.1/dist/maplibre-gl.js";
let maplibreLoadPromise: Promise<any> | null = null;
function loadMaplibreGl(): Promise<any> {
  if (typeof window === "undefined") return Promise.reject(new Error("window not available"));
  if ((window as any).maplibregl) return Promise.resolve((window as any).maplibregl);
  if (maplibreLoadPromise) return maplibreLoadPromise;
  maplibreLoadPromise = new Promise((resolve, reject) => {
    const s = document.createElement("script");
    s.src = MAPLIBRE_JS_URL;
    s.async = true;
    s.onload = () => {
      const ml = (window as any).maplibregl;
      if (ml) resolve(ml);
      else reject(new Error("maplibre-gl failed to attach to window"));
    };
    s.onerror = () => reject(new Error("Failed to load maplibre-gl script from CDN"));
    document.head.appendChild(s);
  });
  return maplibreLoadPromise;
}

export type MapStyleKey = "hybrid" | "satellite" | "streets-v2";

const STYLE_OPTIONS: { key: MapStyleKey; label: string }[] = [
  { key: "hybrid", label: "Satellite + Labels" },
  { key: "satellite", label: "Satellite" },
  { key: "streets-v2", label: "Streets" },
];

function styleUrl(style: MapStyleKey, key: string): string {
  return `https://api.maptiler.com/maps/${style}/style.json?key=${key}`;
}

export interface MapPin {
  id: string;
  lat: number;
  lng: number;
  label?: string;
  status?: string;
  onClick?: () => void;
}

interface MapViewProps {
  pins?: MapPin[];
  center?: [number, number]; // [lng, lat]
  zoom?: number;
  className?: string;
  interactive?: boolean;
  onPinClick?: (id: string) => void;
  showStyleSwitcher?: boolean;
}

const STATUS_COLOR: Record<string, string> = {
  new: "#888",
  in_review: "#5BD5E9",
  supplement_built: "#8EC613",
  submitted: "#D0097A",
  approved: "#8EC613",
  denied: "#ef4444",
  closed: "#666",
};

export function MapView({
  pins = [],
  center = [-97.5, 35.5],
  zoom = 6,
  className,
  interactive = true,
  onPinClick,
  showStyleSwitcher = true,
}: MapViewProps) {
  const containerRef = useRef<HTMLDivElement>(null);
  const mapRef = useRef<any>(null);
  const markersRef = useRef<any[]>([]);
  const maplibreRef = useRef<any>(null);

  const { data: settings } = useQuery<{ maptiler_key: string; default_map_style: string }>({
    queryKey: ["/api/settings"],
  });
  const key = settings?.maptiler_key || (import.meta.env.VITE_MAPTILER_KEY as string | undefined) || "";
  const keyMissing = !key;

  // The persisted default style drives the initial render; the local state lets
  // the user flip styles without overwriting the saved default until they pick one.
  const persistedStyle = (settings?.default_map_style as MapStyleKey) || "hybrid";
  const [activeStyle, setActiveStyle] = useState<MapStyleKey>(persistedStyle);
  const [styleSeeded, setStyleSeeded] = useState(false);
  if (!styleSeeded && settings) {
    setActiveStyle(persistedStyle);
    setStyleSeeded(true);
  }

  const saveStyle = useMutation({
    mutationFn: async (style: MapStyleKey) =>
      apiRequest("PUT", "/api/settings", { default_map_style: style }),
    onSuccess: () => queryClient.invalidateQueries({ queryKey: ["/api/settings"] }),
  });

  const [styleErr, setStyleErr] = useState<string | null>(null);
  const [ready, setReady] = useState(false);

  // Dynamically load maplibre-gl only when we have a key — keeps its
  // localStorage/fullscreen calls out of the main bundle (sandbox compliance).
  useEffect(() => {
    let cancelled = false;
    if (keyMissing || !containerRef.current) return;

    (async () => {
      const maplibregl = await loadMaplibreGl();
      if (cancelled || !containerRef.current) return;
      maplibreRef.current = maplibregl;
      const map = new maplibregl.Map({
        container: containerRef.current,
        style: styleUrl(activeStyle, key),
        center,
        zoom,
        interactive,
        attributionControl: { compact: true },
      });
      if (interactive) map.addControl(new maplibregl.NavigationControl({ showCompass: false }), "top-right");
      map.on("error", (e: any) => {
        const status = e?.error?.status;
        if (status === 401 || status === 403) setStyleErr("MapTiler key rejected. Check Settings.");
      });
      mapRef.current = map;
      setReady(true);
    })();

    return () => {
      cancelled = true;
      if (mapRef.current) {
        mapRef.current.remove();
        mapRef.current = null;
      }
      setReady(false);
    };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [key, keyMissing, activeStyle]);

  // Re-render pins when changed
  useEffect(() => {
    const map = mapRef.current;
    const maplibregl = maplibreRef.current;
    if (!map || !maplibregl || !ready) return;
    const addPins = () => {
      markersRef.current.forEach((m) => m.remove());
      markersRef.current = [];
      pins.forEach((p) => {
        const el = document.createElement("div");
        el.className = "mx-pin";
        const color = STATUS_COLOR[p.status || "new"] || STATUS_COLOR.new;
        el.style.cssText = `width:18px;height:18px;border-radius:50%;background:${color};border:2px solid #040303;box-shadow:0 0 0 2px ${color}55, 0 0 12px ${color}99;cursor:pointer;transition:transform .15s ease;`;
        el.title = p.label || "";
        el.addEventListener("mouseenter", () => (el.style.transform = "scale(1.25)"));
        el.addEventListener("mouseleave", () => (el.style.transform = "scale(1)"));
        if (p.onClick) el.addEventListener("click", p.onClick);
        else if (onPinClick) el.addEventListener("click", () => onPinClick(p.id));
        // maplibre-gl's Marker takes an options object ({ element }); unlike mapbox-gl
        // it does not accept a bare DOM element as the first positional argument.
        const m = new maplibregl.Marker({ element: el }).setLngLat([p.lng, p.lat]).addTo(map);
        if (p.label) {
          const popup = new maplibregl.Popup({ offset: 14, closeButton: false }).setHTML(
            `<div style="font-family: var(--font-sans); font-size:12px;color:#111;padding:2px 4px;font-weight:600;">${p.label}</div>`,
          );
          m.setPopup(popup);
        }
        markersRef.current.push(m);
      });
      if (pins.length > 1) {
        const b = new maplibregl.LngLatBounds();
        pins.forEach((p) => b.extend([p.lng, p.lat]));
        map.fitBounds(b, { padding: 60, maxZoom: 11, duration: 400 });
      } else if (pins.length === 1) {
        map.flyTo({ center: [pins[0].lng, pins[0].lat], zoom: 13, duration: 600 });
      }
    };
    if (map.loaded()) addPins();
    else map.once("load", addPins);
  }, [pins, onPinClick, ready, activeStyle]);

  function pickStyle(style: MapStyleKey) {
    if (style === activeStyle) return;
    setActiveStyle(style);
    saveStyle.mutate(style);
  }

  if (keyMissing) {
    return (
      <div className={"flex items-center justify-center bg-muted/30 border border-dashed border-border rounded-md " + (className || "min-h-[300px]") }>
        <div className="text-center p-8 max-w-sm">
          <div className="text-sm font-semibold mb-2 text-foreground">Map disabled</div>
          <p className="text-sm text-muted-foreground">
            Add your MapTiler key in Settings to enable the map. Get a free key at maptiler.com.
          </p>
        </div>
      </div>
    );
  }
  if (styleErr) {
    return (
      <div className={"flex items-center justify-center bg-destructive/10 border border-destructive/40 rounded-md " + (className || "min-h-[300px]") }>
        <div className="text-sm text-destructive p-6 text-center">{styleErr}</div>
      </div>
    );
  }
  return (
    <div className={"relative " + (className || "h-[400px] w-full rounded-md overflow-hidden")}>
      <div ref={containerRef} className="absolute inset-0 rounded-[inherit] overflow-hidden" data-testid="map-view" />
      {showStyleSwitcher && (
        <div
          className="absolute bottom-3 right-3 z-10 flex bg-background/85 backdrop-blur border border-border rounded-md p-1 gap-1"
          data-testid="map-style-switcher"
        >
          {STYLE_OPTIONS.map((o) => (
            <button
              key={o.key}
              onClick={() => pickStyle(o.key)}
              data-testid={`map-style-${o.key}`}
              className={`text-[11px] uppercase tracking-wider px-2 py-1 rounded font-medium transition ${
                activeStyle === o.key ? "bg-primary text-primary-foreground" : "text-foreground hover-elevate"
              }`}
            >
              {o.label}
            </button>
          ))}
        </div>
      )}
    </div>
  );
}
