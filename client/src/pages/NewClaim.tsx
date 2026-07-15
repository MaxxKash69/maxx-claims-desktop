import { useState } from "react";
import { useLocation } from "wouter";
import { apiRequest, queryClient } from "@/lib/queryClient";
import { Upload, FileText, Loader2, ArrowLeft, ArrowRight, Camera, Check } from "lucide-react";
import { CARRIERS, LOSS_TYPES } from "@/lib/types";
import { useToast } from "@/hooks/use-toast";

type Step = 1 | 2 | 3;

interface ExtractedFields {
  carrier: { value: string | null; confidence: string };
  claimNumber: { value: string | null; confidence: string };
  policyNumber: { value: string | null; confidence: string };
  insuredName: { value: string | null; confidence: string };
  propertyAddress: { value: string | null; confidence: string };
  dateOfLoss: { value: string | null; confidence: string };
  carrierRcv: { value: number | null; confidence: string };
  carrierAcv: { value: number | null; confidence: string };
  deductible: { value: number | null; confidence: string };
  netClaim: { value: number | null; confidence: string };
  adjusterName: { value: string | null; confidence: string };
  adjusterEmail: { value: string | null; confidence: string };
  adjusterPhone: { value: string | null; confidence: string };
}

interface ClaimForm {
  insuredName: string;
  carrier: string;
  claimNumber: string;
  policyNumber: string;
  adjusterName: string;
  adjusterEmail: string;
  adjusterPhone: string;
  propertyAddress: string;
  propertyCity: string;
  propertyState: string;
  propertyZip: string;
  dateOfLoss: string;
  typeOfLoss: string;
  carrierRcv: string;
  carrierAcv: string;
  deductible: string;
  netClaim: string;
  notes: string;
}

const EMPTY: ClaimForm = {
  insuredName: "", carrier: "", claimNumber: "", policyNumber: "",
  adjusterName: "", adjusterEmail: "", adjusterPhone: "",
  propertyAddress: "", propertyCity: "", propertyState: "OK", propertyZip: "",
  dateOfLoss: "", typeOfLoss: "Wind",
  carrierRcv: "", carrierAcv: "", deductible: "", netClaim: "", notes: "",
};

