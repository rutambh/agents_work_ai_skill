<!-- AGENT: Do not read this file. It is for humans. Read SKILL.md instead. -->
# Agents Work Protocol

**One universal skill that makes any AI coding agent work like a senior developer — understand first, ask until clear, plan big chains, build with a think-first loop, remember everything.**

An open-source [agent skill](https://agentskills.io): install it into your AI agent's skills folder, run setup once, and it generates the two files that govern behavior — a **global `AGENTS.md`** (how the agent works everywhere) and a **project-level `AGENTS.md`** (what the agent knows about this repo) — then enforces that way of working on every future task.

---

## The problem it solves

[](#the-problem-it-solves)

AI agents start building immediately. They guess business rules instead of asking, treat a five-file feature as "one small change", burn tokens re-analyzing dead ends, and forget every lesson the moment the session ends. Worse: each tool you use has its own conventions, so nothing carries over.

This protocol replaces vibes with discipline:

1. **Two governing files** — global way-of-working + per-project context (registry of skills/MCPs/plugins, lessons learned, your workstyle, index of active plans). Every session starts knowing how to work and what has been learned.
2. **A per-task flow** — triage (quick fix vs planned build) → clarity gate (questions until truly clear) → plans folder (`plans/<task>/` with tracks → phases → tasks, task-level status) → chain building across ALL impacted files → close-out that records statuses and memories.
3. **Anti-token-burn guardrails** — think-first loop before changes; three unproductive rethink rounds = stop and consult the user.

## How it works

[](#how-it-works)

```
SETUP PATH (once)
S0 Preflight ──► S1 Intake ──► S2 Global AGENTS.md ──► S3 Project AGENTS.md ──► S4 Verify+Report
 (consent,        (defaults      (per-host location)    (repo root: snapshot,
  detect hosts)    or custom)                            registry, memory)

PER-TASK PATH (every session, forever)
T0 Triage ──► T1 Clarity Gate ──► T2 Plan ──► T3 Build Loop ──► T4 Close-out
 (small=fix    (read docs; ask     (plans/      (tools first,      (statuses,
  now; big=     till truly clear)   folder)      chain build,       memory,
  plan)                                          think-first)       report)
```

## What gets generated

[](#what-gets-generated)

```
~/.config/opencode/AGENTS.md        # GLOBAL file — name+path vary per host:
~/.claude/CLAUDE.md                 #   OpenCode → AGENTS.md
~/.codex/AGENTS.md                  #   Claude Code → CLAUDE.md · Gemini → GEMINI.md
                                    #   (full table in reference/global-agentsmd.md)
your-project/
├── AGENTS.md                       # snapshot · registry · lessons ·
│                                   # workstyle · plans index (marked block)
└── plans/
    └── 2026-08-25_user-auth/
        ├── PLAN.md                 # problem · impact map · tracks · decisions
        ├── TRACK-1_data.md         # phases → small tasks, status per task
        ├── TRACK-2_api.md
        └── TRACK-3_ui.md
```

Existing `AGENTS.md` / `CLAUDE.md` content is **never overwritten** — generated sections live inside marked begin/end blocks, merged additively. Secret values are never documented anywhere — names and locations only.

## First run: what's automatic vs what's on you

[](#first-run-whats-automatic-vs-whats-on-you)

**Done for you:** host detection, additive generation of both governing files, registry detection pass (one line per available skill/MCP/plugin/doc), resumable plan scaffolding whenever a task is big.

**On you:** answering intake (defaults vs customization, core idea of the project), acknowledging plans before builds, unblocking `[!]` items, occasional consent for memory compaction.

> **Honest caveat:** whether the skill auto-activates depends on your host's skill discovery. If nothing happens, say explicitly: *"use agents-work-protocol"* or *"follow my way of working"*. Works in any agent that reads files and follows markdown instructions.

## Install

[](#install)

Clone into your agent's skills directory (the folder name is how hosts discover it; the canonical id in SKILL.md frontmatter is `agents-work-protocol`):

| Host | Path |
|---|---|
| OpenCode | `~/.config/opencode/skills/agents_work_protocol_skill/` |
| Claude Code | `~/.claude/skills/agents_work_protocol_skill/` |
| Codex CLI / Copilot CLI / Gemini CLI | `~/.agents/skills/agents_work_protocol_skill/` |
| Cursor / Windsurf | per their skills/rules folders |
| Any host | clone anywhere readable, tell your agent to follow its `SKILL.md` |

```bash
git clone https://github.com/rutambh/agents_work_protocol_skill.git
# then copy/move into your host's skills folder above
```

No runtime dependencies. No scripts. Markdown all the way down.

## Usage

[](#usage)

Ask naturally:

- *"Set up my way of working."* / *"Generate my AGENTS.md files."*
- *"Build <feature>"* — the protocol triages, gates, plans, and builds automatically.
- *"Continue where we left off."* — cold-start resume from `plans/`.
- *"Remember this."* — converts to a one-line memory in the right section.
- *"Update my way of working."* — revises the global marked block.

## Documentation

[](#documentation)

- [`SKILL.md`](/rutambh/agents_work_protocol_skill/blob/main/SKILL.md) — entry point: hard rules, operating flow, reference map.
- [`reference/workflow.md`](/rutambh/agents_work_protocol_skill/blob/main/reference/workflow.md) — every phase, both paths, decision rules.
- [`reference/planning.md`](/rutambh/agents_work_protocol_skill/blob/main/reference/planning.md) — plans folder spec + resumption procedure.
- [`reference/build-loop.md`](/rutambh/agents_work_protocol_skill/blob/main/reference/build-loop.md) — chain building, think-first loop, token guardrail.
- [`Skills_Audit.md`](/rutambh/agents_work_protocol_skill/blob/main/Skills_Audit.md) — full build audit for cross-AI review.

## Compatibility

Works with any agent that reads files and follows markdown instructions: Claude Code, OpenCode, Cursor, Windsurf, Codex CLI, Gemini CLI, Copilot, and friends. Stack-neutral: Flutter, React Native, Swift/Kotlin, Next.js/Nuxt, Python/Go/Rust/JVM backends, monorepos.

Pairs naturally with documentation skills (e.g., [project_docs_protocol_skill](https://github.com/rutambh/project_docs_protocol_skill)): docs get read at T1, registered in the Registry, updated by whatever tool maintains them — this protocol stays fully standalone either way.

## Contributing

Issues and PRs welcome. Reference specs live in `reference/` — keep the pattern (Purpose / When / Rules / Template / Common Mistakes).

## License

[MIT](/rutambh/agents_work_protocol_skill/blob/main/LICENSE)
