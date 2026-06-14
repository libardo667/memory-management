---
name: standing-brief
description: The ONLY memory that auto-loads into a new session for THIS project. Method rules, falsifiers, and correction principles only — no findings, no narrative, no verdicts. Grown from zero per instance; never shared across projects.
classification: procedural
source_paths: []
autoload: true
last_reviewed: REPLACE_ON_FIRST_EDIT
---

# {{PROJECT_NAME}} Standing Brief

This is the **only** document that travels into a new session for this project. It carries
**methods, falsifiers, and correction principles** — never findings, never "what we found," never
verdict language. **Every bullet must cite the source it was derived from** (the shape of a valid
citation is set per-project in `config.sh` → `CITATION_REGEX`; `tools/core/audit-brief` enforces it).

If you are reading this at the start of a session: you are deliberately starting cold. Re-derive
every claim from raw evidence. If a statement here cannot be checked against its cited source, treat
it as unproven and say so — do not inherit it.

> **This brief is grown from zero and stays home.** It is corrections-as-principles for *this one
> line of work*. It is never merged with another project's brief and never auto-loads elsewhere —
> see `durable/README.md`, "the one guardrail." A cross-project brief is cross-project marination.

*(Skeleton: the four sections below are empty until corrections land. Add bullets as they're earned —
each a method rule / falsifier / correction principle, each carrying a source. When a correction
lands during the work, PROMOTE it here; don't just file it as a memory. Run `tools/core/audit-brief`
after every edit.)*

---

## 1. Locked falsifier rules
*Commitments made before the evidence existed, so the acceptance bar can't move after seeing results.
One cited bullet per locked rule.*

## 2. Canonical definitions
*What the load-bearing terms / metrics actually mean — derived from the rawest source (the code, the
statute, the protocol), not from memory. When a term's name and its computation disagree, the
computation is what's true. One cited bullet per definition.*

## 3. Named pitfalls
*Each a one-line method principle, grounded in the originating correction that produced it. Cite the
correction. Drop any you cannot ground — never assert a principle on a memory's word.*

## 4. Methodological commitments
*How this work is done (e.g. pre-register before evidence; gate claims against the source not your
thoughts). Derive/cite each.*

---

*Maintenance: linted by `tools/core/audit-brief` — every bullet must be a method rule, correction,
or falsifier, and must carry a source; no findings, narrative, or verdict words ("proven", "clearly",
"we found"). It is the single `autoload: true` artifact; nothing else loads into a new session.*
