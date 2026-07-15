// Lightweight OCR / text extraction. PDF text-extraction primary; image OCR not bundled.
import fs from "node:fs/promises";
import path from "node:path";
import os from "node:os";
import { randomUUID } from "node:crypto";

export interface OcrResult {
  text: string;
  source: "pdf-text" | "image-unavailable" | "error";
}

export async function extractText(filePath: string): Promise<OcrResult> {
  const ext = path.extname(filePath).toLowerCase();
  if (ext === ".pdf") {
    try {
      // pdf-parse v2 exposes a PDFParse class (not a callable function).
      const mod: any = await import("pdf-parse");
      const PDFParse: any = mod.PDFParse || (mod.default && mod.default.PDFParse);
      const buf = await fs.readFile(filePath);
      if (typeof PDFParse === "function") {
        const parser = new PDFParse({ data: new Uint8Array(buf) });
        try {
          const data = await parser.getText();
          return { text: data?.text || "", source: "pdf-text" };
        } finally {
          if (typeof parser.destroy === "function") {
            await parser.destroy().catch(() => {});
          }
        }
      }
      // Fallback: legacy callable export (pdf-parse v1).
      const pdfParse: any = mod.default || mod;
      if (typeof pdfParse === "function") {
        const data = await pdfParse(buf);
        return { text: data.text || "", source: "pdf-text" };
      }
      console.error("pdf-parse: no usable export found");
      return { text: "", source: "error" };
    } catch (e) {
      console.error("pdf-parse failed:", e);
      return { text: "", source: "error" };
    }
  }
  // Image OCR: we don't ship tesseract in production bundle to keep things lean.
  return { text: "", source: "image-unavailable" };
}

// Extract text from an in-memory buffer. Files now live in Supabase Storage, not
// on the local disk, so OCR operates on a short-lived temp file that is removed
// immediately afterward (nothing is persisted to the local filesystem).
export async function extractTextFromBuffer(
  buffer: Buffer,
  ext: string,
): Promise<OcrResult> {
  const safeExt = ext && ext.startsWith(".") ? ext.toLowerCase() : `.${(ext || "bin").toLowerCase()}`;
  const tmpPath = path.join(os.tmpdir(), `maxx-ocr-${randomUUID()}${safeExt}`);
  try {
    await fs.writeFile(tmpPath, buffer);
    return await extractText(tmpPath);
  } finally {
    await fs.unlink(tmpPath).catch(() => {});
  }
}
