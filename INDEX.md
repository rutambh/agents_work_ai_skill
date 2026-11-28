# Index — Agents Work Protocol (long summary)

Read this first. It summarizes every MD in this skill so you load only what the task needs.

## AGENTS.md
Central brain contract. Identity, read order, non-negotiables, workflow summary, skill routing, project binding contract, path/hygiene rules, precedence, reference map. Read after the project `AGENTS.md` and before `SKILL.md`.

## SKILL.md
Entry point. Hard rules (context before code, triage, no big build without plan, chains not files, additive-only, no secrets, stop looping, fix the bug not the neighborhood, no tooling assumptions, approval before implementation, brutal honesty, free-only, no hallucination), reference map, token discipline. Read when starting any task or setting up AGENTS.md.

## reference/workflow.md
Setup path S0–S4 and per-task path T0–T4, plus New Project Path. Triage rules, clarity gate, planning, build loop, close-out. Read when running setup or any task.

## reference/global-agentsmd.md
Optional per-host spec: when to skip it in multi-host setups, host paths, merge rules, lean target (<80 lines), template usage. Read only when a single-host global file is explicitly requested.

## reference/project-agentsmd.md
Spec for project AGENTS.md. Two regions: a managed `:brain v2` binding block and project-owned content (snapshot, context sources, memory, plans index). Additive injection, `project-memory` block handling, path rules, extraction guide, common mistakes. Read when generating/updating a project file.

## reference/planning.md
Plans folder spec: structure, PLAN.md/TRACK-N anatomy, status vocabulary, update discipline, resumption procedure. Read when creating/resuming a plan.

## reference/build-loop.md
Chain building, think-first loop, token guardrail (3 rounds), focus protocol (bug/feature), verification rules. Read during build phase.

## reference/memory.md
Lessons/common fixes and user workstyle: what/where/format/timing/caps/compaction. Read at close-out.

## reference/hygiene.md
Additive-only merging, conflicts, secrets, interruption safety, scope, collisions, human-only files. Read for safety questions.

## reference/project-structure.md
Canonical professional folder layout for chain development. Read when scaffolding/reorganizing.

## reference/ui-standards.md
Responsive/overflow-safe rules and age-friendly (5/80) UI rules. Read for any UI work.

## templates/global-agentsmd-template.md
Template for the optional per-host global AGENTS.md (lean, tool-neutral, includes honesty/feasibility). Used only in single-host setups.

## templates/project-agentsmd-template.md
Template for project AGENTS.md: managed brain binding block + project-owned snapshot, context sources, conventions, memory, plans index.

## reference/Skills_Audit.md
Architecture & build audit for cross-AI review: loading model, file rationale, design decisions, and known limitations.

## How to use this index
1. Read `INDEX.md` first.
2. Let the AI decide and open only the `reference/*.md` or `templates/*.md` files the task needs.
3. Do not read `README.md` or `docs/` (human-only).
