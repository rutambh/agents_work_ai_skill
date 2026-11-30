<!-- AGENT: This file is for human review only. Not operational. Read SKILL.md instead. -->
# Skills Audit — agents-work-protocol v2.2

Build audit for cross-AI review and extension: loading model, file inventory,
design decisions, security review, known limitations, and test recommendations.

## Purpose & Audience

This skill encodes a senior-developer way of working as a portable, host-neutral
agent skill: relevant context first, ask until clear, triage size and risk, plan
chains not files, build with think-first loops, verify with evidence, and
remember lessons. Audience: any AI coding agent, any stack, any host.

## Loading Model

Three activation routes:

1. **Project binding** — the project `AGENTS.md` contains a `:brain v2` block
   pointing at the copied skill. This is the primary route.
2. **Description-triggered** — hosts with skills-folder discovery match the
   `SKILL.md` frontmatter description.
3. **Explicit** — the user names the skill or a command.

A global per-host `AGENTS.md` is optional and usually skipped in multi-host
setups. It is a fallback for single-host use, not the main mechanism.

## File Inventory & Rationale

| File | Role | Rationale |
|---|---|---|
| `AGENTS.md` | Central brain | Universal rules, read order, binding contract, reference map. Loaded every session. |
| `SKILL.md` | Entry point | Overview, hard rules, reference map, commands, install/update. |
| `INDEX.md` | Router | Summarizes every runtime file; canonical-source table. |
| `reference/workflow.md` | Process spine | Setup S0–S4 and per-task T0–T4, risk, context, close-out. |
| `reference/planning.md` | Plan spec | `PLAN.md` + `TRACK-N`, statuses, mini plans, resumption, archive. |
| `reference/build-loop.md` | Discipline | Chain building, think-first, stop triggers, verification, review. |
| `reference/project-agentsmd.md` | Generator spec | Project file regions, host mirrors, context sources, commands, traps. |
| `reference/global-agentsmd.md` | Optional spec | Single-host global file, paths, merge rules. |
| `reference/hygiene.md` | Safety | Additive-only, conflicts, secrets, git, destructive actions, update safety. |
| `reference/memory.md` | Memory spec | What/where/format/timing/caps/compaction. |
| `reference/project-structure.md` | Layout | Canonical folders, plans, docs, `.agents/skills`. |
| `reference/ui-standards.md` | UI rules | Responsive, overflow-safe, age-friendly. |
| `templates/plan.md` | Plan template | Full `PLAN.md` with Context Proof, risk, approval, rollback. |
| `templates/track.md` | Track template | Phases, tasks, phase details, evidence, blockers. |
| `templates/project-agentsmd-template.md` | Project template | Binding block + project-owned sections. |
| `templates/global-agentsmd-template.md` | Global template | Lean single-host fallback. |
| `commands/*` | Command specs | Portable `/agentswork_plan`, `/agentswork_build`, `/agentswork_fix`, etc. |
| `examples/*` | Worked plans | Mini and full examples. |
| `scripts/validate.ps1` | Maintainer check | Version, status, dead refs, paths, markers, index coverage, manifest. |
| `.gitattributes` | Line-ending policy | Forces LF so `MANIFEST.sha256` hashes stay stable across platforms. |
| `docs/ONBOARDING.md` | Human guide | Install, verify, update, uninstall. |
| `docs/Skills_Audit.md` | This file | Design record for cross-AI review. |

## Design Decisions

1. **Central brain + project binding** — one universal contract, one small
   managed block per project. Host-specific global files are optional because
   they drift.
2. **One plan format** — `plans/YYYY-MM-DD_slug/PLAN.md` + `TRACK-N_name.md`.
   Chosen over a second phase/index model to keep resumption and status roll-up
   unambiguous. Existing folders with other separators and `PLAN.md`-only
   folders remain valid.
3. **Fixed status vocabulary** — `[ ] [~] [x] [!] [-]`. Free-text statuses defeat
   machine resumption; five states cover reality.
