import { QueryClient, QueryFunction } from "@tanstack/react-query";

const API_BASE = "__PORT_5000__".startsWith("__") ? "" : "__PORT_5000__";

// ===== AUTH TOKEN (header-based) =====
// The deployment proxy strips Set-Cookie headers, so session cookies never reach
// the browser when the app runs behind the proxy. We therefore carry the session
// token in memory and send it on every request via the Authorization header.
// `credentials: "include"` is kept so local-dev cookie auth still works as a fallback.
let authToken: string | null = null;
export function setAuthToken(token: string | null) {
  authToken = token;
}
export function getAuthToken(): string | null {
  return authToken;
}
function authHeaders(): Record<string, string> {
  return authToken ? { Authorization: `Bearer ${authToken}` } : {};
}

async function throwIfResNotOk(res: Response) {
  if (!res.ok) {
    let body: any;
    try { body = await res.json(); } catch { body = null; }
    const msg = body?.message || (await res.text().catch(() => res.statusText)) || res.statusText;
    const err = new Error(`${res.status}: ${msg}`) as any;
    err.status = res.status;
    err.body = body;
    throw err;
  }
}

export async function apiRequest(
  method: string,
  url: string,
  data?: unknown | undefined,
): Promise<Response> {
  const isFormData = typeof FormData !== "undefined" && data instanceof FormData;
  const res = await fetch(`${API_BASE}${url}`, {
    method,
    credentials: "include",
    headers: {
      ...authHeaders(),
      ...(isFormData ? {} : (data ? { "Content-Type": "application/json" } : {})),
    },
    body: isFormData ? (data as FormData) : (data ? JSON.stringify(data) : undefined),
  });

  await throwIfResNotOk(res);
  return res;
}

type UnauthorizedBehavior = "returnNull" | "throw";
export const getQueryFn: <T>(options: {
  on401: UnauthorizedBehavior;
}) => QueryFunction<T> =
  ({ on401: unauthorizedBehavior }) =>
  async ({ queryKey }) => {
    const url = (queryKey as readonly unknown[]).join("/");
    const res = await fetch(`${API_BASE}${url}`, { credentials: "include", headers: authHeaders() });
    if (unauthorizedBehavior === "returnNull" && res.status === 401) return null;
    await throwIfResNotOk(res);
    return await res.json();
  };

export const queryClient = new QueryClient({
  defaultOptions: {
    queries: {
      queryFn: getQueryFn({ on401: "returnNull" }),
      refetchInterval: false,
      refetchOnWindowFocus: false,
      staleTime: 30_000,
      retry: false,
    },
    mutations: { retry: false },
  },
});

export const API = API_BASE;