export default function NewClaimPage() {
  const [step, setStep] = useState<Step>(1);
  const [form, setForm] = useState<ClaimForm>(EMPTY);
  const [reportPath, setReportPath] = useState<string | null>(null);
  const [ocrSource, setOcrSource] = useState<string | null>(null);
  const [confidences, setConfidences] = useState<Record<string, string>>({});
  const [scanning, setScanning] = useState(false);
  const [scanStep, setScanStep] = useState<string>("");
  const [saving, setSaving] = useState(false);
  const [, navigate] = useLocation();
  const [pendingPhotos, setPendingPhotos] = useState<File[]>([]);
  const { toast } = useToast();

  const upd = (k: keyof ClaimForm, v: string) => setForm((f) => ({ ...f, [k]: v }));

  const handleScan = async (file: File) => {
    setScanning(true);
    setScanStep("Uploading file…");
    try {
      const fd = new FormData();
      fd.append("file", file);
      setScanStep("Reading document…");
      const res = await apiRequest("POST", "/api/ocr", fd);
      const j: { path: string; ocrSource: string; fields: ExtractedFields | null; text: string } = await res.json();
      setReportPath(j.path);
      setOcrSource(j.ocrSource);
      if (j.fields) {
        setScanStep("Extracting fields…");
        const f = j.fields;
        const c: Record<string, string> = {};
        const next: ClaimForm = { ...EMPTY };
        if (f.insuredName.value) { next.insuredName = f.insuredName.value; c.insuredName = f.insuredName.confidence; }
        if (f.carrier.value) { next.carrier = f.carrier.value; c.carrier = f.carrier.confidence; }
        if (f.claimNumber.value) { next.claimNumber = f.claimNumber.value; c.claimNumber = f.claimNumber.confidence; }
        if (f.policyNumber.value) { next.policyNumber = f.policyNumber.value; c.policyNumber = f.policyNumber.confidence; }
        if (f.adjusterName.value) { next.adjusterName = f.adjusterName.value; c.adjusterName = f.adjusterName.confidence; }
        if (f.adjusterEmail.value) { next.adjusterEmail = f.adjusterEmail.value; c.adjusterEmail = f.adjusterEmail.confidence; }
        if (f.adjusterPhone.value) { next.adjusterPhone = f.adjusterPhone.value; c.adjusterPhone = f.adjusterPhone.confidence; }
        if (f.propertyAddress.value) { next.propertyAddress = f.propertyAddress.value; c.propertyAddress = f.propertyAddress.confidence; }
        if (f.dateOfLoss.value) { next.dateOfLoss = f.dateOfLoss.value; c.dateOfLoss = f.dateOfLoss.confidence; }
        if (f.carrierRcv.value != null) { next.carrierRcv = String(f.carrierRcv.value); c.carrierRcv = f.carrierRcv.confidence; }
        if (f.carrierAcv.value != null) { next.carrierAcv = String(f.carrierAcv.value); c.carrierAcv = f.carrierAcv.confidence; }
        if (f.deductible.value != null) { next.deductible = String(f.deductible.value); c.deductible = f.deductible.confidence; }
        if (f.netClaim.value != null) { next.netClaim = String(f.netClaim.value); c.netClaim = f.netClaim.confidence; }
        setForm(next);
        setConfidences(c);
      }
      setScanStep("Done");
      setTimeout(() => setStep(2), 250);
    } catch (e: any) {
      toast({ title: "Upload failed", description: e?.message || "Could not process file", variant: "destructive" });
    } finally {
      setScanning(false);
      setScanStep("");
    }
  };

  const handleSave = async () => {
    if (!form.insuredName || !form.carrier || !form.propertyAddress) {
      toast({ title: "Required", description: "Insured name, carrier, and property address are required.", variant: "destructive" });
      setStep(2);
      return;
    }
    setSaving(true);
    try {
      const payload: any = {
        insuredName: form.insuredName,
        carrier: form.carrier,
        claimNumber: form.claimNumber || null,
        policyNumber: form.policyNumber || null,
        adjusterName: form.adjusterName || null,
        adjusterEmail: form.adjusterEmail || null,
        adjusterPhone: form.adjusterPhone || null,
        propertyAddress: form.propertyAddress,
        propertyCity: form.propertyCity || null,
        propertyState: form.propertyState || "OK",
        propertyZip: form.propertyZip || null,
        dateOfLoss: form.dateOfLoss || null,
        typeOfLoss: form.typeOfLoss || null,
        status: "new",
        notes: form.notes || null,
        adjusterReportPath: reportPath,
      };
      const num = (s: string): number | null => s.trim() === "" ? null : Number(s.replace(/[$,]/g, ""));
      payload.carrierRcv = num(form.carrierRcv);
      payload.carrierAcv = num(form.carrierAcv);
      payload.deductible = num(form.deductible);
      payload.netClaim = num(form.netClaim);

      const res = await apiRequest("POST", "/api/claims", payload);
      const j = await res.json();
      const newId = j.claim.id;

      // Upload photos if any
      if (pendingPhotos.length > 0) {
        const fd = new FormData();
        pendingPhotos.forEach((p) => fd.append("photos", p));
        fd.append("category", "damage");
        await apiRequest("POST", `/api/claims/${newId}/photos`, fd);
      }

      await queryClient.invalidateQueries({ queryKey: ["/api/claims"] });
      toast({ title: "Claim created", description: `${form.insuredName} added to the desktop.` });
      navigate(`/claim/${newId}`);
    } catch (e: any) {
      toast({ title: "Save failed", description: e?.message || "Could not save claim", variant: "destructive" });
    } finally {
      setSaving(false);
    }
  };

  return (
    <div className="p-4 md:p-8 max-w-3xl mx-auto">
      <div className="mb-6">
        <div className="text-xs uppercase tracking-[0.22em] text-muted-foreground accent-bar">New Claim</div>
        <h1 className="text-xl font-bold mt-1">Add a claim</h1>
      </div>

      {/* Progress */}
      <div className="flex items-center gap-2 mb-8">
        {[1, 2, 3].map((s) => (
          <div key={s} className="flex-1 flex items-center gap-2">
            <div className={`h-7 w-7 rounded-full flex items-center justify-center text-xs font-bold border ${
              step >= s ? "bg-primary text-primary-foreground border-primary" : "border-border text-muted-foreground"
            }`}>
              {step > s ? <Check className="h-3.5 w-3.5" /> : s}
            </div>
            <div className={`flex-1 h-0.5 ${step > s ? "bg-primary" : "bg-border"} ${s === 3 ? "hidden" : ""}`} />
          </div>
        ))}
      </div>

      {step === 1 && (
        <Step1 onScan={handleScan} scanning={scanning} scanStep={scanStep} onSkip={() => setStep(2)} />
      )}
      {step === 2 && (
        <Step2
          form={form}
          upd={upd}
          confidences={confidences}
          ocrSource={ocrSource}
          onBack={() => setStep(1)}
          onNext={() => setStep(3)}
        />
      )}
      {step === 3 && (
        <Step3
          pendingPhotos={pendingPhotos}
          setPendingPhotos={setPendingPhotos}
          notes={form.notes}
          setNotes={(v: string) => upd("notes", v)}
          onBack={() => setStep(2)}
          onSave={handleSave}
          saving={saving}
        />
      )}
    </div>
  );
}

