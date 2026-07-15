import { ReactNode } from "react";
import { Link, useLocation } from "wouter";
import { LayoutGrid, Map as MapIcon, Plus, Settings as SettingsIcon, LogOut, Moon, Sun, Shield, ShieldCheck } from "lucide-react";
import logoUrl from "@/assets/maxx_logo.png";
import { useAuth } from "@/lib/auth";
import { useTheme } from "@/lib/theme";
import { cn } from "@/lib/utils";

interface NavItem {
  href: string;
  label: string;
  icon: React.ComponentType<{ className?: string }>;
}

const NAV: NavItem[] = [
  { href: "/", label: "Dashboard", icon: LayoutGrid },
  { href: "/map", label: "Map View", icon: MapIcon },
  { href: "/new", label: "New Claim", icon: Plus },
  { href: "/claim-defense", label: "Claim Defense", icon: ShieldCheck },
  { href: "/settings", label: "Settings", icon: SettingsIcon },
];

export function Shell({ children }: { children: ReactNode }) {
  const [loc] = useLocation();
  const { user, logout } = useAuth();
  const { theme, toggle } = useTheme();

  return (
    <div className="min-h-screen flex bg-background text-foreground">
      {/* Desktop sidebar */}
      <aside className="hidden md:flex w-60 flex-col border-r border-sidebar-border bg-sidebar text-sidebar-foreground fixed inset-y-0 left-0 z-30">
        <div className="px-5 pt-6 pb-4 flex items-center gap-3">
          <img src={logoUrl} alt="Maxx" className="h-9 w-9 object-contain" />
          <div className="leading-tight">
            <div className="font-bold tracking-wide text-base">MAXX</div>
            <div className="text-[10px] uppercase tracking-[0.18em] text-muted-foreground">Claims Desktop</div>
          </div>
        </div>

        <nav className="px-3 mt-4 space-y-0.5 flex-1">
          {NAV.map((n) => {
            const active = loc === n.href || (n.href !== "/" && loc.startsWith(n.href));
            return (
              <Link
                key={n.href}
                href={n.href}
                data-testid={`link-nav-${n.label.toLowerCase().replace(/\s+/g, "-")}`}
                className={cn(
                  "flex items-center gap-3 rounded-md px-3 py-2 text-sm transition-colors hover-elevate",
                  active
                    ? "bg-sidebar-accent text-sidebar-primary font-semibold border-l-2 border-primary pl-[10px]"
                    : "text-sidebar-foreground/85",
                )}
              >
                <n.icon className="h-4 w-4" />
                <span>{n.label}</span>
              </Link>
            );
          })}
        </nav>

        <div className="px-3 py-3 border-t border-sidebar-border">
          {user && (
            <div className="flex items-center gap-3 px-2 py-2 rounded-md mb-1">
              <div className="h-8 w-8 rounded-full bg-primary text-primary-foreground flex items-center justify-center font-bold text-sm" data-testid="text-user-initial">
                {user.name?.[0] || "?"}
              </div>
              <div className="min-w-0 flex-1">
                <div className="text-sm font-medium truncate" data-testid="text-username">{user.name}</div>
                <div className="text-[10px] uppercase tracking-wider text-muted-foreground flex items-center gap-1">
                  <Shield className="h-3 w-3" />
                  {user.role}
                </div>
              </div>
            </div>
          )}
          <div className="flex gap-1">
            <button
              onClick={toggle}
              data-testid="button-theme-toggle"
              className="flex-1 flex items-center justify-center gap-2 rounded-md px-2 py-2 text-xs hover-elevate border border-sidebar-border"
              aria-label="Toggle theme"
            >
              {theme === "dark" ? <Sun className="h-3.5 w-3.5" /> : <Moon className="h-3.5 w-3.5" />}
              <span>{theme === "dark" ? "Light" : "Dark"}</span>
            </button>
            <button
              onClick={() => logout()}
              data-testid="button-logout"
              className="flex-1 flex items-center justify-center gap-2 rounded-md px-2 py-2 text-xs hover-elevate border border-sidebar-border"
            >
              <LogOut className="h-3.5 w-3.5" />
              <span>Sign Out</span>
            </button>
          </div>
        </div>
      </aside>

      {/* Mobile top bar (logo) */}
      <header className="md:hidden fixed top-0 inset-x-0 h-14 z-30 bg-sidebar text-sidebar-foreground border-b border-sidebar-border flex items-center justify-between px-4">
        <div className="flex items-center gap-2">
          <img src={logoUrl} alt="Maxx" className="h-7 w-7 object-contain" />
          <div className="font-bold tracking-wide">MAXX</div>
        </div>
        <div className="flex items-center gap-1">
          <button onClick={toggle} className="p-2 rounded-md hover-elevate" aria-label="Theme">
            {theme === "dark" ? <Sun className="h-4 w-4" /> : <Moon className="h-4 w-4" />}
          </button>
          <button onClick={() => logout()} className="p-2 rounded-md hover-elevate" aria-label="Sign Out">
            <LogOut className="h-4 w-4" />
          </button>
        </div>
      </header>

      {/* Main content */}
      <main className="flex-1 md:ml-60 min-w-0 pt-14 md:pt-0 pb-20 md:pb-0">
        <div className="fade-in">{children}</div>
      </main>

      {/* Mobile bottom nav */}
      <nav className="md:hidden fixed bottom-0 inset-x-0 z-30 bg-sidebar border-t border-sidebar-border grid grid-cols-5">
        {NAV.map((n) => {
          const active = loc === n.href || (n.href !== "/" && loc.startsWith(n.href));
          return (
            <Link
              key={n.href}
              href={n.href}
              data-testid={`link-mobile-${n.label.toLowerCase().replace(/\s+/g, "-")}`}
              className={cn(
                "flex flex-col items-center justify-center py-2.5 text-[10px] gap-0.5",
                active ? "text-primary" : "text-sidebar-foreground/80",
              )}
            >
              <n.icon className="h-5 w-5" />
              <span>{n.label}</span>
            </Link>
          );
        })}
      </nav>
    </div>
  );
}