4. **Mini plans for SMALL tasks** — one track, one phase, 1–3 tasks. Keeps
   traceability without full ceremony.
5. **Relevant context, not all context** — read the project `AGENTS.md`, the MD
   docs relevant to the task, and the code chain. Record Context Proof so the
   claim is auditable.
6. **Risk + stop triggers** — size tells you how much work; risk tells you how
   careful. Destructive/auth/payment/dependency/CI actions stop for approval.
7. **Approval + evidence** — approval is recorded in the plan; Done requires a
   command, result, and date. This survives context resets.
8. **Portable commands** — command specs, not host-specific files. Hosts map them
   or use trigger phrases.
9. **Safe update** — backup, manifest comparison, local-edit detection, diff, and
   changelog summary before overwrite.
10. **Memory as one-liners** — keeps memory in the always-loaded surface, capped
    at ~20 lines/section with consent-gated compaction.

## Security Review

- Secrets: specs forbid values everywhere; names and locations only. Memory and
  evidence rules include redaction.
- Injection surface: skill reads repo files; generated blocks are static
  templates — no eval, no network calls. Markdown-only runtime.
- Destructive operations: additive-only plus explicit-consent exceptions; stop
  triggers for data/auth/payments/CI.
- Supply chain: plain files, no runtime dependencies. The optional validator is a
  maintainer script, not part of the runtime copy.
- License: MIT `LICENSE` ships with every runtime copy.

## Known Limitations

- Auto-activation varies by host; the project binding and explicit commands are
  the fallbacks.
- Registry detection is best-effort; exotic setups need manual `installed.json`
  entries.
- Status discipline relies on model compliance; the validator checks syntax, not
  whether the model actually verified behavior.
- Host file conventions drift; verify the current path before writing a global
  file or host mirror.
- `.agents/skills/` is gitignored, so a fresh clone needs an install/update step.

## Recommended Testing

1. **Baseline (RED)**: give a subagent a multi-area feature request WITHOUT the
   skill; record guesses-instead-of-questions, single-file thinking, missing
   statuses.
2. **GREEN**: repeat WITH the skill loaded; verify Context Proof, triage/risk,
   mini vs full plan, impact map completeness, approval record, evidence, and
   stop-trigger behavior.
3. **REFACTOR**: capture rationalizations ("it's just one file", "I'll add
   statuses later") into Common Mistakes / stop triggers.
4. **Retrieval tests**: can an agent find the resumption procedure, status
   vocabulary, and command table cold? Are template anchors unique?
5. **Update test**: install an old copy, modify one managed file, run `/agentswork_update`;
   verify backup, local-edit warning, diff, and preserved project content.

## Duplication Map

These must stay in sync; the validator checks the mechanical parts:

- 13 non-negotiables: `AGENTS.md` §3 ↔ `SKILL.md` Hard Rules ↔ global template.
- Plan format/statuses: `reference/planning.md` ↔ `templates/plan.md` ↔
  `templates/track.md` ↔ `SKILL.md` ↔ `commands/*`.
- Context rule: `AGENTS.md` §3.1 ↔ `reference/workflow.md` T1 ↔
  `reference/build-loop.md` §0 ↔ project template.
- Stop triggers: `AGENTS.md` §3.7 ↔ `reference/build-loop.md` §2 ↔
  `commands/agentswork_build.md` ↔ `commands/agentswork_fix.md`.
- Binding block: `AGENTS.md` §6 ↔ `reference/project-agentsmd.md` ↔
  `templates/project-agentsmd-template.md` ↔ install module.

## Extension Guide

New concern → new `reference/<topic>.md` following the house pattern (Purpose /
When / Rules / Template / Common Mistakes), plus a Reference Map row in
`SKILL.md` and `INDEX.md`. Changing a hard rule requires updating `AGENTS.md`,
the affected template(s), `commands/*`, and this audit. Run
`scripts/validate.ps1` before release.
