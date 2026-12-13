#!/usr/bin/env python3
"""Format a README so it renders on GitHub desktop and mobile.

Fixes the failure modes that break mobile rendering:
- tab-indented lines (markdown reads them as code blocks)
- indented code fences (mermaid/lua blocks never render)
- special characters inside mermaid node labels (parser rejects them)
- missing blank lines around headings, fences and tables
- list indentation deeper than 2 spaces per level

Usage: python3 format_readme.py README.md [--check]
Without --check the file is rewritten in place.
"""

import re
import sys
from pathlib import Path

MERMAID_REPLACEMENTS = {
    "≤": "<=",
    "≥": ">=",
    "↔": "<->",
    "→": "->",
    "³¹": "31",
    "π": "pi",
    "×": "x",
}


def format_readme(text: str) -> str:
    lines = text.splitlines()
    out: list[str] = []
    in_fence = False
    fence_lang = ""

    for raw in lines:
        line = raw.expandtabs(4)
        stripped = line.strip()

        if stripped.startswith("```"):
            if not in_fence:
                in_fence = True
                fence_lang = stripped[3:].strip()
                if out and out[-1].strip():
                    out.append("")
                out.append(stripped)
            else:
                in_fence = False
                fence_lang = ""
                out.append("```")
                out.append("")
            continue

        if in_fence:
            if fence_lang == "mermaid":
                for src, dst in MERMAID_REPLACEMENTS.items():
                    line = line.replace(src, dst)
                out.append(line.strip())
            else:
                out.append(line.rstrip())
            continue

        if not stripped:
            if out and out[-1].strip():
                out.append("")
            continue

        indent = len(line) - len(line.lstrip(" "))
        if re.match(r"^[-*+] ", stripped) or re.match(r"^\d+\. ", stripped):
            level = min(max(indent // 4 - 1, 0), 2)
            out.append("  " * level + stripped)
            continue

        if stripped.startswith("#"):
            if out and out[-1].strip():
                out.append("")
            out.append(stripped)
            out.append("")
            continue

        out.append(stripped)

    result = "\n".join(out)
    result = re.sub(r"\n{3,}", "\n\n", result)
    return result.strip() + "\n"


def main() -> int:
    if len(sys.argv) < 2:
        print(__doc__)
        return 2
    path = Path(sys.argv[1])
    original = path.read_text(encoding="utf-8")
    formatted = format_readme(original)
    if "--check" in sys.argv:
        if formatted != original:
            print(f"{path}: needs formatting")
            return 1
        print(f"{path}: clean")
        return 0
    path.write_text(formatted, encoding="utf-8")
    print(f"{path}: formatted ({len(original)} -> {len(formatted)} bytes)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
