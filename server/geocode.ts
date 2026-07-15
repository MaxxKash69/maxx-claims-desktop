export interface GeocodeResult {
  latitude: number;
  longitude: number;
  formatted?: string;
}

// Geocode via MapTiler. Response is a GeoJSON FeatureCollection — same shape
// as Mapbox: features[0].center is [lng, lat].
export async function geocodeAddress(
  address: string,
  key: string,
): Promise<GeocodeResult | null> {
  if (!key || !address) return null;
  try {
    const url = `https://api.maptiler.com/geocoding/${encodeURIComponent(
      address,
    )}.json?key=${key}&country=us&limit=1`;
    const res = await fetch(url);
    if (!res.ok) return null;
    const data: any = await res.json();
    const feat = data.features?.[0];
    if (!feat?.center) return null;
    const [lng, lat] = feat.center;
    return { latitude: lat, longitude: lng, formatted: feat.place_name };
  } catch (e) {
    console.error("Geocode failed:", e);
    return null;
  }
}
