#!/usr/bin/env python3
"""Hard-gate anti-slop and PDF-readiness lint for datalisis Markdown reports."""

import re
import sys


SLOP_REGEXES = [
    ("binary_contrast", r"\bbukanlah\b|\bmelainkan\b"),
    ("puffery", r"\bkrusial\b|\btulang punggung\b|\bsangat kontras\b"),
    ("metadiscourse", r"\bterlihat jelas\b|\bwajib diperhatikan\b|\bcatatan penting\b"),
    ("actorless_passive", r"\bditemukan\b|\bdilakukan\b|\bdisajikan\b|\bditerapkan\b"),
]


def lint_markdown(path: str) -> list[str]:
    with open(path, encoding="utf-8") as f:
        txt = f.read()

    errors: list[str] = []
    if "—" in txt:
        errors.append(f"em-dash (—) count: {txt.count('—')}")
    if "–" in txt:
        errors.append(f"en-dash (–) count: {txt.count('–')}")
    if "−" in txt:
        errors.append(f"unicode-minus (−) count: {txt.count('−')}")

    inline_bullets = re.findall(r"(?m)^-\s+\*\*[^*]+:\*\*", txt)
    if inline_bullets:
        errors.append(f"inline-header bullets (- **Label:**): {len(inline_bullets)}")

    lines = txt.splitlines()
    bold_body = [i + 1 for i, l in enumerate(lines) if "**" in l and not l.lstrip().startswith("#")]
    if bold_body:
        errors.append(f"decorative bold in body/table lines: {bold_body[:10]}")

    for idx, line in enumerate(lines, start=1):
        if line.lstrip().startswith("|") and line.count("|") - 1 > 7:
            errors.append(f"wide table (>7 cols) at line {idx}: {line.count('|') - 1} cols")
        for label, pat in SLOP_REGEXES:
            if re.search(pat, line, re.IGNORECASE):
                errors.append(f"{label} at line {idx}: {line.strip()[:80]}")

    return errors


def main() -> int:
    if len(sys.argv) != 2:
        print("Usage: lint_report.py <report.md>", file=sys.stderr)
        return 2
    errs = lint_markdown(sys.argv[1])
    if errs:
        for e in errs:
            print(f"FAIL: {e}")
        return 1
    with open(sys.argv[1], encoding="utf-8") as f:
        words = len(f.read().split())
    print(f"PASS: {sys.argv[1]} ({words} words, 0 anti-slop violations)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
