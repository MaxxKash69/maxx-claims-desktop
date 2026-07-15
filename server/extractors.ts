// Structured field extraction from raw OCR/PDF text.
// Each extractor returns { value, confidence }.

export type Conf = "high" | "medium" | "low" | "none";

export interface Field<T> {
  value: T | null;
  confidence: Conf;
}

const KNOWN_CARRIERS = [
  "Country Financial", "State Farm", "Allstate", "Farmers", "Liberty Mutual",
  "USAA", "Travelers", "Nationwide", "American Family", "Progressive",
  "Erie", "Auto-Owners", "Shelter", "Safeco",
];

function firstMatch(text: string, re: RegExp): string | null {
  const m = text.match(re);
  return m ? (m[1] ?? m[0]).trim() : null;
}

function parseMoney(s: string | null): number | null {
  if (!s) return null;
  const cleaned = s.replace(/[$,()]/g, "").trim();
  const n = parseFloat(cleaned);
  return Number.isFinite(n) ? n : null;
}

export interface ExtractedFields {
  carrier: Field<string>;
  claimNumber: Field<string>;
  policyNumber: Field<string>;
  insuredName: Field<string>;
  propertyAddress: Field<string>;
  dateOfLoss: Field<string>;
  carrierRcv: Field<number>;
  carrierAcv: Field<number>;
  deductible: Field<number>;
  netClaim: Field<number>;
  adjusterName: Field<string>;
  adjusterEmail: Field<string>;
  adjusterPhone: Field<string>;
}

export function extractFields(rawText: string): ExtractedFields {
  const text = rawText.replace(/\r/g, "");
  const lines = text.split("\n").map((l) => l.trim());

  // Carrier — match against known list, case-insensitive
  let carrierVal: string | null = null;
  let carrierConf: Conf = "none";
  for (const c of KNOWN_CARRIERS) {
    if (new RegExp(`\\b${c.replace(/[-/\\^$*+?.()|[\]{}]/g, "\\$&")}\\b`, "i").test(text)) {
      carrierVal = c;
      carrierConf = "high";
      break;
    }
  }

  const claimNumber = firstMatch(
    text,
    /(?:Claim\s*(?:Number|#|No)\.?\s*:?)\s*([A-Z0-9][\w\-]{3,})/i,
  );
  const policyNumber = firstMatch(
    text,
    /(?:Policy\s*(?:Number|#|No)\.?\s*:?)\s*([A-Z0-9][\w\-]{3,})/i,
  );

  // Insured: search labels
  let insuredName: string | null = null;
  const insuredLine = lines.findIndex((l) => /^Insured\s*:/i.test(l));
  if (insuredLine >= 0) {
    insuredName = lines[insuredLine].replace(/^Insured\s*:\s*/i, "").trim();
    if (!insuredName && lines[insuredLine + 1]) insuredName = lines[insuredLine + 1];
  }

  // Property address (collect 1-3 lines after "Property:")
  let propertyAddress: string | null = null;
  const propLine = lines.findIndex((l) => /^Property\s*(?:Address)?\s*:/i.test(l));
  if (propLine >= 0) {
    const inline = lines[propLine].replace(/^Property\s*(?:Address)?\s*:\s*/i, "").trim();
    const next = [inline, lines[propLine + 1] || "", lines[propLine + 2] || ""]
      .filter((s) => s && !/^[A-Z][A-Za-z ]+:/.test(s))
      .join(", ")
      .replace(/, ?, ?/g, ", ");
    propertyAddress = next.replace(/,\s*$/, "").trim();
  }

  const dateOfLoss = firstMatch(
    text,
    /(?:Date\s*of\s*Loss|Loss\s*Date|DOL)\s*:?\s*([0-9]{1,2}[\/\-][0-9]{1,2}[\/\-][0-9]{2,4}|[A-Z][a-z]+\s+\d{1,2},?\s+\d{4})/i,
  );

  const carrierRcv = parseMoney(firstMatch(text, /(?:Replacement\s*Cost\s*Value)\s*:?\s*\$?\(?([\d,]+\.\d{2})/i));
  const carrierAcv = parseMoney(firstMatch(text, /(?:Actual\s*Cash\s*Value)\s*:?\s*\$?\(?([\d,]+\.\d{2})/i));
  const deductible = parseMoney(firstMatch(text, /(?:Deductible)\s*:?\s*\$?\(?([\d,]+\.\d{2})/i));
  const netClaim = parseMoney(firstMatch(text, /(?:Net\s*Claim)\s*:?\s*\$?\(?([\d,]+\.\d{2})/i));

  const adjusterEmail = firstMatch(text, /([A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,})/i);
  const adjusterPhone = firstMatch(text, /(\(?\d{3}\)?[\s.-]?\d{3}[\s.-]?\d{4})/);
  let adjusterName: string | null = null;
  const adjLine = lines.findIndex((l) => /^Adjuster\s*:/i.test(l));
  if (adjLine >= 0) {
    adjusterName = lines[adjLine].replace(/^Adjuster\s*:\s*/i, "").trim();
  }

  const wrap = <T>(v: T | null, c: Conf = "medium"): Field<T> => ({ value: v, confidence: v == null ? "none" : c });

  return {
    carrier: { value: carrierVal, confidence: carrierConf },
    claimNumber: wrap(claimNumber, "high"),
    policyNumber: wrap(policyNumber, "high"),
    insuredName: wrap(insuredName, "medium"),
    propertyAddress: wrap(propertyAddress, "medium"),
    dateOfLoss: wrap(dateOfLoss, "high"),
    carrierRcv: wrap(carrierRcv, "high"),
    carrierAcv: wrap(carrierAcv, "high"),
    deductible: wrap(deductible, "high"),
    netClaim: wrap(netClaim, "high"),
    adjusterName: wrap(adjusterName, "low"),
    adjusterEmail: wrap(adjusterEmail, "medium"),
    adjusterPhone: wrap(adjusterPhone, "medium"),
  };
}
