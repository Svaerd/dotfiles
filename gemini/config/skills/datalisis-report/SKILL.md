---
name: datalisis-report
description: Write, trim, or audit data-analysis reports (.md and .pdf) with strict numerical grounding, anti-slop prose, and PDF layout verification. Activate ONLY when working inside `/home/host2/Projects/datalisis` (any sub-project) or when explicitly invoked by name (`datalisis-report`).
---

# Datalisis Report Writing & Audit

Write crisp, evidence-grounded analytical reports in Bahasa Indonesia (or English when requested or prompted in English). Every claim traces directly to executed outputs (`outputs/*.csv`, notebooks, or verified tool output).

## 1. Grounding & Structure

1. **Read actual outputs first.** Pull every count, share, median, and threshold directly from executed summary CSVs or notebook cell outputs. Never estimate or extrapolate unprinted numbers.
2. **State denominators and limits.** Report non-null counts, coverage ceilings (e.g., top-100 slice vs full population), and censoring/missingness mechanics next to the indicators they affect.
3. **Standard section flow:**
   - Title, period/snapshot subtitle, and 2-line source pointer (data, notebook, `outputs/`).
   - `Ringkasan Eksekutif`: 3-5 numbered findings with exact numbers + 1 short paragraph or numbered list of scope limits.
   - `1. Ruang Lingkup & Kondisi Data`: row/column scope, missingness, duplicates, outliers, and cleaning rules.
   - Analytical sections (2..N): thematic findings, tables, and embedded charts (`outputs/*.png`, 180 dpi).
   - `Keterbatasan` & `Langkah Berikutnya` / `Status Tata Kelola`: concise, actionable items.

## 2. Density & Table Design (PDF-Ready)

- **Target density:** Aim for **10-20 PDF pages (~2,500-4,500 words)**, scaling flexibly only when multi-source scope requires it.
- **No table narration:** Write 1-3 sentences per table highlighting the pattern, contrast, or anomaly. Leave full long-tail rows in `outputs/*.csv`.
- **Compact tables:** Keep Markdown tables to **<= 5-6 columns**. Combine related values when helpful (e.g., `n (%)` or `Asli / Var -> Gab`) and use compact units (`rb`, `jt`, `%`) so numbers never wrap mid-digit in PDF.

## 3. Prose & Anti-Slop Rules

Write in the clean voice of `report.md` and `report-lti.md`:

- **Active voice:** Name the actor (`Audit ini menemukan`, `Skrip memetakan`, `Notebook menghitung`, `Data menunjukkan`) rather than actorless passives (`ditemukan`, `dilakukan`, `disajikan`, `diterapkan`).
- **Plain punctuation:** Use standard hyphens (`-`), colons (`:`), or commas (`,`). Keep **0** em-dashes (`—`), **0** en-dashes (`–`), and **0** Unicode minus (`−`).
- **Clean formatting:** Use headings (`##`, `###`), short paragraphs, and numbered lists. Keep **0** inline-header bullets (`- **Label:** ...`) and **0** decorative `**bold**` spans inside body sentences or table cells.
- **Direct statements:** State facts without binary contrasts (`bukanlah X, melainkan Y`), puffery (`sangat krusial`, `tulang punggung`, `sangat kontras`), or metadiscourse (`Catatan penting`, `terlihat jelas`, `wajib diperhatikan`).

## 4. Mandatory Build & Verification Gate

Run these steps before marking any report complete:

1. **Anti-slop lint:** Run the bundled checker on the target Markdown file and fix every reported hit until it exits `0`:
   ```bash
   python3 ~/.gemini/config/skills/datalisis-report/scripts/lint_report.py <report.md>
   ```
2. **Numeric spot-check:** Confirm headline counts and percentages in `<report.md>` match `outputs/*.csv`.
3. **Render PDF:** Generate `<report.pdf>` with `genoffice` `create_pdf` (`force: true`).
4. **Visual inspection:** Render `<report.pdf>` with `genoffice` `render` (`grid: true` into `/tmp` or scratch directory, never inside the repo) and inspect the grid + sample table/chart pages via `read_file` to verify zero clipped charts, zero mid-number wraps, and clean pagination.