function Step1({ onScan, scanning, scanStep, onSkip }: any) {
  return (
    <div className="space-y-4">
      <label
        className={`block border-2 border-dashed rounded-lg p-8 md:p-12 text-center cursor-pointer transition hover:border-primary hover:bg-primary/5 ${
          scanning ? "border-primary bg-primary/5 pointer-events-none" : "border-border"
        }`}
        data-testid="dropzone-upload"
      >
        <input
          type="file"
          accept="application/pdf,image/*"
          className="hidden"
          disabled={scanning}
          onChange={(e) => {
            const f = e.target.files?.[0];
            if (f) onScan(f);
          }}
        />
        {scanning ? (
          <div className="flex flex-col items-center gap-3">
            <Loader2 className="h-8 w-8 text-primary animate-spin" />
            <div className="font-semibold">{scanStep}</div>
            <div className="text-xs text-muted-foreground">This usually takes a few seconds…</div>
          </div>
        ) : (
          <div className="flex flex-col items-center gap-2">
            <Upload className="h-8 w-8 text-primary" />
            <div className="font-semibold">Drop or click to upload</div>
            <div className="text-sm text-muted-foreground">Adjuster report PDF or photo (JPEG, PNG)</div>
          </div>
        )}
      </label>

      <div className="text-center">
        <button onClick={onSkip} className="text-sm text-muted-foreground hover:text-primary underline underline-offset-4" data-testid="link-skip-ocr">
          Skip OCR — enter manually →
        </button>
      </div>
    </div>
  );
}

function ConfBadge({ c }: { c?: string }) {
  if (!c || c === "none") return null;
  const cls = c === "high" ? "bg-[hsl(78_82%_43%/0.18)] text-[hsl(78_82%_43%)] border-[hsl(78_82%_43%/0.4)]" :
              c === "medium" ? "bg-[hsl(188_78%_64%/0.16)] text-[hsl(192_60%_50%)] border-[hsl(188_78%_64%/0.4)]" :
              "bg-muted text-muted-foreground border-border";
  return <span className={`text-[9px] uppercase tracking-wider border rounded px-1.5 py-0.5 ml-2 ${cls}`}>{c}</span>;
}

function Field({ label, conf, children }: { label: string; conf?: string; children: any }) {
  return (
    <label className="block">
      <span className="text-xs uppercase tracking-wider text-muted-foreground mb-1 flex items-center">
        {label} <ConfBadge c={conf} />
      </span>
      {children}
    </label>
  );
}

const inputClass = "w-full bg-card border border-border rounded-md px-3 py-2 text-sm focus:outline-none focus:border-primary focus:ring-1 focus:ring-primary";

