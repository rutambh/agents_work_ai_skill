---
name: agents-work-protocol
version: 2.0.0
description: Use when starting any coding task or feature in any project — before implementation begins; when the user asks to set up their agent's way of working, generate or update a project-level AGENTS.md (optionally a per-host global AGENTS.md), plan a large multi-file implementation, resume interrupted work from a plans folder, or capture lessons and user preferences after finishing work; and whenever AGENTS.md references this protocol.
---

# Agents Work Protocol

## Overview

A universal way-of-working protocol for AI coding agents. A central brain (`AGENTS.md` in this skill) anchors every enrolled project through a small managed binding block inside the *project-level* `AGENTS.md`, so universal rules have exactly one source. It then enforces working discipline on every task: clarity before code, triage before ceremony, plan before scale, chains before files.

A *global* per-host `AGENTS.md` is **optional**. When multiple agents are used (OpenCode, Antigravity, Claude Code, Gemini CLI, and others), skip it: each host expects a different path, so a host-level file drifts and leaves other hosts out. The project binding is portable and is the primary mechanism.

**Core principle:** work like a senior developer. Understand first, ask until clear, classify size before choosing process, plan multi-file changes as chains, build with think-first loops, and leave enough status and memory that any AI resumes instantly after interruption.

This skill governs **how the agent works** on existing or brand-new projects. For a new project, the user's descriptive MD file is the primary context; the agent plans, designs flow in a loop with the user, writes track MDs (including UI), then builds. It does not generate project documentation (use a dedicated docs skill for that) and assumes no specific tools, plugins, or MCPs.

## When to Use

- A coding task arrives and no governing `AGENTS.md` is loaded yet.
- The user asks to set up, generate, or update any AGENTS.md / way-of-working file.
- A task touches more than one file/area and no plan exists yet.

Do NOT use for: pure Q&A, reading/explaining code without changing it, or throwaway one-off scripts.

## Hard Rules (non-negotiable)

1. **Context before code.** Read ALL project MD files/documents (any location) and scan the codebase chain before acting. Docs may be stale - code is truth. Ask, wait, ask again if doubt remains. _Mistake to avoid: diving into code because the request "sounds simple."_
2. **Triage before ceremony.** Classify every request as SMALL or BIG (see `reference/workflow.md` T0). Skipping triage in either direction is a failure. _Mistake: writing full plan ceremony for a one-line CSS fix._
3. **No big build without a plan file.** Multi-file work gets a `plans/` entry BEFORE code, statuses updated as work happens. _Mistake: planning only the file being edited instead of the whole chain._
4. **Chains, not files.** Before changing anything, enumerate every impacted area — models, APIs, state, UI, tests, configs, docs. A change that helps one file and silently breaks three is a bug. _Mistake: finishing work without updating track statuses._
5. **Delete nothing.** Toward user files this protocol is additive only: appends and merges, never overwrites or removes. Conflicts go to the user. _Mistake: overwriting a user's hand-written AGENTS.md._
6. **Never document secret values.** Keys, tokens, passwords — names and locations only, contents nowhere.
7. **Stop looping.** Three rethink rounds with no new information → stop, write findings, consult the user. _Mistake: re-analyzing the same dead-end approach round after round._
8. **Fix the bug, not the neighborhood.** Solve the actual issue first; dependent bugs next; fallback only if needed. No "while here" refactors.
9. **No tooling assumptions.** This protocol is tool-neutral. Do not assume any skill, plugin, MCP, or IDE capability exists; work from project files and the user's answers.
10. **Approval before implementation.** Gather context, propose a solution, ask questions, revise, repeat until the user is satisfied, then plan/build. Never start from a guess.
11. **Brutal honesty.** Never say yes-is-possible to buy time. If a request is infeasible, say so plainly and offer to drop it. No false optimism.
12. **Free-only.** Never propose paid tools, subscriptions, or third-party services. Always seek the most feasible, durable, stable, free solution. If free is not feasible, say so and let the user drop it.
13. **No hallucination.** Answer with verified context only. If understanding is insufficient, take the time needed (days if required) to gather verified context. Never invent facts, APIs, or behavior.

## Reference Map

| You need to… | Open |
|---|---|
| Load the central brain contract | AGENTS.md |
| Index of all skill MDs (read first) | INDEX.md |
| Run setup or the per-task flow, phase by phase | `reference/workflow.md` |
| Optional per-host global AGENTS.md (single-host only) | `reference/global-agentsmd.md` |
| Generate/update a project AGENTS.md | `reference/project-agentsmd.md` |
| Create or resume a plan for a big implementation | `reference/planning.md` |
| Build safely across many files (chain building, think-first loop) | `reference/build-loop.md` |
| Record lessons, common fixes, user workstyle | `reference/memory.md` |
| Safety: additivity, secrets, collisions, interruption handling | `reference/hygiene.md` |
| Standard project folder structure | `reference/project-structure.md` |
| Responsive, overflow-safe, age-friendly UI rules | `reference/ui-standards.md` |

