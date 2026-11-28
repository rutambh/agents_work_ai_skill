<!-- AGENT: Do not read this file. It is for humans. Read SKILL.md instead. -->
# Agents Work Protocol (v2.0.0)

**One universal skill that makes any AI coding agent work like a senior developer — understand first, ask until clear, plan big chains, build with a think-first loop, remember everything.**

An open-source [agent skill](https://agentskills.io): pull this repo, tell your AI to install it into any project (or as a standalone global skill), and it establishes a **central brain** plus a **project-level `AGENTS.md`** — then enforces that way of working on every future task. No junctions or PowerShell scripts required.

---

## The problem it solves

AI agents start building immediately. They guess business rules instead of asking, treat a five-file feature as "one small change", burn tokens re-analyzing dead ends, and forget every lesson the moment the session ends.

This protocol replaces vibes with discipline:

1. **Direct, portable installation** — AI copies the runtime skill directly into `<project>/.agents/skills/agents_work_protocol_skill/` (or your global skills folder) and injects a small managed binding block into the project's `AGENTS.md`.
2. **Context-first commands** — `/planandbuild` for full phase-wise planning with task-status tracking; `/contextgatherandbuild` for fast triage, chain mapping, and building.
3. **Versioned updates** — `projects/installed.json` (gitignored) tracks every installed project and standalone copy so you can `git pull` and tell your AI to update all of them safely.
4. **Anti-token-burn guardrails** — think-first loop before changes; three unproductive rethink rounds = stop and consult the user.

---

## How It Works

1. **Index-driven loading (`INDEX.md`)** — The AI reads `INDEX.md` first and decides which `reference/*.md` specs (`planning.md`, `build-loop.md`, `project-structure.md`, `ui-standards.md`, etc.) are needed for the specific task.
2. **Two distinct workflows** — `/planandbuild` (planning-only) and `/contextgatherandbuild` (context + triage + plan + build) are separate workflows so you can plan first or build end-to-end.

## Commands

All commands require reading the project's MD files and codebase context **first** — never acting from assumptions.

### `/planandbuild` (Planning Only)
1. Reads project `AGENTS.md`, relevant MD docs, and scans the codebase.
2. Asks clarifying questions in one batch and confirms scope.
3. Generates `plans/<feature>/` using `templates/plan-index.md` and `templates/plan-phase.md`:
   - `INDEX.md`: Tracks the status (`[ ]`, `[/]`, `[x]`, `[!]`) of every phase and task so any AI can resume from where it left off.
   - `phase-01-*.md`, etc.: Descriptive phases broken into small tasks, explicitly documenting the **Impact Chain** (which change affects which files).
4. **Stops** without editing application code.

### `/contextgatherandbuild` (Plan + Build)
1. Gathers context from project MDs and codebase.
2. Triages (SMALL vs. BIG) and clarifies in one batch.
3. Plans in `plans/` and executes the **chain-aware build loop** (Think-First Loop across all impacted files, verify, update statuses, advance).

---

## Install & Update

### 1. Pull this repo
```bash
git clone https://github.com/rutambh/agents_work_protocol_skill.git
```

### 2. Install into a project (or standalone)
Open your project (or any session) and tell your AI:
- **Project install**: *"Install `agents-work-protocol` for this project."*
  - Copies runtime files (`AGENTS.md`, `SKILL.md`, `INDEX.md`, `reference/`, `templates/`, `CHANGELOG.md`, `VERSION`) into `<project>/.agents/skills/agents_work_protocol_skill/`.
  - Injects the `<!-- BEGIN: agents-work-protocol:brain v2 -->` binding block into `<project>/AGENTS.md` without touching project-owned content.
  - Registers the project in `projects/installed.json` (gitignored).
- **Standalone install** (no project): *"Install `agents-work-protocol` as a standalone skill."*
  - Copies runtime files into your host's global skills directory and registers it in `projects/installed.json` with `"type": "standalone"`.

### 3. Update after `git pull`
Pull the latest changes in this repo, then tell your AI:
- *"Update `agents-work-protocol`"* (for the current project, standalone install, or all projects in `projects/installed.json`).
- The AI compares `VERSION`, overwrites **only** the managed skill files and `AGENTS.md` binding block (preserving `plans/` and project-owned content), updates `projects/installed.json`, and summarizes what changed from `CHANGELOG.md`.

---

## Documentation

- [`AGENTS.md`](AGENTS.md) — central brain contract: universal rules for every enrolled project.
- [`SKILL.md`](SKILL.md) — entry point: hard rules, `/planandbuild`, `/contextgatherandbuild`, Install & Update Module.
- [`CHANGELOG.md`](CHANGELOG.md) — versioned release notes.
- [`reference/workflow.md`](reference/workflow.md) — every phase, decision rules, and triage.
- [`reference/planning.md`](reference/planning.md) — plans folder spec and resumption procedure.
- [`reference/build-loop.md`](reference/build-loop.md) — chain building, think-first loop, token guardrail.

---

## Compatibility

Works with any agent that reads files and follows markdown instructions: Antigravity, Claude Code, OpenCode, Cursor, Windsurf, Codex CLI, Gemini CLI, Copilot, and friends. Stack-neutral.

## License

[MIT](LICENSE)
