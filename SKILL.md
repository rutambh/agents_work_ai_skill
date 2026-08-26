---
name: agents-work-protocol
description: Use when starting any coding task or feature in any project — before implementation begins; when the user asks to set up their agent's way of working, generate or update a global AGENTS.md or a project-level AGENTS.md, plan a large multi-file implementation, resume interrupted work from a plans folder, or capture lessons and user preferences after finishing work; and whenever AGENTS.md references this protocol.
---

# Agents Work Protocol

## Overview

A universal way-of-working protocol for AI coding agents. Installed once, it does two things: **generates the two files that govern behavior** — a *global* way-of-working file (`AGENTS.md` on OpenCode/Codex, `CLAUDE.md` on Claude Code, `GEMINI.md` on Gemini CLI; full table in `reference/global-agentsmd.md`) and a *project-level* `AGENTS.md` (what the agent knows about this project) — and then **enforces a working discipline on every task**: clarity before code, triage before ceremony, plan before scale, chains before files.

**Core principle:** work like a senior developer. Understand first, ask until clear, classify the size before choosing the process, plan multi-file changes as chains, build with a think-first loop instead of trial-and-error, and leave behind enough status and memory that any AI — including a future you — resumes instantly after interruption.

## When to Use

Use this skill when any of these are true:

- A coding task or feature request arrives and no governing `AGENTS.md` is loaded yet.
- The user asks to set up their agent's way of working, or to generate/update a global or project `AGENTS.md`.
- The user asks to plan a big implementation, or mentions "plans folder", tracks, or resuming interrupted work.
- A task turns out to touch more than one file/area and no plan exists yet.
- The user asks "what did we learn", "remember this", or reports a repeat issue worth capturing.

Do NOT use for: pure Q&A conversations, reading/explaining code without changing it, or throwaway scripts the user explicitly calls one-off.

## Hard Rules (non-negotiable)

1. **Clarity before code.** Never implement past a genuine unknown. Ask, wait for the answer; if doubt remains, ask again. Proceeding unclear is a bug factory.
2. **Triage before ceremony.** Classify every request: small fixes stay fast (no plan file); big chains get the full plan treatment. Skipping triage in either direction is a failure.
3. **No big build without a plan file.** Multi-file work gets a `plans/` entry BEFORE code is written, and statuses are updated as work happens — any AI must be able to resume cold.
4. **Chains, not files.** Before changing anything, enumerate every impacted area — models, APIs, state, UI, tests, configs, docs. A change that helps one file and silently breaks three is a bug, not a win.
5. **Delete nothing.** Toward user files this protocol is additive only: it appends and merges, never overwrites or removes. Existing `AGENTS.md` content, `.gitignore`, CI configs are respected; conflicts go to the user.
6. **Never document secret values.** Keys, tokens, passwords — names and locations only, contents nowhere.
7. **Stop looping.** Three rethink rounds with no new information means stop, write down findings, and consult the user. Token-burning analysis loops are forbidden.

## Operating Flow

Two paths. Setup runs once per machine and once per project. Per-task runs forever.

```
SETUP PATH (once)
S0 Preflight ──► S1 Intake ──► S2 Global AGENTS.md ──► S3 Project AGENTS.md ──► S4 Verify+Report
 (consent,        (defaults      (per-host location)    (repo root, registry,    (checklist)
  detect hosts)    or custom)                            memory, plans index)

PER-TASK PATH (every session)
T0 Triage ──► T1 Clarity Gate ──► T2 Plan ──► T3 Build Loop ──► T4 Close-out
 (small=fix    (read docs; ask     (plans/      (tools, chain      (statuses,
  now; big=     till truly clear)   folder)      building,          memory,
  plan)                                          think-first)       report)
```

1. **Open `reference/workflow.md` first.** It defines both paths phase by phase with every decision rule. Do not improvise a different order.
2. **Setup generates the two governing files** from their specs: `reference/global-agentsmd.md` (template + per-host locations) and `reference/project-agentsmd.md` (registry, memory, plans index). Merge additively into existing files — see `reference/hygiene.md`.
3. **Every task runs the T-path:** triage in T0 decides everything downstream. Small → fix now with the mini impact scan. Big → plan per `reference/planning.md`, then build per `reference/build-loop.md`.
4. **Close every task with T4:** statuses current, lessons and user workstyle recorded per `reference/memory.md`.

## Reference Map

| You need to… | Open |
|---|---|
| Run setup or the per-task flow, phase by phase | `reference/workflow.md` |
| Generate/update the global AGENTS.md | `reference/global-agentsmd.md` |
| Generate/update a project AGENTS.md | `reference/project-agentsmd.md` |
| Create or resume a plan for a big implementation | `reference/planning.md` |
| Build safely across many files (chain building, think-first loop) | `reference/build-loop.md` |
| Record lessons, common fixes, user workstyle | `reference/memory.md` |
| Safety: additivity, secrets, collisions, interruption handling | `reference/hygiene.md` |

## Common Mistakes

- Diving into code because the request "sounds simple" — the clarity gate applies regardless of size.
- Writing full plan ceremony for a one-line CSS fix — triage exists precisely to prevent this.
- Planning only the file being edited instead of the whole chain (the missed migration, the missed type, the missed test).
- Finishing work without updating track statuses — the next session then starts blind and redoes decisions.
- Overwriting a user's hand-written AGENTS.md instead of merging additively (Hard Rule 5).
- Re-analyzing the same dead-end approach round after round — that is the token-burn loop; Hard Rule 7 caps it at three.
- Hand-rolling what an available skill/MCP/plugin already does well.
