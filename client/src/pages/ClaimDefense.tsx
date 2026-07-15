import { useState, useMemo, useRef, useCallback, useEffect } from "react";
import { useQuery, useMutation } from "@tanstack/react-query";
import { apiRequest, queryClient } from "@/lib/queryClient";
import { useToast } from "@/hooks/use-toast";
import type { Claim } from "@/lib/types";
import { fmtMoney } from "@/lib/types";
import { cn } from "@/lib/utils";
import { Button } from "@/components/ui/button";
import {
  ShieldCheck, Upload, FileText, X, Link2, Sparkles,
  CheckCircle2, XCircle, Loader2, Download, AlertTriangle, ChevronRight, FileWarning,
  ArrowUpDown, Search, FileCheck2,
} from "lucide-react";

// ---- Static config -----------------------------------------------------------
const CARRIER_DOC_KINDS = [
  { value: "denial_letter", label: "Denial Letter" },
  { value: "partial_denial", label: "Partial Denial" },
  { value: "reservation_of_rights", label: "Reservation of Rights" },
  { value: "carrier_estimate", label: "Carrier Estimate" },
  { value: "engineer_report", label: "Engineer Report" },
  { value: "adjuster_email", label: "Adjuster Email" },
  { value: "carrier_photos", label: "Carrier Photos" },
];
const CONTRACTOR_DOC_KINDS = [
  { value: "contractor_estimate", label: "Contractor Estimate" },
  { value: "eagleview", label: "EagleView" },
  { value: "hover", label: "Hover" },
  { value: "contractor_photos", label: "Contractor Photos" },
];
const ALL_KINDS = [...CARRIER_DOC_KINDS, ...CONTRACTOR_DOC_KINDS];
const kindLabel = (k: string) => ALL_KINDS.find((x) => x.value === k)?.label || k;

const PIPELINE_STAGES = [
  "Parsing documents",
  "Building dispute matrix",
  "Variance analysis",
  "Researching code & manufacturer requirements",
  "QC audit",
  "Generating PDF",
];

const REPORT_BUTTONS: { kind: string; label: string }[] = [
  { kind: "carrier_response_letter", label: "Carrier Response Letter" },
  { kind: "supplement_justification", label: "Supplement Justification Report" },
  { kind: "code_analysis", label: "Code Analysis Report" },
  { kind: "manufacturer_compliance", label: "Manufacturer Compliance Report" },
  { kind: "scope_variance", label: "Scope Variance Report" },
  { kind: "executive_summary", label: "Executive Summary" },
  { kind: "full_package", label: "Full Package (single PDF)" },
];

// ---- Types -------------------------------------------------------------------
interface DefenseDoc {
  id: string; packageId: string; kind: string; filename: string;
  originalName?: string | null; mimeType?: string | null; side?: string | null;
}
interface DisputeEntry {
  id: string; category: string; carrierPosition: string; contractorPosition: string;
  supportingEvidence: string; applicableCode: string; manufacturerReq: string; requestedRevision: string;
}
interface QcCheck { key: string; label: string; passed: boolean; detail: string; }
interface QcAudit { passed: boolean; checks: QcCheck[]; blockingReason: string; }
interface VarianceLine { item: string; carrierValue: string; contractorValue: string; variance: string; note: string; }
interface VarianceReport {
  hasContractorEstimate: boolean; lines: VarianceLine[];
  opBase: number | null; opOverhead: number | null; opProfit: number | null; note: string;
}
interface DefensePackage {
  id: string; claimId?: string | null; status: string; qcPassed: boolean;
  executiveSummary?: string | null; disputeMatrixJson?: string | null;
  varianceReportJson?: string | null; qcAuditJson?: string | null;
}

// ---- Small UI helpers --------------------------------------------------------
function StepBadge({ n, label, active, done }: { n: number; label: string; active: boolean; done: boolean }) {
  return (
    <div className="flex items-center gap-2">
      <div
        className={cn(
          "h-7 w-7 rounded-full flex items-center justify-center text-xs font-bold border-2 transition-colors",
          done ? "bg-primary border-primary text-primary-foreground"
            : active ? "border-primary text-primary"
            : "border-muted-foreground/30 text-muted-foreground",
        )}
      >
        {done ? <CheckCircle2 className="h-4 w-4" /> : n}
      </div>
      <span className={cn("text-sm hidden sm:inline", active || done ? "font-semibold" : "text-muted-foreground")}>{label}</span>
    </div>
  );
}

