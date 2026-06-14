# Walkthrough — {{PROJECT_NAME}} cognition instance

Plain-language guide. Assumes no prior context. Read top to bottom once, then use Part 4 as a checklist.

## Part 1 — Why this exists (2 minutes)

Your agent has a memory folder, and one file in it auto-loads into every new session. Over time that
folder fills with *interpretations* — the project's story about what it found. An agent that reloads
its own past conclusions every session stops being a skeptic and defends them instead of re-checking.
(The word for that is **marination** — re-reading your own context until you're loyal to it.)

The fix is physical: move the interpretive stuff OUT of the auto-load, and keep only one carefully
written file — the **standing brief** — as the thing that travels. The brief holds *methods and
corrections*, never *findings*. Methods are safe to reload forever; findings are exactly what a fresh
review must re-derive, not inherit.

## Part 2 — Durable vs memory

- **DURABLE** = raw enough a stranger could re-derive it (source material, code, raw outputs, the
  brief). Never prune.
- **MEMORY** = anything that summarizes or interprets. Sorted into `memory/` buckets; **none
  auto-load.** The sorting question is the *stranger-derive test* (see `durable/README.md`).

## Part 3 — The map

```
config.sh                  ← this instance's paths + knobs (project root, memory dir, auto-load surface, citation shape)
durable/standing-brief.md  ← THE only auto-load. Methods/corrections/falsifiers, each cited.
durable/README.md          ← taxonomy + hygiene rules + the one guardrail
indexes/proposed-classifications.psv  ← the sort you review/edit
memory/<bucket>/           ← where memories land after the move
tools/core/                ← the general hygiene loop
tools/extensions/          ← optional (work-item scanning); ignore if your project has no such layout
```

The marinated pile being cleaned up is at `MEMORY_DIR` (see `config.sh`). The tools read it from there.

## Part 4 — Do it (checklist)

Every script previews and changes nothing until you add `--apply`. From `instances/{{PROJECT_NAME}}/`:

1. **Refresh the index:** `python3 tools/core/build-index`
2. **Review the sort:** open `indexes/proposed-classifications.psv`; fix any classification you disagree with.
3. **Write the labels:** `python3 tools/core/apply-classifications` (preview) → `--apply`
4. **Relocate + retire the auto-load:** `bash tools/core/move-plan.sh` (preview) → `--apply`
   - This is the step that stops re-marination. It **verifies your `AUTOLOAD_SURFACE` exists** and
     refuses to claim success if it's wrong — confirm that path is really what your host auto-loads.
5. **Verify:** `python3 tools/core/lint-memory` (0 failures) and `python3 tools/core/audit-brief` (0 failures).

## Part 5 — Safety / undo

Nothing is deleted. The retired auto-load file is backed up to `memory/history/` first. Moves are
reversible (`mv` back, or git). Scripts are idempotent. You can run previews as many times as you like.

## Part 6 — Going forward

- New interpretation? A `memory/` bucket — never the auto-load.
- A correction lands? **Promote it into `durable/standing-brief.md`** (then `audit-brief`), don't just file it.
- Cleaning up? Run it **cold** — a fresh agent, never from inside a session deep in the project.
- New memory to classify? `python3 tools/core/tag-memory` walks you through the stranger-derive test.
