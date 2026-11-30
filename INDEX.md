# Index — Agents Work Protocol (long summary)

Read this first. It summarizes every MD in this skill so you load only what the
task needs. For any topic below, the canonical file is the source of truth; other
files link to it instead of restating it.

## Canonical Sources

| Topic | Canonical file |
|---|---|
| Plan structure, statuses, resumption | `reference/planning.md` |
| Setup and per-task workflow | `reference/workflow.md` |
| Build loop and verification | `reference/build-loop.md` |
| Project AGENTS.md spec | `reference/project-agentsmd.md` |
| Optional global AGENTS.md | `reference/global-agentsmd.md` |
| Safety, additivity, secrets | `reference/hygiene.md` |
| Memory rules | `reference/memory.md` |
| Install and update | `SKILL.md` |
| Commands | `commands/INDEX.md` |

## Runtime Files

### AGENTS.md

Central brain contract. Identity, read order, 13 non-negotiables, workflow
summary, skill routing, project binding contract, path/hygiene rules, precedence,
reference map. Read after the project `AGENTS.md` and before `SKILL.md`.

### SKILL.md

Entry point. Overview, hard rules, reference map, token discipline, command
table, install and update module. Read when starting any task or setting up
AGENTS.md.

### reference/workflow.md

Setup path S0–S4 and per-task path T0–T4, plus the New Project Path. Triage,
risk, clarity gate, planning, build loop, close-out, session checklists. Read
when running setup or any task.

### reference/planning.md

Canonical plan spec: `plans/YYYY-MM-DD_slug/PLAN.md` + `TRACK-N_name.md`,
status vocabulary, mini plans, Context Proof, assumptions, risk/rollback,
update discipline, resumption, archive policy. Read when creating or resuming a
plan.

### reference/build-loop.md

Chain building, think-first loop, stop triggers, scope gate, verification
evidence, review checklist, common mistakes. Read during the build phase.

### reference/project-agentsmd.md

Project AGENTS.md spec: managed `:brain v2` block, project-owned content,
Context Sources, Commands, Traps, memory, Plans Index, host mirrors. Read when
generating or updating a project file.

### reference/global-agentsmd.md

Optional per-host spec: when to skip it, host paths, merge rules, lean target
(<80 lines), template usage. Read only when a single-host global file is
explicitly requested.

### reference/hygiene.md

Additive-only merging, conflicts, secrets, interruption safety, scope, collisions,
git safety, human-only files. Read for safety questions.

### reference/memory.md

Lessons, common fixes, and user workstyle: what/where/format/timing/caps/
compaction. Read at close-out.

### reference/project-structure.md

Canonical professional folder layout for chain development. Read when
scaffolding or reorganizing.

### reference/ui-standards.md

Responsive, overflow-safe, age-friendly UI rules. Read for any UI work.

### templates/plan.md

`PLAN.md` template: status, risk, approval, problem, goals, Context Proof,
assumptions, impact map, tracks, decisions, open questions, rollback, Resume Here.

### templates/track.md

`TRACK-N_name.md` template: status, phases, tasks, phase details, verification
evidence, notes and blockers.

### templates/project-agentsmd-template.md

Project AGENTS.md template: managed brain binding block plus project-owned
snapshot, context sources, commands, traps, conventions, memory, plans index.

### templates/global-agentsmd-template.md

Optional per-host global AGENTS.md template (lean, tool-neutral, includes
honesty/feasibility, secrets, and additive-only rules). Used only in single-host
setups.

### commands/INDEX.md

Portable command specs: `/agentswork_plan`, `/agentswork_build`,
`/agentswork_fix`, `/agentswork_resume`, `/agentswork_verify`,
`/agentswork_review`, `/agentswork_close`, `/agentswork_doctor`,
`/agentswork_update`, `/agentswork_remember`, `/agentswork_handoff`,
`/agentswork_help`. Legacy aliases: `/agentswork_planandbuild`,
`/agentswork_contextgatherandbuild`. The `agentswork_` namespace prevents
collisions with other skills.

### examples/INDEX.md

Worked examples: one small mini plan and one big multi-track plan, using the
canonical format.

## Release Files

### VERSION

Single source of the release number. Must match `SKILL.md` frontmatter,
`AGENTS.md`, `README.md`, and the top `CHANGELOG.md` entry.

### CHANGELOG.md

Versioned release notes. Historical entries may name removed files; the
validator excludes this file from dead-reference checks.

### LICENSE

MIT license, copied into every runtime install.

### MANIFEST.sha256

SHA-256 hashes of runtime files; the update module uses it to detect local edits
before overwriting an installed skill.

## Human-Only

### docs/ONBOARDING.md

Human install, verify, update, and uninstall guide. Not part of the runtime copy.

### docs/Skills_Audit.md

Architecture and build audit for cross-AI review: loading model, file rationale,
design decisions, known limitations, testing recommendations. Not part of the
runtime copy.

### README.md, projects/, scripts/

Operator files: repository overview, install registry, and the maintainer
validator. Never copied into a project.

## How to use this index

1. Read `INDEX.md` first.
2. Open only the `reference/*`, `templates/*`, or `commands/*` files the task needs.
3. Do not read this skill repo's `README.md` or `docs/` during task work; they
   are human/operator files. In an enrolled project, `docs/` is context.