function Step2({ form, upd, confidences, ocrSource, onBack, onNext }: any) {
  return (
    <div className="space-y-4">
      {ocrSource === "image-unavailable" && (
        <div className="text-xs p-3 rounded-md border border-border bg-muted text-muted-foreground">
          OCR for images isn't available in this build — pre-filled values come from the file's embedded text, if any. Edit anything you need below.
        </div>
      )}
      {ocrSource === "pdf-text" && (
        <div className="text-xs p-3 rounded-md border border-[hsl(78_82%_43%/0.3)] bg-[hsl(78_82%_43%/0.08)] text-[hsl(78_82%_30%)] dark:text-[hsl(78_82%_70%)]">
          ✓ Extracted text from PDF. Review each field and adjust as needed.
        </div>
      )}

      <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
        <Field label="Insured name *" conf={confidences.insuredName}>
          <input className={inputClass} required value={form.insuredName} onChange={(e) => upd("insuredName", e.target.value)} data-testid="input-insured-name" />
        </Field>
        <Field label="Carrier *" conf={confidences.carrier}>
          <input list="carriers" className={inputClass} required value={form.carrier} onChange={(e) => upd("carrier", e.target.value)} data-testid="input-carrier" />
          <datalist id="carriers">{CARRIERS.map((c) => <option key={c} value={c} />)}</datalist>
        </Field>
        <Field label="Claim #" conf={confidences.claimNumber}>
          <input className={inputClass + " font-mono"} value={form.claimNumber} onChange={(e) => upd("claimNumber", e.target.value)} data-testid="input-claim-number" />
        </Field>
        <Field label="Policy #" conf={confidences.policyNumber}>
          <input className={inputClass + " font-mono"} value={form.policyNumber} onChange={(e) => upd("policyNumber", e.target.value)} data-testid="input-policy-number" />
        </Field>
        <Field label="Date of loss" conf={confidences.dateOfLoss}>
          <input className={inputClass} placeholder="e.g. 2024-03-14 or 03/14/2024" value={form.dateOfLoss} onChange={(e) => upd("dateOfLoss", e.target.value)} />
        </Field>
        <Field label="Type of loss">
          <select className={inputClass} value={form.typeOfLoss} onChange={(e) => upd("typeOfLoss", e.target.value)}>
            {LOSS_TYPES.map((l) => <option key={l} value={l}>{l}</option>)}
          </select>
        </Field>

        <div className="md:col-span-2 mt-2 text-xs uppercase tracking-[0.22em] text-muted-foreground accent-bar">Property</div>
        <Field label="Address *" conf={confidences.propertyAddress}>
          <input className={inputClass} required value={form.propertyAddress} onChange={(e) => upd("propertyAddress", e.target.value)} data-testid="input-property-address" />
        </Field>
        <div className="grid grid-cols-3 gap-2">
          <Field label="City"><input className={inputClass} value={form.propertyCity} onChange={(e) => upd("propertyCity", e.target.value)} /></Field>
          <Field label="State"><input className={inputClass} value={form.propertyState} onChange={(e) => upd("propertyState", e.target.value)} /></Field>
          <Field label="Zip"><input className={inputClass} value={form.propertyZip} onChange={(e) => upd("propertyZip", e.target.value)} /></Field>
        </div>

        <div className="md:col-span-2 mt-2 text-xs uppercase tracking-[0.22em] text-muted-foreground accent-bar">Adjuster</div>
        <Field label="Name" conf={confidences.adjusterName}><input className={inputClass} value={form.adjusterName} onChange={(e) => upd("adjusterName", e.target.value)} /></Field>
        <Field label="Email" conf={confidences.adjusterEmail}><input className={inputClass} value={form.adjusterEmail} onChange={(e) => upd("adjusterEmail", e.target.value)} /></Field>
        <Field label="Phone" conf={confidences.adjusterPhone}><input className={inputClass} value={form.adjusterPhone} onChange={(e) => upd("adjusterPhone", e.target.value)} /></Field>

        <div className="md:col-span-2 mt-2 text-xs uppercase tracking-[0.22em] text-muted-foreground accent-bar">Financials</div>
        <Field label="Carrier RCV" conf={confidences.carrierRcv}><input className={inputClass} value={form.carrierRcv} onChange={(e) => upd("carrierRcv", e.target.value)} /></Field>
        <Field label="Carrier ACV" conf={confidences.carrierAcv}><input className={inputClass} value={form.carrierAcv} onChange={(e) => upd("carrierAcv", e.target.value)} /></Field>
        <Field label="Deductible" conf={confidences.deductible}><input className={inputClass} value={form.deductible} onChange={(e) => upd("deductible", e.target.value)} /></Field>
        <Field label="Net Claim" conf={confidences.netClaim}><input className={inputClass} value={form.netClaim} onChange={(e) => upd("netClaim", e.target.value)} /></Field>
      </div>

      <div className="flex justify-between pt-4">
        <button onClick={onBack} className="flex items-center gap-2 px-4 py-2 text-sm rounded-md border border-border hover-elevate" data-testid="button-back">
          <ArrowLeft className="h-4 w-4" /> Back
        </button>
        <button onClick={onNext} className="flex items-center gap-2 px-5 py-2.5 text-sm rounded-md bg-primary text-primary-foreground font-semibold glow-pink hover:brightness-110" data-testid="button-next">
          Save &amp; Continue <ArrowRight className="h-4 w-4" />
        </button>
      </div>
    </div>
  );
}

