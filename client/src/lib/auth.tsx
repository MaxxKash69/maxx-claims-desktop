import { createContext, useContext, useEffect, useState, ReactNode, useCallback } from "react";
import { apiRequest, setAuthToken } from "./queryClient";

export interface PublicUser {
  id: string;
  email: string;
  name: string;
  role: "owner" | "crew" | "adjuster";
  createdAt: number;
}

interface AuthCtx {
  user: PublicUser | null;
  loading: boolean;
  login: (email: string, password: string) => Promise<void>;
  logout: () => Promise<void>;
  refresh: () => Promise<void>;
}

const Ctx = createContext<AuthCtx | null>(null);

export function AuthProvider({ children }: { children: ReactNode }) {
  const [user, setUser] = useState<PublicUser | null>(null);
  const [loading, setLoading] = useState(true);

  const refresh = useCallback(async () => {
    try {
      const res = await apiRequest("GET", "/api/auth/me");
      const j = await res.json();
      setUser(j.user || null);
    } catch {
      setUser(null);
    }
  }, []);

  useEffect(() => {
    (async () => {
      await refresh();
      setLoading(false);
    })();
  }, [refresh]);

  const login = useCallback(async (email: string, password: string) => {
    const res = await apiRequest("POST", "/api/auth/login", { email, password });
    const j = await res.json();
    if (j.token) setAuthToken(j.token);
    setUser(j.user);
  }, []);

  const logout = useCallback(async () => {
    try { await apiRequest("POST", "/api/auth/logout"); } catch {}
    setAuthToken(null);
    setUser(null);
  }, []);

  return <Ctx.Provider value={{ user, loading, login, logout, refresh }}>{children}</Ctx.Provider>;
}

export function useAuth() {
  const v = useContext(Ctx);
  if (!v) throw new Error("AuthProvider missing");
  return v;
}
