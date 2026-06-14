# Cognition instance — durability list, taxonomy & hygiene

This tree is one **instance**: the memory hygiene system for a single line of work. It was created
by `init-workspace` from the shared `template/`, and lives **outside** the host's auto-load surface
on purpose. Physical separation is the enforcement: a new session auto-loads **only**
`durable/standing-brief.md` (via the retired pointer at the host's auto-load surface). Everything else
is reached deliberately or not at all.

## DURABLE vs MEMORY

- **DURABLE** = raw enough that a stranger could re-derive any claim from it. Source material, code,
  locked pre-registrations, raw outputs, and the standing brief. *Never prune.* Lives in `durable/`.
- **MEMORY** = anything that *summarizes or interprets*. Prunable. Routed into `memory/` buckets by
  classification; **none auto-load.**

## The stranger-derive test (the basis of triage)

For each memory: *could a different reviewer, with no prior context, derive this from the raw
evidence alone?*
- Yes, it's the raw itself → **raw** (`memory/raw-extractions/`)
- Yes, with a citable source → **derived-cited** (`memory/derived-cited/`)
- No — synthesis/opinion → **interpreted** (`memory/interpretations/`)
- A method/operational rule → **procedural** (`memory/procedural/`)
- Believed, now superseded → **archive** (`memory/history/`, needs a `supersedes`)

## The hygiene loop (tools/core)

`build-index` (provenance index) · `apply-classifications` (write the frontmatter blocks) ·
`move-plan` (relocate to buckets + retire the auto-load surface) · `lint-memory` (validate every
block) · `audit-brief` (brief is methods/corrections/falsifiers only, every line sourced) ·
`tag-memory` (interactively classify new memories).
Optional `tools/extensions/` assume a project layout (work-item scanning) — skip them if yours has none.

## Hygiene rules

1. **Only the standing brief auto-loads.** No memory auto-loads. The first concrete win on any new
   instance is retiring the host's auto-load surface (`move-plan`) so it stops re-marinating.
2. **Never triage from inside the marinated session.** Always a structurally-separated agent.
3. **No verdict / "proven" language enters a memory** without a fresh adversarial review.
4. **When a correction lands, PROMOTE it** into the standing brief — don't just file a memory.
5. **The index carries provenance only** — no summaries (a summary there is a new master-memory).

## ⚠️ The one guardrail: generalize the MACHINE, never the BRIEF

The scaffold (this `template/`, the tools, the taxonomy) is content-agnostic and **travels** to any
project. The **standing brief does not.** A brief is corrections-as-principles for *one* line of work,
grown from zero, isolated. **Never** centralize: no brief shared across projects, no single memory
pool spanning instances. A WorldWeaver correction auto-loading into a legal-research session is
**cross-project marination** — worse than the within-project kind, because the domains share no
ground truth to re-derive against. Each instance is its own `instances/<name>/`, its own `config.sh`,
its own brief. **The isolation is the product.**

> *"Marination"* = an agent re-reading its own accumulated context until it defends old conclusions
> instead of re-testing them. Freshness is the asset a separated builder brings; this whole system
> exists to protect it.
