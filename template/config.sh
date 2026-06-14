#!/usr/bin/env bash
# ── One cognition INSTANCE's config ──────────────────────────────────────────
# The two facts every tool needs (project root + memory dir), plus two host knobs
# (what auto-loads, and what a citation looks like). `init-workspace` writes this;
# edit by hand if a path changes.
#
# Sourced directly by the bash tools; parsed line-by-line (KEY="value") by the
# python tools. So: keep each value on ONE line, quoted, with NO $VAR interpolation
# (write literal absolute paths — the python parser does not expand variables).
# ─────────────────────────────────────────────────────────────────────────────

PROJECT_NAME="REPLACE_ME"                     # short slug for this line of work

# The codebase / corpus the EXTENSION tools inspect (work-item scan, etc.).
# Leave "" for a memory-only workspace with no project tree.
PROJECT_ROOT=""

# The host's marinated memory pile to triage — the directory a fresh session's
# memory accumulates in (e.g. ~/.claude/projects/<slug>/memory). The move-plan
# reads FROM here.
MEMORY_DIR="REPLACE_ME"

# ⚠️ THE LOAD-BEARING KNOB. The ONE file the host auto-loads into every new
# session unbidden. Retiring this is the entire point of the system; if it's
# wrong, move-plan will report success while re-marination continues silently.
# move-plan VERIFIES this path exists before claiming to neutralize it.
# Common default: "$MEMORY_DIR/MEMORY.md" — but write the LITERAL path here.
AUTOLOAD_SURFACE="REPLACE_ME"

# How to treat the auto-load surface:
#   retire — replace it with a pointer to the brief (an agent-memory pile / MEMORY.md case)
#   audit  — LEAVE it in place (it's doing real orientation work in an established repo) and
#            instead audit it with tools/core/audit-doc. move-plan will NOT retire in this mode.
AUTOLOAD_MODE="retire"

# audit-brief: a PYTHON regex matching what a VALID source citation looks like in
# THIS project's alphabet. The software default below recognizes code/text paths,
# [bracketed refs], URLs, section marks, and page refs. A legal/research/writing
# project might narrow or widen this (case numbers, DOIs, exhibit labels, …).
CITATION_REGEX='\[[^\]]+\]|\b[\w/.\-]+\.(?:md|py|txt|pdf|docx?|jsonl|sh|ya?ml|csv|ipynb|tex)\b|https?://\S+|§\s?\d+|\bp\.?\s?\d+'
