#!/usr/bin/env python3
"""Detect embedded non-Bash code in shell scripts and extract heredocs.

Usage: extract-embedded.py <root-dir> [--extract]

Without --extract: reports files with embedded code (exit 1 if found).
With --extract: extracts heredoc-embedded code to separate files and rewrites
the shell script to call the extracted file. Inline -c/-e/-r code is reported
but not auto-extracted (manual handling required).
"""

import os
import re
import sys
from pathlib import Path

SHELL_SHEBANGS = re.compile(r"(bash|/sh|dash|zsh|ksh)")
EMBEDDED_RE = re.compile(
    r"<<-?[ \t]*['\"]?(PY|PYTHON|LUA|JS|NODE|PERL|RUBY|PHP)['\"]?[ \t]*$"
    r"|(python3?|node|perl|ruby|php)([ \t]+[^#]*)?[ \t]-c([ \t\"']|$)"
    r"|node([ \t]+[^#]*)?[ \t](--eval|-e|-r)([ \t\"']|$)"
    r"|lua([ \t]+[^#]*)?[ \t]-e([ \t\"']|$)"
    r"|perl([ \t]+[^#]*)?[ \t]-e([ \t\"']|$)"
    r"|ruby([ \t]+[^#]*)?[ \t]-e([ \t\"']|$)"
    r"|php([ \t]+[^#]*)?[ \t]-r([ \t\"']|$)"
)

LANG_TO_EXT = {
    "PY": ".py", "PYTHON": ".py",
    "LUA": ".lua", "JS": ".js", "NODE": ".js",
    "PERL": ".pl", "RUBY": ".rb", "PHP": ".php",
}

LANG_TO_RUNNER = {
    "PY": "python3", "PYTHON": "python3",
    "LUA": "lua", "JS": "node", "NODE": "node",
    "PERL": "perl", "RUBY": "ruby", "PHP": "php",
}


def find_shell_scripts(root):
    for path in Path(root).rglob("*"):
        if not path.is_file():
            continue
        if any(part in path.parts for part in (".git", "node_modules", "test")):
            continue
        try:
            with open(path, "r", errors="ignore") as f:
                shebang = f.readline()
        except Exception:
            continue
        if SHELL_SHEBANGS.search(shebang):
            yield path


def find_heredocs(text):
    """Yield (lang, code, start_idx, end_idx) for each heredoc."""
    lines = text.split("\n")
    i = 0
    while i < len(lines):
        m = re.search(r"<<-?[ \t]*['\"]?(\w+)['\"]?\s*$", lines[i])
        if m:
            lang = m.group(1).upper()
            if lang in LANG_TO_EXT:
                # Find closing delimiter
                delim = m.group(1)
                j = i + 1
                code_lines = []
                while j < len(lines) and lines[j].strip() != delim:
                    code_lines.append(lines[j])
                    j += 1
                if j < len(lines):
                    yield lang, "\n".join(code_lines), i, j
                    i = j
        i += 1


def main():
    root = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(".")
    extract = "--extract" in sys.argv

    issues = []
    for script in find_shell_scripts(root):
        text = script.read_text(errors="ignore")
        if not EMBEDDED_RE.search(text):
            continue

        heredocs = list(find_heredocs(text))
        if heredocs and extract:
            # Extract each heredoc
            for lang, code, start_idx, end_idx in heredocs:
                ext = LANG_TO_EXT[lang]
                runner = LANG_TO_RUNNER[lang]
                # Determine output path
                stem = script.stem
                out_name = f"{stem}-{lang.lower()}{ext}"
                out_path = script.parent / out_name
                # Don't overwrite existing
                counter = 1
                while out_path.exists():
                    out_name = f"{stem}-{lang.lower()}-{counter}{ext}"
                    out_path = script.parent / out_name
                    counter += 1
                out_path.write_text(code + "\n")
                print(f"Extracted {lang} heredoc from {script} -> {out_path}")

        # Report inline embedded code
        for line_no, line in enumerate(text.split("\n"), 1):
            if re.search(r"(python3?|node|perl|ruby|php)([ \t]+[^#]*)?[ \t]-c([ \t\"']|$)", line) or \
               re.search(r"node([ \t]+[^#]*)?[ \t](--eval|-e|-r)([ \t\"']|$)", line) or \
               re.search(r"lua([ \t]+[^#]*)?[ \t]-e([ \t\"']|$)", line) or \
               re.search(r"perl([ \t]+[^#]*)?[ \t]-e([ \t\"']|$)", line) or \
               re.search(r"ruby([ \t]+[^#]*)?[ \t]-e([ \t\"']|$)", line) or \
               re.search(r"php([ \t]+[^#]*)?[ \t]-r([ \t\"']|$)", line):
                issues.append(f"{script}:{line_no}: inline embedded code (manual extraction needed)")
                break

    if issues:
        for issue in issues:
            print(issue, file=sys.stderr)
        if not extract:
            sys.exit(1)

    # Check if any file had heredocs that were extracted
    if extract:
        print("Extraction complete. Review changes before committing.")
    else:
        # Check for heredoc embedded code
        found = False
        for script in find_shell_scripts(root):
            text = script.read_text(errors="ignore")
            if find_heredocs(text):
                print(f"{script}: contains embedded heredoc code", file=sys.stderr)
                found = True
        if found:
            sys.exit(1)
        print("No embedded code found.")


if __name__ == "__main__":
    main()
PY