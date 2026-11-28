<!-- AGENT: This file is for human review only. Not operational. Read SKILL.md instead. -->
# Skills Audit — agents_work_protocol_skill

Build audit written for cross-AI review and extension. Companion to the original protocol's audit style: loading model, file inventory with rationale, design decisions, security review, known limitations, test recommendations.

## Purpose & Audience

This skill encodes the author's personal way of working ("act as senior dev; ask until clear; triage size; plan chains not files; build with think-first loops; remember lessons") as a portable, host-neutral agent skill. Audience: any AI coding agent, any stack, any host.

## Loading Model

Three activation routes, in expected frequency order:

1. **Description-triggered** — hosts with skills-folder discovery match the frontmatter description (task-starting conditions, AGENTS.md references).
2. **Pointer-triggered** — the generated Global AGENTS.md sits in context every session; its header names this skill, so "update my way of working" resolves here.
3. **Explicit** — user names the skill.

Deliberate choice: description contains triggering conditions ONLY (no workflow summary) so agents read the full SKILL.md instead of improvising off the description.

## File Inventory & Rationale

| File | Role | Rationale |
|---|---|---|
| `SKILL.md` | Entry point | Frontmatter + Overview + When/Hard Rules/Operating Flow/Reference Map/Common Mistakes. Kept scannable (~90 lines); details pushed to reference/. |
| `README.md` | Public showcase | Problem, diagrams, generated tree, install table, usage phrases. Mirrors sibling-skill convention. |
| `Skills_Audit.md` | This file | Cross-AI review surface; records decisions so future edits don't relitigate them. |
| `reference/workflow.md` | Process spine | Both paths phase-by-phase with decision rules — the single source of operational truth. |
| `reference/global-agentsmd.md` | Generator spec | Host location table + merge rules + full template of the global file. |
| `reference/project-agentsmd.md` | Generator spec | Template (snapshot/registry/memory/plans index) + extraction guide + CLAUDE.md mirror rule. |
| `reference/planning.md` | State spec | plans/ structure, fixed status vocabulary, update discipline, cold-start resumption procedure. |
| `reference/build-loop.md` | Discipline spec | Tools-first scan, chain building, think-first diagram, token guardrail (3-round stop). |
| `reference/memory.md` | Memory spec | What/where/format/timing/caps for lessons and workstyle entries. |
| `reference/hygiene.md` | Safety spec | Additive-only merging, conflicts, secrets, interruption safety, scope, collisions. |

Supporting-file threshold applied: anything > ~100 lines of detail or reusable-as-template went to `reference/`; principles stayed inline in SKILL.md.

## Design Decisions

1. **Both generator and living protocol** (user choice): setup path produces the two AGENTS.md files; per-task path governs daily work. The files carry the rules when the skill itself isn't loaded — belt and suspenders across hosts.
2. **Folder-per-task plans** (user choice): `plans/YYYY-MM-DD_<slug>/PLAN.md + TRACK-N_*.md`. Chosen over single-file-per-task for parallel track editing and smaller cold-start reads.
3. **Fully standalone** (user choice): zero coupling to project_docs_protocol_skill; coexistence is passive (docs get read at T1, registered as lines). No cross-references in logic.
4. **Fixed status vocabulary** (`[ ] [~] [x] [!] [-]`): free-text statuses defeat machine resumption; five states cover reality.
5. **Token guardrail quantified**: "don't loop forever" was made enforceable — 3 no-new-information rounds = mandatory stop + options to user.
6. **Additive-only governance**: the protocol's own writes are block-marked; user content outranks defaults; compaction requires consent. Trust is the product; one destructive merge kills adoption.
7. **Memory as one-liners in AGENTS.md** rather than side-car files: keeps memory in the always-loaded context surface, capped at ~20 lines/section with consent-gated compaction.

## Security Review

- Secrets: specs forbid values everywhere (hygiene §3); templates contain none; memory format redaction rule included.
- Injection surface: skill reads repo files; generated blocks are static templates — no eval, no scripts, no network calls. Markdown-only by design.
- Destructive operations: none. Additive-only + explicit-consent exceptions documented.
- Supply chain: plain files, no dependencies, nothing executed.

## Known Limitations

- Auto-activation varies by host; pointer phrases provided as fallback (README caveat).
- Registry detection is best-effort scanning of well-known config locations; exotic setups need manual registry lines.
- Status discipline relies on model compliance; there is no mechanical enforcement (a lint script for plans/ is a possible extension).
- Global file locations may drift per host version; table lives in ONE place (`global-agentsmd.md`) for cheap updates.

## Recommended Testing (next steps)

Per writing-skills TDD methodology, before wide distribution:

1. **Baseline (RED)**: give a subagent a multi-area feature request WITHOUT the skill; record guesses-instead-of-questions, single-file thinking, missing statuses.
2. **GREEN**: repeat WITH skill loaded; verify clarity questions, triage announcement, plans scaffold, impact-map completeness, guardrail trigger under sunk-cost pressure.
3. **REFACTOR**: capture verbatim rationalizations ("it's just one file", "I'll add statuses later") into Common Mistakes / red-flag lists.
4. **Retrieval tests**: can an agent find the resumption procedure and status vocabulary cold? Are template anchors unique?

## Extension Guide

New concern → new `reference/<topic>.md` following the house pattern (Purpose / When / Rules / Template / Common Mistakes), plus a Reference Map row in SKILL.md. Changing Hard Rules requires updating: SKILL.md, the affected template(s), and this audit.

Duplication map for cross-file edits — the token guardrail (Hard Rule 7) intentionally appears in four places that must stay in sync: SKILL.md Hard Rules #7 · workflow.md T3 step 4 · global-agentsmd.md template BUILD § 4 · build-loop.md § Token Guardrail. Additive-only merging appears in SKILL.md HR5 · hygiene.md §1–2 · global/project templates' header comments. Update all sites or none.