## Token Discipline

- Generated `AGENTS.md` files load every session: keep them lean (central brain < 140 lines; optional global < 80 lines; project file ≤ 150 lines; project memory ≤ 20 lines/section).
- The project binding block is ~10 lines. Universal rules live in the central `AGENTS.md`; do not copy them into every project.
- Context: read ALL project MD files/documents (any location) and scan the codebase chain. Docs may be stale - code is truth. Verify before claiming.
- Read skill `INDEX.md` first; let the AI decide which `reference/*.md` or `templates/*.md` files the task needs.
- Plans: one line per task, status flips inline, no narrative.
- Do not load or reference human-only files (`README.md`, `docs/`).
- The enrolled skill is copy-installed per project (or standalone); updates are applied via the Update Module below.

## Commands

All commands below require reading the project's MD files and codebase context **first** — never act from assumptions.

### `/planandbuild` (Planning Only)
1. **Read Context**: Read the project's `AGENTS.md`, relevant MD docs, and scan the codebase.
2. **Design & Clarify**: Ask any clarifying questions in one batch and confirm scope.
3. **Generate Phase-Wise MDs**: Create `plans/<feature>/` using `templates/plan-index.md` and `templates/plan-phase.md`:
   - **Index file (`plans/<feature>/INDEX.md`)**: Tracks the status (`[ ]`, `[/]`, `[x]`, `[!]`) of every phase and task so any AI can resume from where it left off.
   - **Phase MDs (`plans/<feature>/phase-01-*.md`, etc.)**: Descriptive, broken into small actionable tasks, and explicitly documenting the **Impact Chain** (which change affects which files: data/models, API/logic, state, UI, tests, configs, docs).
4. **Stop**: Do **not** edit application code. Present the plan and wait for the user to trigger building.

### `/contextgatherandbuild` (Plan + Build)
1. **Gather Context**: Read project MDs and scan the impacted codebase chain.
2. **Triage (T0)**: Classify as SMALL or BIG (`reference/workflow.md`).
3. **Clarify & Propose (T1)**: Ask all questions in one batch, propose the solution, and wait for explicit approval.
4. **Plan (T2)**: Create/update the `plans/` entry.
5. **Chain-Aware Build Loop (T3)**: Build one phase at a time across all impacted files using the Think-First Loop, verify, update statuses, and advance.

## Install & Update Module

### Direct Project Install (No Junctions)
When the user asks to install this skill into a project:
1. Copy runtime files (`AGENTS.md`, `SKILL.md`, `INDEX.md`, `reference/`, `templates/`, `CHANGELOG.md`, `VERSION`) into `<project>/.agents/skills/agents_work_protocol_skill/`. (Do not copy `scripts/`, `projects/`, or `README.md`.)
2. Inject or refresh the `<!-- BEGIN: agents-work-protocol:brain v2 -->` … `<!-- END: agents-work-protocol:brain v2 -->` binding block in `<project>/AGENTS.md` (create a minimal `AGENTS.md` if missing; never overwrite project-owned content).
3. Add `.agents/skills/` to `<project>/.gitignore` if it is a git repo.
4. Record `{ "path": "<project>", "type": "project", "version": "<VERSION>", "updatedAt": "<ISO-date>" }` in `projects/installed.json` (gitignored in this repo; create it if missing).

### Standalone Skill Install (No Project)
When the user asks to install this skill without a target project:
1. Copy the same runtime files into the host's global skills directory (e.g., `~/.agents/skills/agents_work_protocol_skill/`).
2. Record `{ "path": "<global-skill-dir>", "type": "standalone", "version": "<VERSION>", "updatedAt": "<ISO-date>" }` in `projects/installed.json`.

### Update Module
When the user pulls updates and asks to update this skill (for the current project, standalone install, or all entries in `projects/installed.json`):
1. Compare the target's `VERSION` against this repo's `VERSION`.
2. Overwrite **only** the managed skill folder (`.agents/skills/agents_work_protocol_skill/` or standalone dir) and refresh the `<!-- BEGIN: agents-work-protocol:brain v2 -->` block in `AGENTS.md`. Never touch `plans/` or project-owned `AGENTS.md` content.
3. Update `version` and `updatedAt` in `projects/installed.json`.
4. Print a summary of what changed from `CHANGELOG.md` between the old and new versions.







