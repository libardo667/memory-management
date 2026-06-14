#!/usr/bin/env bash
# move-workitems-to-history.sh — OPTIONAL extension. Relocate keeper-confirmed DEAD work-items
# into <PROJECT_ROOT>/<history-dir>/ . DRY-RUN BY DEFAULT; --apply to execute. Idempotent.
#
# Generic: the dead set is NOT hardcoded — it's read from a manifest the keeper curates:
#   indexes/workitem-deadset.psv   (one item per line:  <relpath-under-PROJECT_ROOT>|<dest-relpath>)
#   # lines and blanks ignored. Example line:
#   improvements/majors/10-foo.md|improvements/history/majors/10-foo.md
#
# PROJECT_ROOT comes from config.sh. Reversible (mv back, or git). Never auto-run.
set -euo pipefail

HERE="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
ROOT="$(dirname "$(dirname "$HERE")")"
[[ -f "$ROOT/config.sh" ]] && source "$ROOT/config.sh"
PROJ="${PROJECT_ROOT:-}"
MANIFEST="$ROOT/indexes/workitem-deadset.psv"
APPLY=0
[[ "${1:-}" == "--apply" ]] && APPLY=1

if [[ -z "$PROJ" || ! -d "$PROJ" ]]; then echo "PROJECT_ROOT not set/found ('$PROJ')."; exit 2; fi
if [[ ! -f "$MANIFEST" ]]; then
  echo "No dead-set manifest at indexes/workitem-deadset.psv — nothing to move."
  echo "Create it (one '<src-relpath>|<dest-relpath>' per line) from your disposition ledger first."
  exit 0
fi

if [[ $APPLY -eq 1 ]]; then echo "=== move-workitems: APPLYING ==="; else
  echo "=== move-workitems: DRY-RUN (no changes; --apply to execute) ==="; fi
echo "project: $PROJ"; echo

moved=0; skipped=0
while IFS='|' read -r src dest; do
  [[ -z "$src" || "$src" == \#* ]] && continue
  s="$PROJ/$src"; d="$PROJ/$dest"
  if [[ ! -f "$s" ]]; then echo "skip  : $src (already moved / absent)"; ((skipped++)) || true; continue; fi
  if [[ $APPLY -eq 1 ]]; then
    mkdir -p "$(dirname "$d")"; git -C "$PROJ" mv "$s" "$d" 2>/dev/null || mv "$s" "$d"
    echo "moved : $src -> $dest"
  else
    echo "DRYRUN: $src -> $dest"
  fi
  ((moved++)) || true
done < "$MANIFEST"

echo
echo "=== summary: move=$moved  skip=$skipped ==="
[[ $APPLY -eq 0 ]] && echo "No changes. Review, then: bash tools/extensions/move-workitems-to-history.sh --apply"
