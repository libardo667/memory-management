#!/usr/bin/env bash
# move-plan.sh — relocate marinated memories into buckets + retire the host's auto-load surface.
#
# DRY-RUN BY DEFAULT. Prints exactly what it would do. Pass --apply to execute.
# Idempotent: a file already moved (absent from source) is skipped. Re-runnable.
#
# Reads indexes/proposed-classifications.psv for the bucket routing, and config.sh for
# MEMORY_DIR (the marinated pile) + AUTOLOAD_SURFACE (the ONE file the host auto-loads).
#
#   USER-PRIVATE rows -> left in place (personal context, not moved)
#   RETIRE rows       -> ignored here; auto-load retirement is config-driven (see below)
#   everything else   -> mv from MEMORY_DIR into <instance>/memory/<bucket>/
#
# ── THE LOAD-BEARING STEP (#5) ───────────────────────────────────────────────
# Retiring AUTOLOAD_SURFACE is the whole point. So this script VERIFIES that path
# exists before claiming to neutralize it. If AUTOLOAD_SURFACE is unset or missing,
# it FAILS LOUDLY rather than reporting a hollow success — a wrong assumption here
# silently defeats the entire system.
# ─────────────────────────────────────────────────────────────────────────────
set -euo pipefail

HERE="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
ROOT="$(dirname "$(dirname "$HERE")")"          # tools/core -> tools -> instance root
PSV="$ROOT/indexes/proposed-classifications.psv"
[[ -f "$ROOT/config.sh" ]] && source "$ROOT/config.sh"
MEM="${MEMORY_DIR:-}"
AUTOLOAD="${AUTOLOAD_SURFACE:-}"
AUTOLOAD_MODE="${AUTOLOAD_MODE:-retire}"
BRIEF="$ROOT/durable/standing-brief.md"
STAMP="$(date +%Y-%m-%d)"

APPLY=0
[[ "${1:-}" == "--apply" ]] && APPLY=1
say(){ printf '%s\n' "$*"; }

if [[ -z "$MEM" || ! -d "$MEM" ]]; then
  if [[ "$AUTOLOAD_MODE" == "audit" ]]; then
    say "note: no MEMORY_DIR pile to triage (established-repo / audit mode) — skipping bucket moves."; MEM=""
  else
    say "ERROR: MEMORY_DIR not set/found in config.sh (got: '${MEM}')."; exit 2
  fi
fi

if [[ $APPLY -eq 1 ]]; then say "=== move-plan: APPLYING ==="; else
  say "=== move-plan: DRY-RUN (no changes; re-run with --apply) ==="; fi
say "memory dir     : $MEM"
say "instance root  : $ROOT"
say "autoload surface: ${AUTOLOAD:-<UNSET>}"
say ""

moved=0; skipped=0; left=0
if [[ -z "$MEM" || ! -f "$PSV" ]]; then
  say "note: no pile/PSV to triage (fresh or established-repo instance) — skipping bucket moves."
else
while IFS='|' read -r file classification bucket autoload flags source_paths supersedes short_title; do
  [[ -z "$file" || "$file" == \#* ]] && continue
  [[ "$classification" == "RETIRE" ]] && continue       # handled by the config-driven step below
  if [[ "$flags" == *USER-PRIVATE* ]]; then
    say "leave : $file  (USER-PRIVATE — stays in user-space)"; ((left++)) || true; continue
  fi
  src="$MEM/$file"; dest="$ROOT/memory/$bucket"
  if [[ ! -f "$src" ]]; then say "skip  : $file (already moved / absent)"; ((skipped++)) || true; continue; fi
  if [[ $APPLY -eq 1 ]]; then mkdir -p "$dest"; mv "$src" "$dest/$file"; say "moved : $file -> memory/$bucket/"; else
    say "DRYRUN: $file -> memory/$bucket/"; fi
  ((moved++)) || true
done < "$PSV"
fi

# ── retire the auto-load surface (verified) ──────────────────────────────────
say ""
retire_status="(none)"
if [[ "$AUTOLOAD_MODE" == "audit" ]]; then
  say "audit mode: NOT retiring the auto-load surface — in an established repo it does real"
  say "    orientation work. Audit it for stale/verdict claims instead (it is never auto-edited):"
  if [[ -n "$AUTOLOAD" && -e "$AUTOLOAD" ]]; then
    say "      python3 tools/core/audit-doc \"$AUTOLOAD\""
    say "      python3 tools/extensions/reconcile-doc \"$AUTOLOAD\"   # + any README / ledger vs the code"
  else
    say "    (set AUTOLOAD_SURFACE to the on-entry doc you want audited.)"
  fi
  retire_status="audit-mode (left in place, not retired)"
elif [[ -z "$AUTOLOAD" || "$AUTOLOAD" == "REPLACE_ME" ]]; then
  say "‼️  AUTOLOAD_SURFACE is not configured. Re-marination is NOT neutralized."
  say "    Set AUTOLOAD_SURFACE in config.sh to the file your host auto-loads, then re-run."
  retire_status="UNCONFIGURED (loud)"
elif [[ ! -e "$AUTOLOAD" ]]; then
  say "‼️  AUTOLOAD_SURFACE does not exist: $AUTOLOAD"
  say "    The assumption that retiring it stops re-marination is UNVERIFIED — refusing to"
  say "    claim success. Fix the path in config.sh (is this really what your host auto-loads?)."
  say ""
  say "=== summary: move=$moved leave=$left skip=$skipped | AUTOLOAD VERIFY FAILED ==="
  exit 1
elif grep -q "retired auto-load surface" "$AUTOLOAD" 2>/dev/null; then
  say "ok    : autoload surface already retired ($AUTOLOAD)"
  retire_status="already-retired"
else
  base="$(basename "$AUTOLOAD")"
  backup="$ROOT/memory/history/${base}.retired-${STAMP}"
  if [[ $APPLY -eq 1 ]]; then
    mkdir -p "$ROOT/memory/history"; cp "$AUTOLOAD" "$backup"
    cat > "$AUTOLOAD" <<EOF
# (retired auto-load surface)

Retired ${STAMP}. An auto-loaded index re-marinates every session regardless of how clean
the underlying files are. The ONLY document meant to travel into a new session is the brief:

  $BRIEF

Everything else is reached deliberately from $ROOT/memory/<bucket>/ . Do not repopulate with summaries.
EOF
    say "retired: $AUTOLOAD  (backup -> memory/history/${base}.retired-${STAMP})"
  else
    say "DRYRUN: back up $AUTOLOAD -> memory/history/${base}.retired-${STAMP}, replace with pointer to the brief"
  fi
  retire_status="retired"
fi

say ""
say "=== summary: move=$moved leave(user-private)=$left skip=$skipped retire=$retire_status ==="
if [[ $APPLY -eq 0 ]]; then say "No changes. Review, then: bash tools/core/move-plan.sh --apply"; else
  say "Applied. Re-run tools/core/build-index, then tools/core/lint-memory to validate."; fi