function Step3({ pendingPhotos, setPendingPhotos, notes, setNotes, onBack, onSave, saving }: any) {
  return (
    <div className="space-y-5">
      <div>
        <div className="text-xs uppercase tracking-wider text-muted-foreground mb-2">Photos</div>
        <div className="flex flex-col md:flex-row gap-3">
          <label className="flex-1 border border-border rounded-md p-4 text-center cursor-pointer hover-elevate flex items-center justify-center gap-2 min-h-[60px]" data-testid="label-take-photo">
            <Camera className="h-5 w-5 text-primary" />
            <span className="font-semibold">Take Photo</span>
            <input type="file" accept="image/*" capture="environment" multiple hidden onChange={(e) => setPendingPhotos((p: File[]) => [...p, ...Array.from(e.target.files || [])])} />
          </label>
          <label className="flex-1 border border-border rounded-md p-4 text-center cursor-pointer hover-elevate flex items-center justify-center gap-2 min-h-[60px]" data-testid="label-upload-photo">
            <Upload className="h-5 w-5" />
            <span className="font-semibold">Upload Photos</span>
            <input type="file" accept="image/*" multiple hidden onChange={(e) => setPendingPhotos((p: File[]) => [...p, ...Array.from(e.target.files || [])])} />
          </label>
        </div>
        {pendingPhotos.length > 0 && (
          <div className="mt-3 grid grid-cols-3 md:grid-cols-6 gap-2">
            {pendingPhotos.map((f: File, i: number) => (
              <div key={i} className="aspect-square bg-muted border border-border rounded overflow-hidden">
                <img src={URL.createObjectURL(f)} alt="" className="w-full h-full object-cover" />
              </div>
            ))}
          </div>
        )}
      </div>

      <div>
        <div className="text-xs uppercase tracking-wider text-muted-foreground mb-2">Notes</div>
        <textarea
          rows={5}
          className={inputClass + " font-sans"}
          value={notes}
          onChange={(e) => setNotes(e.target.value)}
          placeholder="Initial notes about the claim, scope, condition, anything weird…"
          data-testid="textarea-notes"
        />
      </div>

      <div className="flex justify-between pt-2">
        <button onClick={onBack} className="flex items-center gap-2 px-4 py-2 text-sm rounded-md border border-border hover-elevate" data-testid="button-back-3">
          <ArrowLeft className="h-4 w-4" /> Back
        </button>
        <button
          onClick={onSave}
          disabled={saving}
          className="flex items-center gap-2 px-5 py-2.5 text-sm rounded-md bg-primary text-primary-foreground font-semibold glow-pink hover:brightness-110 disabled:opacity-50"
          data-testid="button-save-claim"
        >
          {saving ? <Loader2 className="h-4 w-4 animate-spin" /> : <Check className="h-4 w-4" />}
          Save Claim
        </button>
      </div>
    </div>
  );
}
