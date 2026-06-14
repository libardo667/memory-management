# memory-management — a general-purpose cognition workspace

A reusable system for keeping an agent's memory honest on **any** project: separate the
*durable* (raw, re-derivable) from the *interpretive* (prunable summaries), keep only one
carefully-written **standing brief** auto-loading into new sessions, and do all the triage from a
structurally-separated agent so nobody re-marinates in their own conclusions.

## Layout

```
template/            ← the MACHINE. Content-agnostic scaffold copied into each new instance.
  config.sh          ← the contract: project root, memory dir, auto-load surface, citation shape
  tools/core/        ← the general hygiene loop (build-index, apply-classifications, move-plan,
                       lint-memory, audit-brief, tag-memory, audit-doc)
  tools/extensions/  ← OPTIONAL, layout-assuming tools (scan-workitems, reconcile-doc); skip if N/A
  durable/           ← README (taxonomy + the guardrail) + a content-free standing-brief skeleton
  memory/<buckets>/  ← raw-extractions · derived-cited · interpretations · procedural · history
init-workspace       ← bootstrapper: copies template → instances/<name>/ and writes its config
instances/<name>/    ← one filled instance per line of work (e.g. instances/worldweaver/)
```

## Make a new instance

```bash
./init-workspace <project-name> <memory-dir> [project-root] [autoload-surface]
# e.g.
./init-workspace acme ~/.claude/projects/-home-me-acme/memory ~/code/acme
```

Then, from `instances/acme/`: grow the brief as corrections land, and run the hygiene loop
(`tools/core/build-index` → review `indexes/proposed-classifications.psv` → `apply-classifications`
→ `move-plan.sh` → `lint-memory` + `audit-brief`). See `template/WALKTHROUGH.md`.

## The core discipline

- **DURABLE vs MEMORY** by the *stranger-derive test*: could a different reviewer, with no prior
  context, derive this from the raw evidence alone? (raw / derived-cited / interpreted / procedural
  / archive). Only the rawest stays unprunable.
- **Only the standing brief auto-loads.** `move-plan` retires the host's configured auto-load
  surface and verifies it exists — a wrong path fails loudly rather than faking success.
- **Corrections get promoted into the brief**, not just filed as memories. Findings stay memories;
  methods travel.

## Two modes: agent-pile vs established-repo

Set `AUTOLOAD_MODE` in `config.sh`:

- **`retire`** (default) — the inherited-truth surface is an *agent-memory pile* (interpretive
  `.md` files + one auto-loaded `MEMORY.md`). The hygiene loop triages the pile into buckets and
  `move-plan` retires the auto-load, replacing it with a pointer to the brief.
- **`audit`** — an *established repo* with no such pile. The inherited-truth surface is the **docs a
  fresh agent reads on entry** (`CLAUDE.md`, `README`, a work-item ledger). The triage half idles
  (correctly — nothing to bucket). Instead, two read-only tools surface what to question:
  - **`tools/core/audit-doc <doc>`** — sorts each line of a live orientation doc into *fact/method*
    (keep), *orientation* (keep, labeled — legit for an on-entry doc), or *verdict/narrative* (flag →
    a human sources or demotes it). Emits a decisions-needed report. **Never edits the doc.**
  - **`tools/extensions/reconcile-doc <doc> [root]`** — checks each doc claim (file, dir, command,
    symbol, flag) against the actual code tree and emits `claim | verified | evidence` *facts*.
    Conservative: a mismatch is "doc says X, code shows no X → human ruling," never "superseded,"
    never a rewrite.

  In an established repo the stale-doc risk is *sharper* than agent self-narrative — a helpful agent
  trusts authoritative-looking project docs **more**, not less. (Piloted on `instances/parallax/`.)

### Guardrails for audit mode (these matter most — don't overreach)

- **Never bucket or move source / design / code files.** The triage tools operate on memory piles only.
- **The audit tools READ and REPORT.** They never edit `CLAUDE.md`, `README`, or code. Every
  disposition is a surfaced human ruling — the same separated-judgment discipline as the rest of the kit.
- **The standing brief stays a *companion* to `CLAUDE.md`, never a merge.** Orientation and epistemics
  live in separate files.
- **Infer staleness only from a concrete doc-claim-vs-code mismatch — never from a doc's age or tone.**

## ⚠️ The one guardrail: generalize the MACHINE, never the BRIEF

The `template/` travels to any project. A **standing brief does not** — it is corrections-as-
principles for *one* line of work, grown from zero, isolated in its own instance. Never centralize a
brief or a memory pool across projects: a correction from one domain auto-loading into an unrelated
session is cross-project marination, worse than the within-project kind. **The isolation is the
product.** (Full statement: `template/durable/README.md`.)

---

*Instances are self-contained. `instances/worldweaver/` is the first one. (Earlier back-compat
symlinks were removed — Windows' built-in zip can't handle Linux symlinks; canonical paths only.)*
