import { Switch, Route, Router, useLocation } from "wouter";
import { useHashLocation } from "wouter/use-hash-location";
import { useEffect } from "react";
import { queryClient } from "./lib/queryClient";
import { QueryClientProvider } from "@tanstack/react-query";
import { Toaster } from "@/components/ui/toaster";
import { TooltipProvider } from "@/components/ui/tooltip";
import NotFound from "@/pages/not-found";
import LoginPage from "@/pages/Login";
import DashboardPage from "@/pages/Dashboard";
import NewClaimPage from "@/pages/NewClaim";
import ClaimDetailPage from "@/pages/ClaimDetail";
import MapPage from "@/pages/MapView";
import SettingsPage from "@/pages/Settings";
import ClaimDefensePage from "@/pages/ClaimDefense";
import { AuthProvider, useAuth } from "@/lib/auth";
import { ThemeProvider } from "@/lib/theme";
import { Shell } from "@/components/Shell";
import { Loader2 } from "lucide-react";

function ProtectedShell({ children }: { children: React.ReactNode }) {
  const { user, loading } = useAuth();
  const [, navigate] = useLocation();

  useEffect(() => {
    if (!loading && !user) navigate("/login");
  }, [loading, user, navigate]);

  if (loading) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-background">
        <Loader2 className="h-6 w-6 animate-spin text-primary" />
      </div>
    );
  }
  if (!user) return null;
  return <Shell>{children}</Shell>;
}

function AppRouter() {
  return (
    <Switch>
      <Route path="/login" component={LoginPage} />
      <Route path="/">
        <ProtectedShell>
          <DashboardPage />
        </ProtectedShell>
      </Route>
      <Route path="/new">
        <ProtectedShell>
          <NewClaimPage />
        </ProtectedShell>
      </Route>
      <Route path="/map">
        <ProtectedShell>
          <MapPage />
        </ProtectedShell>
      </Route>
      <Route path="/settings">
        <ProtectedShell>
          <SettingsPage />
        </ProtectedShell>
      </Route>
      <Route path="/claim-defense">
        <ProtectedShell>
          <ClaimDefensePage />
        </ProtectedShell>
      </Route>
      <Route path="/claims/:id/defense">
        {(params) => (
          <ProtectedShell>
            <ClaimDefensePage claimId={params.id} />
          </ProtectedShell>
        )}
      </Route>
      <Route path="/claim/:id">
        {(params) => (
          <ProtectedShell>
            <ClaimDetailPage id={params.id} />
          </ProtectedShell>
        )}
      </Route>
      <Route component={NotFound} />
    </Switch>
  );
}

function App() {
  return (
    <QueryClientProvider client={queryClient}>
      <ThemeProvider>
        <AuthProvider>
          <TooltipProvider>
            <Toaster />
            <Router hook={useHashLocation}>
              <AppRouter />
            </Router>
          </TooltipProvider>
        </AuthProvider>
      </ThemeProvider>
    </QueryClientProvider>
  );
}

export default App;