function isImage(doc: DefenseDoc) {
  return (doc.mimeType || "").startsWith("image/") || /\.(jpe?g|png|gif|webp)$/i.test(doc.filename);
}

// ============================================================================
export default function ClaimDefensePage({ claimId }: { claimId?: string }) {
  const { toast } = useToast();
  const [packageId, setPackageId] = useState<string | null>(null);
  const [step, setStep] = useState(1);
  const [uploadKind, setUploadKind] = useState("denial_letter");
  const [contractorKind, setContractorKind] = useState("contractor_estimate");
  const [selectedClaimId, setSelectedClaimId] = useState<string | null>(claimId || null);
  const [claimQuery, setClaimQuery] = useState("");
  const [showClaimList, setShowClaimList] = useState(false);
  const [generating, setGenerating] = useState(false);
  const [stageIdx, setStageIdx] = useState(-1);
  const [sortCol, setSortCol] = useState<keyof DisputeEntry>("category");
  const [sortDir, setSortDir] = useState<1 | -1>(1);
  const carrierInputRef = useRef<HTMLInputElement>(null);
  const contractorInputRef = useRef<HTMLInputElement>(null);
  const [dragOver, setDragOver] = useState(false);

  // Claims for autocomplete
  const { data: claimsData } = useQuery<{ claims: Claim[] }>({ queryKey: ["/api/claims"] });
  const claims = claimsData?.claims || [];
  const selectedClaim = claims.find((c) => c.id === selectedClaimId) || null;
  const filteredClaims = useMemo(() => {
    const q = claimQuery.trim().toLowerCase();
    if (!q) return claims.slice(0, 8);
    return claims.filter((c) =>
      [c.insuredName, c.carrier, c.claimNumber, c.propertyAddress].filter(Boolean).join(" ").toLowerCase().includes(q),
    ).slice(0, 8);
  }, [claims, claimQuery]);

  // Package detail
  const { data: pkgData, refetch: refetchPkg } = useQuery<{
    package: DefensePackage; documents: DefenseDoc[]; outputs: any[]; claim: Claim | null; photos: any[];
  }>({
    queryKey: ["/api/claim-defense/packages", packageId],
    enabled: !!packageId,
  });
  const pkg = pkgData?.package;
  const documents = pkgData?.documents || [];
  const carrierDocs = documents.filter((d) => d.side === "carrier");
  const contractorDocs = documents.filter((d) => d.side === "contractor");

  // Parsed results
  const matrix: DisputeEntry[] = useMemo(() => {
    try { return pkg?.disputeMatrixJson ? JSON.parse(pkg.disputeMatrixJson) : []; } catch { return []; }
  }, [pkg?.disputeMatrixJson]);
  const variance: VarianceReport | null = useMemo(() => {
    try { return pkg?.varianceReportJson ? JSON.parse(pkg.varianceReportJson) : null; } catch { return null; }
  }, [pkg?.varianceReportJson]);
  const qc: QcAudit | null = useMemo(() => {
    try { return pkg?.qcAuditJson ? JSON.parse(pkg.qcAuditJson) : null; } catch { return null; }
  }, [pkg?.qcAuditJson]);

  const sortedMatrix = useMemo(() => {
    const arr = [...matrix];
    arr.sort((a, b) => {
      const av = String(a[sortCol] || ""); const bv = String(b[sortCol] || "");
      return av.localeCompare(bv) * sortDir;
    });
    return arr;
  }, [matrix, sortCol, sortDir]);

  // Ensure a package exists (create lazily on first upload)
  const ensurePackage = useCallback(async (): Promise<string> => {
    if (packageId) return packageId;
    const res = await apiRequest("POST", "/api/claim-defense/packages", {
      claimId: selectedClaimId || undefined,
    });
    const j = await res.json();
    setPackageId(j.package.id);
    return j.package.id;
  }, [packageId, selectedClaimId]);

  // Upload files
  const uploadFiles = useCallback(async (files: FileList | File[], kind: string) => {
    const pid = await ensurePackage();
    const arr = Array.from(files);
    for (const file of arr) {
      const fd = new FormData();
      fd.append("file", file);
      fd.append("kind", kind);
      try {
        await apiRequest("POST", `/api/claim-defense/packages/${pid}/documents`, fd);
      } catch (e: any) {
        toast({ title: "Upload failed", description: e?.message || String(e), variant: "destructive" });
      }
    }
    queryClient.invalidateQueries({ queryKey: ["/api/claim-defense/packages", pid] });
    toast({ title: "Uploaded", description: `${arr.length} document(s) added.` });
  }, [ensurePackage, toast]);

  const deleteDoc = useMutation({
    mutationFn: async (docId: string) => apiRequest("DELETE", `/api/claim-defense/documents/${docId}`),
    onSuccess: () => queryClient.invalidateQueries({ queryKey: ["/api/claim-defense/packages", packageId] }),
  });

  // When the claim selection changes and we already have a package, just keep state.
  // (Package claim link is set at creation; we re-create if claim chosen before any upload.)
  useEffect(() => {
    if (claimId) setSelectedClaimId(claimId);
  }, [claimId]);

  // Generate
  const runGenerate = useCallback(async () => {
    const pid = await ensurePackage();
    setGenerating(true);
    setStageIdx(0);
    // Animate the stepper while the request runs. Hold at the last stage until done.
    let i = 0;
    const timer = setInterval(() => {
      i = Math.min(i + 1, PIPELINE_STAGES.length - 1);
      setStageIdx(i);
    }, 700);
    try {
      const res = await apiRequest("POST", `/api/claim-defense/packages/${pid}/generate`, {});
      await res.json();
      clearInterval(timer);
      setStageIdx(PIPELINE_STAGES.length);
      await refetchPkg();
      queryClient.invalidateQueries({ queryKey: ["/api/claim-defense/packages", pid] });
      setStep(4); // results view
    } catch (e: any) {
      clearInterval(timer);
      toast({ title: "Generation failed", description: e?.message || String(e), variant: "destructive" });
    } finally {
      setGenerating(false);
    }
  }, [ensurePackage, refetchPkg, toast]);

  // Download. Carrier-ready export is gated server-side by QC (409 when failed).
  // Passing draft=true requests the watermarked UNVERIFIED DRAFT copy, which is
  // always allowed and never bypasses the carrier-ready gate.
  const download = useCallback(async (kind: string, draft = false) => {
    if (!packageId) return;
    try {
      const qs = draft ? "?draft=1" : "";
      const res = await apiRequest("GET", `/api/claim-defense/packages/${packageId}/outputs/${kind}${qs}`);
      const blob = await res.blob();
      const url = URL.createObjectURL(blob);
      window.open(url, "_blank");
    } catch (e: any) {
      toast({ title: draft ? "Draft download failed" : "Download blocked", description: e?.message || String(e), variant: "destructive" });
    }
  }, [packageId, toast]);

  const hasResults = step === 4 && pkg?.status === "complete";
  const qcFailed = qc ? !qc.passed : false;

  function toggleSort(col: keyof DisputeEntry) {
    if (sortCol === col) setSortDir((d) => (d === 1 ? -1 : 1));
    else { setSortCol(col); setSortDir(1); }
  }

  // ---- RENDER ----------------------------------------------------------------
  return (
    <div className="max-w-6xl mx-auto px-4 md:px-8 py-6 md:py-8">
      {/* Header */}
      <div className="flex items-center gap-3 mb-1">
        <div className="h-10 w-10 rounded-lg bg-primary text-primary-foreground flex items-center justify-center">
          <ShieldCheck className="h-6 w-6" />
        </div>
        <div>
          <h1 className="text-xl font-bold tracking-tight">Claim Defense</h1>
          <p className="text-sm text-muted-foreground">Carrier rebuttal &amp; supplement justification</p>
        </div>
      </div>

      {/* Stepper */}
      <div className="flex items-center gap-2 sm:gap-4 my-6 flex-wrap">
        <StepBadge n={1} label="Upload carrier docs" active={step === 1} done={step > 1} />
        <ChevronRight className="h-4 w-4 text-muted-foreground" />
        <StepBadge n={2} label="Link contractor docs" active={step === 2} done={step > 2} />
        <ChevronRight className="h-4 w-4 text-muted-foreground" />
        <StepBadge n={3} label="Generate rebuttal" active={step === 3} done={step >= 4} />
      </div>

      {/* ===== STEP 1 — Carrier documents ===== */}
      {step === 1 && (
        <div className="space-y-5">
          <div className="rounded-xl border border-border bg-card p-5">
            <h2 className="text-base font-semibold mb-1">Step 1 — Upload carrier documents</h2>
            <p className="text-sm text-muted-foreground mb-4">PDF, JPG, or PNG. Categorize each file before uploading.</p>

            <div className="flex flex-col sm:flex-row gap-3 mb-4">
              <select
                data-testid="select-carrier-kind"
                value={uploadKind}
                onChange={(e) => setUploadKind(e.target.value)}
                className="h-10 rounded-md border border-input bg-background px-3 text-sm"
              >
                {CARRIER_DOC_KINDS.map((k) => <option key={k.value} value={k.value}>{k.label}</option>)}
              </select>
            </div>

            <div
              data-testid="dropzone-carrier"
              onClick={() => carrierInputRef.current?.click()}
              onDragOver={(e) => { e.preventDefault(); setDragOver(true); }}
              onDragLeave={() => setDragOver(false)}
              onDrop={(e) => { e.preventDefault(); setDragOver(false); if (e.dataTransfer.files?.length) uploadFiles(e.dataTransfer.files, uploadKind); }}
              className={cn(
                "rounded-xl border-2 border-dashed p-8 text-center cursor-pointer transition-colors",
                dragOver ? "border-primary bg-primary/5" : "border-border hover:border-primary/50",
              )}
            >
              <Upload className="h-8 w-8 mx-auto mb-2 text-muted-foreground" />
              <p className="text-sm font-medium">Drag &amp; drop files here, or click to browse</p>
              <p className="text-xs text-muted-foreground mt-1">Multiple files supported · categorized as “{kindLabel(uploadKind)}”</p>
              <input
                ref={carrierInputRef}
                type="file"
                data-testid="input-carrier-files"
                multiple
                accept=".pdf,.jpg,.jpeg,.png"
                className="hidden"
                onChange={(e) => { const files = e.target.files ? Array.from(e.target.files) : []; e.target.value = ""; if (files.length) uploadFiles(files, uploadKind); }}
              />
            </div>

            {/* thumbnails */}
            {carrierDocs.length > 0 && (
              <div className="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 gap-3 mt-5" data-testid="grid-carrier-docs">
                {carrierDocs.map((d) => <DocThumb key={d.id} doc={d} onDelete={() => deleteDoc.mutate(d.id)} />)}
              </div>
            )}
          </div>

          <div className="flex justify-end">
            <Button data-testid="button-next-step1" onClick={() => setStep(2)} className="gap-2">
              Next: Contractor docs <ChevronRight className="h-4 w-4" />
            </Button>
          </div>
        </div>
      )}

      {/* ===== STEP 2 — Contractor documents ===== */}
      {step === 2 && (
        <div className="space-y-5">
          <div className="rounded-xl border border-border bg-card p-5">
            <h2 className="text-base font-semibold mb-1">Step 2 — Link contractor docs</h2>
            <p className="text-sm text-muted-foreground mb-4">Select an existing claim to pre-populate, or upload contractor documents.</p>

            {/* Claim autocomplete */}
            <div className="relative mb-5 max-w-md">
              <label className="text-xs font-medium uppercase tracking-wide text-muted-foreground">Link to claim</label>
              <div className="relative mt-1">
                <Search className="h-4 w-4 absolute left-3 top-1/2 -translate-y-1/2 text-muted-foreground" />
                <input
                  data-testid="input-claim-search"
                  value={selectedClaim ? `${selectedClaim.insuredName} — ${selectedClaim.carrier}` : claimQuery}
                  onChange={(e) => { setClaimQuery(e.target.value); setSelectedClaimId(null); setShowClaimList(true); }}
                  onFocus={() => setShowClaimList(true)}
                  placeholder="Search claims by name, carrier, address…"
                  className="h-10 w-full rounded-md border border-input bg-background pl-9 pr-9 text-sm"
                />
                {selectedClaim && (
                  <button
                    data-testid="button-clear-claim"
                    onClick={() => { setSelectedClaimId(null); setClaimQuery(""); }}
                    className="absolute right-2 top-1/2 -translate-y-1/2 p-1 rounded hover-elevate"
                  ><X className="h-4 w-4" /></button>
                )}
              </div>
              {showClaimList && !selectedClaim && (
                <div className="absolute z-20 mt-1 w-full rounded-md border border-border bg-popover shadow-lg max-h-64 overflow-auto">
                  {filteredClaims.length === 0 && <div className="px-3 py-2 text-sm text-muted-foreground">No matching claims</div>}
                  {filteredClaims.map((c) => (
                    <button
                      key={c.id}
                      data-testid={`option-claim-${c.id}`}
                      onClick={() => { setSelectedClaimId(c.id); setShowClaimList(false); }}
                      className="w-full text-left px-3 py-2 hover-elevate text-sm"
                    >
                      <div className="font-medium">{c.insuredName}</div>
                      <div className="text-xs text-muted-foreground">{c.carrier} · {c.propertyAddress}</div>
                    </button>
                  ))}
                </div>
              )}
            </div>

            {/* Pre-populated claim summary */}
            {selectedClaim && (
              <div className="rounded-lg border border-primary/30 bg-primary/5 p-4 mb-5" data-testid="card-claim-prefill">
                <div className="flex items-center gap-2 mb-2 text-sm font-semibold"><Link2 className="h-4 w-4 text-primary" /> Pre-populated from claim</div>
                <div className="grid grid-cols-2 sm:grid-cols-4 gap-3 text-sm">
                  <div><div className="text-xs text-muted-foreground">Insured</div><div className="font-medium">{selectedClaim.insuredName}</div></div>
                  <div><div className="text-xs text-muted-foreground">Carrier</div><div className="font-medium">{selectedClaim.carrier}</div></div>
                  <div><div className="text-xs text-muted-foreground">Carrier RCV</div><div className="font-medium">{fmtMoney(selectedClaim.carrierRcv)}</div></div>
                  <div><div className="text-xs text-muted-foreground">Deductible</div><div className="font-medium">{fmtMoney(selectedClaim.deductible)}</div></div>
                </div>
                {pkgData?.photos && pkgData.photos.length > 0 && (
                  <div className="text-xs text-muted-foreground mt-2">{pkgData.photos.length} existing photo(s) linked from this claim.</div>
                )}
              </div>
            )}

            {/* Contractor upload */}
            <div className="flex flex-col sm:flex-row gap-3 mb-3">
              <select
                data-testid="select-contractor-kind"
                value={contractorKind}
                onChange={(e) => setContractorKind(e.target.value)}
                className="h-10 rounded-md border border-input bg-background px-3 text-sm"
              >
                {CONTRACTOR_DOC_KINDS.map((k) => <option key={k.value} value={k.value}>{k.label}</option>)}
              </select>
            </div>
            <div
              data-testid="dropzone-contractor"
              onClick={() => contractorInputRef.current?.click()}
              onDragOver={(e) => { e.preventDefault(); setDragOver(true); }}
              onDragLeave={() => setDragOver(false)}
              onDrop={(e) => { e.preventDefault(); setDragOver(false); if (e.dataTransfer.files?.length) uploadFiles(e.dataTransfer.files, contractorKind); }}
              className={cn(
                "rounded-xl border-2 border-dashed p-8 text-center cursor-pointer transition-colors",
                dragOver ? "border-primary bg-primary/5" : "border-border hover:border-primary/50",
              )}
            >
              <Upload className="h-8 w-8 mx-auto mb-2 text-muted-foreground" />
              <p className="text-sm font-medium">Upload contractor estimate / EagleView / Hover / photos</p>
              <p className="text-xs text-muted-foreground mt-1">categorized as “{kindLabel(contractorKind)}”</p>
              <input
                ref={contractorInputRef}
                type="file"
                data-testid="input-contractor-files"
                multiple
                accept=".pdf,.jpg,.jpeg,.png"
                className="hidden"
                onChange={(e) => { const files = e.target.files ? Array.from(e.target.files) : []; e.target.value = ""; if (files.length) uploadFiles(files, contractorKind); }}
              />
            </div>

            {contractorDocs.length > 0 && (
              <div className="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 gap-3 mt-5" data-testid="grid-contractor-docs">
                {contractorDocs.map((d) => <DocThumb key={d.id} doc={d} onDelete={() => deleteDoc.mutate(d.id)} />)}
              </div>
            )}
          </div>

          <div className="flex justify-between">
            <Button variant="outline" onClick={() => setStep(1)}>Back</Button>
            <Button data-testid="button-next-step2" onClick={() => setStep(3)} className="gap-2">
              Next: Generate <ChevronRight className="h-4 w-4" />
            </Button>
          </div>
        </div>
      )}

      {/* ===== STEP 3 — Generate ===== */}
      {step === 3 && (
        <div className="space-y-5">
          <div className="rounded-xl border border-border bg-card p-6 text-center">
            <h2 className="text-base font-semibold mb-1">Step 3 — Generate rebuttal</h2>
            <p className="text-sm text-muted-foreground mb-2">
              {carrierDocs.length + contractorDocs.length} document(s) ready
              {selectedClaim ? ` · linked to ${selectedClaim.insuredName}` : ""}.
            </p>

            {!generating && (
              <Button
                data-testid="button-generate"
                onClick={runGenerate}
                className="mt-3 gap-2 bg-primary text-primary-foreground text-base px-8 py-6 hover-elevate"
              >
                <Sparkles className="h-5 w-5" /> Generate Claim Defense Package
              </Button>
            )}

            {generating && (
              <div className="mt-6 max-w-md mx-auto text-left space-y-3" data-testid="progress-stepper">
                {PIPELINE_STAGES.map((s, i) => {
                  const done = i < stageIdx;
                  const active = i === stageIdx;
                  return (
                    <div key={s} className="flex items-center gap-3">
                      {done ? <CheckCircle2 className="h-5 w-5 text-primary" />
                        : active ? <Loader2 className="h-5 w-5 text-primary animate-spin" />
                        : <div className="h-5 w-5 rounded-full border-2 border-muted-foreground/30" />}
                      <span className={cn("text-sm", done ? "text-foreground" : active ? "font-semibold" : "text-muted-foreground")}>{s}</span>
                    </div>
                  );
                })}
              </div>
            )}
          </div>
          {!generating && (
            <div className="flex justify-between">
              <Button variant="outline" onClick={() => setStep(2)}>Back</Button>
            </div>
          )}
        </div>
      )}

      {/* ===== STEP 4 — Results ===== */}
      {hasResults && (
        <div className="space-y-6" data-testid="results-view">
          {/* QC failed banner — prominent + self-explanatory so it is clear WHY
              carrier export is blocked and exactly what unlocks it. */}
          {qcFailed && (
            <div className="rounded-xl border-2 border-destructive bg-destructive/10 p-5" data-testid="banner-qc-failed">
              <div className="flex items-start gap-3">
                <AlertTriangle className="h-7 w-7 text-destructive shrink-0 mt-0.5" />
                <div className="flex-1">
                  <div className="text-lg font-bold text-destructive">QC audit failed — carrier-ready export is blocked</div>
                  <p className="text-sm text-destructive/90 mt-1">
                    This is working as designed. The system will <span className="font-semibold">never fabricate</span> code
                    citations, statutes, ordinances, or manufacturer requirements. Because no verified authority database
                    is connected yet, those columns are intentionally blank and the package cannot be sent to a carrier as-is.
                  </p>
                  <div className="mt-3 text-sm text-destructive/90">
                    <span className="font-semibold">To unlock the carrier-ready export</span>, every failing QC check below
                    must pass — a licensed adjuster/contractor must verify and fill in each code / manufacturer citation.
                  </div>
                  <div className="mt-3 rounded-lg bg-destructive/10 border border-destructive/40 p-3 text-sm text-destructive">
                    <span className="font-semibold">You can still work with the analysis now:</span> download a
                    <span className="font-semibold"> DRAFT copy</span> below. Every page is stamped
                    “UNVERIFIED DRAFT — NOT FOR CARRIER SUBMISSION” so it can be reviewed internally without risk of
                    being mistaken for a finished package.
                  </div>
                </div>
              </div>
            </div>
          )}

          {/* Executive Summary */}
          <div className="rounded-xl border border-border bg-card p-5" data-testid="card-exec-summary">
            <div className="flex items-center gap-2 mb-2"><FileCheck2 className="h-5 w-5 text-primary" /><h2 className="text-base font-semibold">Executive Summary</h2></div>
            <p className="text-sm leading-relaxed text-foreground/90">{pkg?.executiveSummary}</p>
          </div>

          {/* Dispute Matrix */}
          <div className="rounded-xl border border-border bg-card p-5" data-testid="card-dispute-matrix">
            <h2 className="text-base font-semibold mb-3">Dispute Matrix</h2>
            <div className="overflow-x-auto">
              <table className="w-full text-sm border-collapse">
                <thead>
                  <tr className="text-left border-b border-border">
                    {([
                      ["carrierPosition", "Carrier Position"],
                      ["contractorPosition", "Contractor Position"],
                      ["supportingEvidence", "Supporting Evidence"],
                      ["applicableCode", "Code"],
                      ["manufacturerReq", "Manufacturer Req"],
                      ["requestedRevision", "Requested Revision"],
                    ] as [keyof DisputeEntry, string][]).map(([col, label]) => (
                      <th key={col} className="py-2 px-2 font-semibold align-bottom">
                        <button onClick={() => toggleSort(col)} className="inline-flex items-center gap-1 hover:text-primary" data-testid={`sort-${col}`}>
                          {label} <ArrowUpDown className="h-3 w-3 opacity-50" />
                        </button>
                      </th>
                    ))}
                  </tr>
                </thead>
                <tbody>
                  {sortedMatrix.map((d) => (
                    <tr key={d.id} className="border-b border-border/60 align-top" data-testid={`row-dispute-${d.id}`}>
                      <td className="py-2 px-2"><span className="text-xs font-semibold text-brand-aqua block">{d.category}</span>{d.carrierPosition}</td>
                      <td className="py-2 px-2">{d.contractorPosition}</td>
                      <td className="py-2 px-2 text-muted-foreground">{d.supportingEvidence}</td>
                      <td className="py-2 px-2">{d.applicableCode ? d.applicableCode : <span className="text-destructive font-semibold">VERIFICATION REQUIRED</span>}</td>
                      <td className="py-2 px-2">{d.manufacturerReq ? d.manufacturerReq : <span className="text-destructive font-semibold">VERIFICATION REQUIRED</span>}</td>
                      <td className="py-2 px-2">{d.requestedRevision}</td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </div>

          {/* Variance Report */}
          {variance && (
            <div className="rounded-xl border border-border bg-card p-5" data-testid="card-variance">
              <h2 className="text-base font-semibold mb-1">Variance Report</h2>
              <p className="text-xs text-muted-foreground mb-3">{variance.note}</p>
              <div className="space-y-2">
                {variance.lines.map((ln, i) => (
                  <div key={i} className="rounded-lg border border-border p-3" data-testid={`variance-line-${i}`}>
                    <div className="font-medium text-sm">{ln.item}</div>
                    <div className="text-sm text-muted-foreground mt-0.5">
                      Carrier: <span className="text-foreground">{ln.carrierValue}</span> ·
                      Contractor: <span className="text-foreground">{ln.contractorValue}</span> ·
                      Variance: <span className="text-foreground font-medium">{ln.variance}</span>
                    </div>
                    <div className="text-xs text-muted-foreground mt-1">{ln.note}</div>
                  </div>
                ))}
              </div>
              {variance.opBase != null && (
                <div className="mt-3 rounded-lg bg-muted/50 p-3 text-sm">
                  <span className="font-semibold">Overhead &amp; Profit</span> — base {fmtMoney(variance.opBase)},
                  overhead (10%) {fmtMoney(variance.opOverhead)}, profit (10%) {fmtMoney(variance.opProfit)}.
                  <span className="text-muted-foreground"> Deductible applied once; O&amp;P counted once.</span>
                </div>
              )}
            </div>
          )}

          {/* QC Audit panel */}
          {qc && (
            <div className="rounded-xl border border-border bg-card p-5" data-testid="card-qc-audit">
              <h2 className="text-base font-semibold mb-3">QC Audit</h2>
              <div className="grid sm:grid-cols-2 gap-2">
                {qc.checks.map((c) => (
                  <div key={c.key} className="flex items-start gap-2 rounded-lg border border-border p-3" data-testid={`qc-${c.key}`}>
                    {c.passed
                      ? <CheckCircle2 className="h-4 w-4 text-brand-lime shrink-0 mt-0.5" />
                      : <XCircle className="h-4 w-4 text-destructive shrink-0 mt-0.5" />}
                    <div>
                      <div className={cn("text-sm font-medium flex items-center gap-2", c.passed ? "text-foreground" : "text-destructive")}>
                        <span className={cn("text-[10px] font-bold px-1.5 py-0.5 rounded", c.passed ? "bg-brand-lime/20 text-brand-lime" : "bg-destructive/15 text-destructive")}>{c.passed ? "PASS" : "FAIL"}</span>
                        {c.label}
                      </div>
                      <div className="text-xs text-muted-foreground mt-1">{c.detail}</div>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          )}

          {/* Download buttons */}
          <div className="rounded-xl border border-border bg-card p-5" data-testid="card-downloads">
            <h2 className="text-base font-semibold mb-1">Carrier-Ready Export</h2>
            <p className="text-xs text-muted-foreground mb-4">
              {qcFailed
                ? "Disabled: the QC audit failed. These files unlock automatically once every QC check passes (verified code/manufacturer citations required)."
                : "All reports passed QC and are ready to send to the carrier."}
            </p>
            <div className="grid sm:grid-cols-2 lg:grid-cols-3 gap-3">
              {REPORT_BUTTONS.map((r) => (
                <Button
                  key={r.kind}
                  data-testid={`button-download-${r.kind}`}
                  variant={r.kind === "full_package" ? "default" : "outline"}
                  disabled={qcFailed}
                  onClick={() => download(r.kind)}
                  className="justify-start gap-2"
                >
                  <Download className="h-4 w-4" /> {r.label}
                </Button>
              ))}
            </div>
          </div>

          {/* DRAFT downloads — always available; every page is watermarked
              "UNVERIFIED DRAFT". Shown prominently only when carrier export is blocked. */}
          {qcFailed && (
            <div className="rounded-xl border-2 border-brand-aqua bg-brand-aqua/5 p-5" data-testid="card-draft-downloads">
              <div className="flex items-center gap-2 mb-1">
                <FileWarning className="h-5 w-5 text-brand-aqua" />
                <h2 className="text-base font-semibold">Download DRAFT (marked UNVERIFIED)</h2>
              </div>
              <p className="text-xs text-muted-foreground mb-4">
                Usable now for internal review. Every page is stamped
                <span className="font-semibold text-destructive"> “UNVERIFIED DRAFT — NOT FOR CARRIER SUBMISSION.”</span>{" "}
                Do not send these to a carrier.
              </p>
              <div className="grid sm:grid-cols-2 lg:grid-cols-3 gap-3">
                {REPORT_BUTTONS.map((r) => (
                  <Button
                    key={r.kind}
                    data-testid={`button-draft-${r.kind}`}
                    variant={r.kind === "full_package" ? "default" : "outline"}
                    onClick={() => download(r.kind, true)}
                    className="justify-start gap-2"
                  >
                    <Download className="h-4 w-4" /> {r.label}
                  </Button>
                ))}
              </div>
            </div>
          )}

          <div className="flex justify-start">
            <Button variant="outline" onClick={() => { setStep(1); }}>Start a new package</Button>
          </div>
        </div>
      )}
    </div>
  );
}

// Fetch a short-lived signed URL for a document image (private bucket) using the
// bearer-authenticated API, then bind it to <img>.
function DocThumbImg({ doc }: { doc: DefenseDoc }) {
  const { data: url, isLoading } = useQuery({
    queryKey: ["defense-doc-thumb", doc.id],
    staleTime: 50 * 60 * 1000,
    queryFn: async () => {
      const res = await apiRequest("GET", `/api/claim-defense/documents/${doc.id}/raw?json=1`);
      const body = await res.json();
      return (body?.url as string) || "";
    },
  });
  if (isLoading || !url) return <div className="h-full w-full animate-pulse bg-muted" data-testid="doc-thumb-loading" />;
  return <img src={url} alt={doc.originalName || doc.filename} className="h-full w-full object-cover" />;
}

// ---- Document thumbnail card -------------------------------------------------
function DocThumb({ doc, onDelete }: { doc: DefenseDoc; onDelete: () => void }) {
  return (
    <div className="relative rounded-lg border border-border overflow-hidden bg-muted/30 group" data-testid={`doc-${doc.id}`}>
      <div className="aspect-[4/3] flex items-center justify-center bg-background">
        {isImage(doc) ? (
          <DocThumbImg doc={doc} />
        ) : (
          <FileText className="h-10 w-10 text-muted-foreground" />
        )}
      </div>
      <div className="p-2">
        <div className="text-[11px] font-medium truncate" title={doc.originalName || doc.filename}>{doc.originalName || doc.filename}</div>
        <div className="text-[10px] text-muted-foreground">{kindLabel(doc.kind)}</div>
      </div>
      <button
        onClick={(e) => { e.stopPropagation(); onDelete(); }}
        data-testid={`button-delete-doc-${doc.id}`}
        className="absolute top-1 right-1 h-6 w-6 rounded-full bg-background/90 border border-border flex items-center justify-center opacity-0 group-hover:opacity-100 transition-opacity hover-elevate"
        aria-label="Remove"
      ><X className="h-3.5 w-3.5" /></button>
    </div>
  );
}
