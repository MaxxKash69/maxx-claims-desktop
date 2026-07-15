import { useState, useEffect } from "react";
import { useLocation } from "wouter";
import { useAuth } from "@/lib/auth";
import logoUrl from "@/assets/maxx_logo.png";
import { Loader2 } from "lucide-react";

export default function LoginPage() {
  const { login, user, loading } = useAuth();
  const [, navigate] = useLocation();
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [submitting, setSubmitting] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [shake, setShake] = useState(false);

  useEffect(() => {
    if (!loading && user) navigate("/");
  }, [user, loading, navigate]);

  const onSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setSubmitting(true);
    setError(null);
    try {
      await login(email.trim(), password);
      navigate("/");
    } catch (err: any) {
      setError(err?.body?.message || "Access denied");
      setShake(true);
      setTimeout(() => setShake(false), 500);
    } finally {
      setSubmitting(false);
    }
  };

  return (
    <div className="min-h-screen bg-brand-black text-white relative overflow-hidden">
      {/* Background glow */}
      <div className="pointer-events-none absolute inset-0 opacity-50">
        <div className="absolute -top-32 -left-20 w-[34rem] h-[34rem] rounded-full blur-3xl bg-[hsl(326_92%_42%/0.25)]" />
        <div className="absolute -bottom-24 -right-20 w-[30rem] h-[30rem] rounded-full blur-3xl bg-[hsl(188_78%_64%/0.18)]" />
      </div>

      <div className="relative z-10 min-h-screen flex flex-col items-center justify-center px-6 py-10">
        <img src={logoUrl} alt="Maxx Roofing" className="h-16 w-16 mb-5 object-contain" />
        <h1 className="text-xl font-bold tracking-wide">MAXX CLAIMS DESKTOP</h1>
        <div className="text-xs uppercase tracking-[0.28em] text-white/55 mt-1 mb-8">Maxx Roofing &amp; Construction LLC</div>

        <form
          onSubmit={onSubmit}
          className={"w-full max-w-sm space-y-4 bg-white/[0.03] border border-white/[0.06] backdrop-blur p-6 rounded-lg " + (shake ? "input-shake" : "")}
          data-testid="form-login"
        >
          <div>
            <label className="text-xs uppercase tracking-wider text-white/60 block mb-1.5" htmlFor="email">Email</label>
            <input
              id="email"
              type="email"
              required
              autoComplete="username"
              value={email}
              data-testid="input-email"
              onChange={(e) => setEmail(e.target.value)}
              className="w-full bg-white/5 border border-white/10 rounded-md px-3 py-2.5 text-sm focus:outline-none focus:border-primary focus:ring-1 focus:ring-primary placeholder-white/30"
              placeholder="you@maxxroofing.com"
            />
          </div>
          <div>
            <label className="text-xs uppercase tracking-wider text-white/60 block mb-1.5" htmlFor="password">Password</label>
            <input
              id="password"
              type="password"
              required
              autoComplete="current-password"
              value={password}
              data-testid="input-password"
              onChange={(e) => setPassword(e.target.value)}
              className="w-full bg-white/5 border border-white/10 rounded-md px-3 py-2.5 text-sm focus:outline-none focus:border-primary focus:ring-1 focus:ring-primary placeholder-white/30"
              placeholder="••••••••"
            />
          </div>

          {error && (
            <div className="text-[hsl(326_92%_55%)] text-sm font-semibold tracking-wide" data-testid="text-login-error">
              {error}
            </div>
          )}

          <button
            type="submit"
            disabled={submitting}
            data-testid="button-login"
            className="w-full bg-primary text-primary-foreground font-bold tracking-wide rounded-md py-3 text-sm uppercase glow-pink hover:brightness-110 transition disabled:opacity-50 flex items-center justify-center gap-2"
          >
            {submitting && <Loader2 className="h-4 w-4 animate-spin" />}
            Sign In
          </button>

          <div className="flex justify-between text-xs text-white/45">
            <button type="button" onClick={() => alert("Contact owner to reset your password.")} className="hover:text-white">
              Forgot password?
            </button>
            <a href="https://maxxroofing.com" className="hover:text-white" target="_blank" rel="noreferrer">maxxroofing.com</a>
          </div>
        </form>

        <div className="mt-6 max-w-sm text-xs text-white/40 text-center leading-relaxed">
          First time? Sign in with the initial owner credentials and change them in Settings.
        </div>
      </div>
    </div>
  );
}
