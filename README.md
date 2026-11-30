<!-- AGENT: Do not read this file. It is for humans. Read SKILL.md instead. -->
# Agents Work Protocol (v2.2.0)

**A portable agent skill that makes AI coding agents work like senior developers.**

![Version](https://img.shields.io/badge/version-2.2.0-2563eb)
![License](https://img.shields.io/badge/license-MIT-16a34a)
![Works with](https://img.shields.io/badge/works%20with-any%20agent-7c3aed)

Most AI coding agents are fast at writing code and bad at knowing what not to
do. They start before reading the project, guess business rules instead of
asking, treat a multi-file feature as a one-file edit, and call it done because
the code compiled.

Agents Work Protocol is a portable, tool-neutral skill that replaces that with a
repeatable operating system: **context first, approval before code, chain-aware
planning, safety gates, and evidence-based completion.**

It does not replace your project docs, tests, or judgment. It makes the agent
read them, plan the whole impact chain, and prove what it changed.

---

## At a glance

| Topic | Detail |
|---|---|
| Type | Portable Markdown skill |
| Version | 2.2.0 |
| Works with | Any agent that reads files and follows Markdown |
| Install | Copy runtime files and inject one managed binding block |
| Commands | 12 namespaced commands, 2 prefixed aliases |
| Plans | `PLAN.md` + `TRACK-N_name.md` per task |
| Validation | `scripts/validate.ps1` checks 39 runtime files |
| License | MIT |

---

## Quick start

### Install into a project

1. Clone this repository.

   ```bash
   git clone https://github.com/rutambh/agents_work_protocol_skill.git
   ```

2. Open the target project in your AI agent.

3. Tell the agent:

   > Install `agents-work-protocol` for this project.

4. Verify the install:

   > Doctor the `agents-work-protocol` install for this project.

   If your host supports slash commands, `/agentswork_doctor` does the same
   check.

### Update

After pulling a newer version of this repository, tell the agent:

> Update `agents-work-protocol`.

Or use `/agentswork_update`. The updater backs up the installed skill, checks
the manifest for local edits, shows a diff, overwrites only managed files, and
prints the changelog.

Full details: [Installation](#installation) · [Updating](#updating).

---

## Contents

| Start here | Go deeper |
|---|---|
| [Quick start](#quick-start) | [Chain development](#chain-development) |
| [Why this exists](#why-this-exists) | [Commands](#commands) |
| [What it is and isn't](#what-it-is-and-isnt) | [A typical session](#a-typical-session) |
| [Core principles](#core-principles) | [Plans and memory](#plans-and-memory) |
| [How it works](#how-it-works) | [Installation](#installation) |
| [Design decisions](#design-decisions) | [Updating](#updating) |
| [Quality and security](#quality-and-security) | [Health check and uninstall](#health-check-and-uninstall) |
| [Repository structure](#repository-structure) | [Compatibility](#compatibility) |
| [Roadmap](#roadmap) | [FAQ](#faq) |
| [Contributing](#contributing) | [License](#license) |

---

## Why this exists

I built this after watching the same failure mode repeat:

- The agent reads one file and starts editing.
- It guesses a business rule instead of asking.
- It changes the API but forgets the state, the UI, the tests, or the docs.
- It burns tokens re-analyzing a dead end.
- It forgets every lesson when the session ends.
- It says "done" because the code compiled, not because the behavior was
  verified.

The protocol is the checklist I wanted every agent to follow: read the relevant
context, ask until clear, plan the whole chain, build in disciplined phases,
verify with evidence, and leave enough state that the next session can resume
without starting over.

It is intentionally boring. That is the point. Good engineering process should
be predictable.

---

## What it is and isn't

| It is | It isn't |
|---|---|
| A portable skill made of Markdown, templates, commands, and a validator | A framework, runtime, or hosted service |
| A planning and verification protocol for coding agents | An automatic code generator |
| A way to make agent work reviewable, resumable, and easier to hand off | A replacement for your tests, docs, or engineering judgment |
| A central brain plus a project-level binding block | A host-specific plugin that only works in one editor |
| A free, local, open-source workflow | A paid product or a data collection layer |

The skill governs **how the agent works**. Your project still owns its facts,
commands, traps, conventions, and memory.

---

## Core principles

| Principle | What it means |
|---|---|
| **Context before code** | Read the project `AGENTS.md`, the relevant docs, and the code chain. Record what was read in Context Proof. |
| **Clarify before implement** | Ask only the questions that change the plan, in one batch. Propose the solution. Wait for approval. |
| **Triage first** | Classify the task as SMALL or BIG and the risk as Low, Medium, or High before doing ceremony. |
| **Chains, not files** | Map every impacted area: data, API, state, UI, tests, configs, docs. Mark N/A with a reason. |
| **Additive only** | Never overwrite, delete, reorder, or reword user content. Managed regions are marker-defined. |
| **No secrets** | Store names and locations only, never values. Keep project registries local. |
| **Stop for loops and danger** | Three no-new-info rounds, data deletion, auth, payments, secrets, CI changes, or two failed verifications all trigger a stop. |
| **Fix the bug, not the neighborhood** | Solve the reported issue first. No "while here" refactors. |
| **Honesty over optimism** | Be brutally honest about feasibility. No invented APIs, facts, or behavior. |
| **Verify before done** | Done means the chain was verified and the evidence is recorded. Compiled is not verified. |

---

## How it works

Every task runs through five phases:

| Phase | What happens | Output |
|---|---|---|
| **T0 — Triage** | Classify SMALL or BIG and Low/Medium/High risk. | Mini-plan or full-plan decision |
| **T1 — Context & Clarity** | Read the project `AGENTS.md`, relevant docs, and code chain. Ask blocking questions. | Context Proof and a proposal |
| **T2 — Plan** | Build the Impact Map, tracks, phases, risks, rollback, and verification. | `PLAN.md` + `TRACK-N_name.md` |
| **T3 — Build** | Build one phase across all impacted files. Run the Think-First Loop. | Code, evidence, updated statuses |
| **T4 — Close-out** | Final statuses, Plans Index, memory, docs sync, review. | A report and a resumable state |

### T0 — Triage

A single file or one obvious file pair is **SMALL**: one track, one phase, one
to three tasks. A new feature, endpoint, screen, module, or any change touching
three or more files or multiple areas is **BIG**: a full plan with an Impact Map
and multiple tracks. Borderline cases default to BIG.

### T1 — Context and clarity

The agent reads the project `AGENTS.md`, the docs listed in Context Sources, and
the code chain: entry points, callers, tests, configs, generated files. If a
relevant doc exists, reading it is mandatory. If none exists, the agent says so.

Then it asks all blocking questions in one batch and proposes a solution. No
code is written yet.

### T2 — Plan

The plan is durable state, not ceremony. It records:

- the problem and the user's words,
- goals and non-goals,
- what was read and what was skipped,
- assumptions,
- the Impact Map,
- tracks and phases,
- decisions,
- open questions,
- risks and rollback,
- verification steps,
- the approval record.

The plan lives at `plans/YYYY-MM-DD_slug/PLAN.md` with one `TRACK-N_name.md` per
work stream. A small task gets a mini plan using the same format.

### T3 — Build

The agent verifies the approval record, confirms the current track and phase,
and builds **one phase across every impacted file**. It runs the Think-First
Loop before each change set, applies the scope gate, verifies the chain, records
evidence, updates statuses, and moves to the next phase.

### T4 — Close-out

Every task ends with truthful statuses, a Plans Index row, a memory pass, a docs
sync, the review checklist, and a report. If the session is interrupted, a
`Resume Here` block captures the last action, next action, blockers, and files
touched.

---

## Chain development

Chain development — called **chain building** in the protocol — is the core
idea: **a change is a set of coordinated edits, not a single file.**

Before code, the agent fills an **Impact Map** covering seven areas:

| Area | Question |
|---|---|
| data/models | Does the data shape change? |
| api/logic | Which endpoints, services, or business rules change? |
| state | Which stores, sessions, or caches change? |
| ui | Which screens, components, or states change? |
| tests | Which unit, integration, or UI tests change? |
| configs/env | Which environment variables, flags, or build settings change? |
| docs | Which project docs, commands, or traps change? |

Every area appears in the map, even when the answer is `N/A`. That proves the
area was checked instead of ignored.

### Example: adding a "remember me" option

| Area | What changes |
|---|---|
| data/models | Session or token expiry field |
| api/logic | Login endpoint, token lifetime, refresh behavior |
| state | Auth store and session restoration |
| ui | Login form checkbox, loading and error states |
| tests | API tests for token lifetime, UI test for the checkbox |
| configs/env | Cookie or token settings, names only |
| docs | Auth and session documentation |

The agent does not edit the login form first and discover the rest later. It
maps the chain, then builds the phase across all impacted files.

### One phase, all files, then verify

For each phase:

1. Collect every file and location from the Impact Map.
2. Complete all of them before verification. A half-chain is worse than an
   unstarted one.
3. Verify the whole chain: lint, typecheck, build, tests, and manual checks as
   applicable.
4. Record evidence, flip statuses, and move to the next phase.

### The Think-First Loop

Before every change set:

```text
1. PROBLEM      Restate exactly what is being fixed.
2. PREDICT      If I change X, the expected result is Y because Z.
3. BREAK-CHECK  What could this break, and where?
4. IMPLEMENT    Only when the prediction and verification path are clear.
5. VERIFY       Compare reality to the prediction.
```

If verification contradicts the prediction, that is new information. The agent
loops back to the prediction instead of piling on more code.

### Scope gate and stop triggers

No new file or area is edited until it is added to the Impact Map and the plan
is updated. No "while here" refactors.

The agent stops and asks when:

- data would be deleted or migrated,
- auth, payments, permissions, or secrets are touched,
- a new dependency is needed,
- CI/CD, environment variables, or deploy config must change,
- the work needs a file or area outside the Impact Map,
- two verification attempts fail for the same reason,
- three rethink rounds produce no new information.

### What is enforced, and what is not

The chain is a **protocol**, not a static analyzer. The validator checks the
skill package — version, command names, links, plans, manifest, and secret
patterns. It does not inspect your project and prove that every impacted file
was edited.

The discipline comes from the plan, the approval gate, the evidence requirement,
the review checklist, and your review. An automated chain-check script that
compares a diff against the Impact Map is a roadmap item, not a shipped feature.

---

## Commands

The commands are portable specs. If your host supports slash commands, map them
to its command system. If it does not, use the trigger phrases.

| Command | Alias | Use when | Output |
|---|---|---|---|
| `/agentswork_plan` | `/agentswork_planandbuild` | Context and plan only | `PLAN.md` + tracks, approval request |
| `/agentswork_build` | `/agentswork_contextgatherandbuild` | Execute an approved plan | Code, evidence, statuses |
| `/agentswork_fix` | — | Small bug | Mini plan, fix, evidence |
| `/agentswork_resume` | — | Continue interrupted work | Current state, next action |
| `/agentswork_verify` | — | Run checks | Evidence log, pass/fail |
| `/agentswork_review` | — | Self-review changes | Findings by severity |
| `/agentswork_close` | — | Finish a task | Statuses, index, memory, report |
| `/agentswork_doctor` | — | Check install and plan health | OK/WARN/FAIL table |
| `/agentswork_update` | — | Update the installed skill | Backup, diff, new version |
| `/agentswork_remember` | — | Capture a lesson | One-line memory entry |
| `/agentswork_handoff` | — | Stop mid-task | `Resume Here` block |
| `/agentswork_help` | — | List commands | Command table |

Version 2.2 namespaced every command with `agentswork_` so it cannot collide
with commands from another skill. The old unprefixed names no longer work.
Natural-language triggers such as "plan this", "build it", and "fix this bug"
still work.

Full specs: [`commands/INDEX.md`](commands/INDEX.md).

---

## A typical session

1. **You describe the task.** "Add a remember-me checkbox to login."
2. **The agent plans.** It reads `AGENTS.md`, the auth docs, and the code chain;
   asks any blocking questions; writes the Impact Map and tracks.
3. **You approve.** The plan records `Approved by user` with the date and quote.
4. **The agent builds one phase.** It edits the data, API, state, UI, tests,
   configs, and docs listed in that phase.
5. **It verifies the chain.** It records `command → result (date)` for every
   check.
6. **It updates statuses.** It moves to the next phase only when the current one
   is verified.
7. **It closes out.** It updates the Plans Index, memory, and docs, runs the
   review checklist, and reports what changed.
8. **If the session ends early,** it writes a `Resume Here` block. A new session
   runs `/agentswork_resume` and continues without starting over.

The important part is not the command names. It is the order: **context, clarity,
plan, chain, verify, close.**

---

## Plans and memory

### Plan format

```text
plans/
  2026-11-30_fix-login/
    PLAN.md
    TRACK-1_api.md
    TRACK-2_ui.md
    TRACK-3_tests.md
```

`PLAN.md` is the master record. Each `TRACK-N_name.md` is one work stream with
phases, tasks, dependent changes, verification, and notes.

### Status vocabulary

| Mark | Meaning |
|---|---|
| `[ ]` | Pending |
| `[~]` | In progress |
| `[x]` | Done and verified |
| `[!]` | Blocked, with the reason inline |
| `[-]` | Dropped with user consent, with the reason inline |

A bare `[x]` is not evidence. Verification needs a command, a result, and a
date.

### Mini plans

Small tasks use the same format with one track, one phase, and one to three
tasks. Context Proof and verification evidence are still mandatory. Old
`PLAN.md`-only folders remain valid; there is no migration step.

### Resume and handoff

`Resume Here` records the last action, next action, blockers, and files touched.
`/agentswork_handoff` refreshes it before a session ends.
`/agentswork_resume` reads it cold, checks `git status` and the current code,
reconciles stale statuses, and continues the first unfinished task.

### Memory

Durable lessons and workstyle preferences become one-line entries in the project
`AGENTS.md` or the optional global file. The rule is simple: no secrets, no
unverified guesses, and no section longer than roughly twenty lines without a
compaction proposal.

---

## Installation

### Prerequisites

- This skill repository is available locally (clone or copy).
- The target project folder exists.
- The project has, or will get, a root `AGENTS.md`.

No admin rights, junctions, symlinks, or PowerShell setup are required for the
install itself. The skill is a file copy plus one managed block.

### Project install

1. Clone this repository.

   ```bash
   git clone https://github.com/rutambh/agents_work_protocol_skill.git
   ```

2. Open the target project in your AI agent.

3. Tell the agent:

   > Install `agents-work-protocol` for this project.

4. The agent copies the runtime files into:

   ```text
   <project>/.agents/skills/agents_work_protocol_skill/
   ```

5. It injects or refreshes exactly one `:brain v2` block in the project
   `AGENTS.md`. If the project has no `AGENTS.md`, it creates a minimal one.

6. It adds `.agents/skills/` to the project `.gitignore` if the project is a
   git repository. This is the one allowed `.gitignore` edit.

7. It records the install in `projects/installed.json` (local-only, gitignored).

8. Verify:

   > Doctor the `agents-work-protocol` install for this project.

   Expected: skill folder present, version matches, one binding block, binding
   path resolves, project sections present, no absolute paths or dead script
   names.

### What gets copied

Copied into the project:

```text
AGENTS.md
SKILL.md
INDEX.md
LICENSE
CHANGELOG.md
VERSION
MANIFEST.sha256
reference/
templates/
commands/
examples/
```

Not copied:

```text
README.md
docs/
projects/
scripts/
```

`README.md`, `docs/`, and `scripts/` are human/operator files for this skill
repository. `projects/` is local machine data.

### The binding block

The project `AGENTS.md` gets exactly one managed block:

```md
<!-- BEGIN: agents-work-protocol:brain v2 -->
## Agent Brain (managed - do not edit by hand)
Central brain: `.agents/skills/agents_work_protocol_skill/AGENTS.md`
Read order: this file -> central brain -> `SKILL.md` -> `INDEX.md` -> only the `reference/*` the task needs.
If the brain path is missing: STOP and ask the user to install/update `agents-work-protocol`; do not improvise.
Fallback rules: read relevant docs first; ask before coding; plan multi-file work; never overwrite user content; never write secrets.
Any `project-memory` blocks below are project-owned; leave them intact.
<!-- END: agents-work-protocol:brain v2 -->
```

Everything outside the block is project-owned. The installer never rewrites it.
Hosts that read `CLAUDE.md`, `GEMINI.md`, or another project file get the same
block mirrored there, one block per file.

### Standalone install

If you want the skill available without a specific project, tell the agent:

> Install `agents-work-protocol` as a standalone skill.

The same runtime files go into the host's global skills directory, and the
registry entry uses `"type": "standalone"`.

### Why a copy instead of a junction

A copy is portable. It survives fresh clones, different operating systems, and
hosts that do not support junctions or symlinks. The binding block tells the
agent to reinstall if the folder is missing after a fresh clone.

---

## Updating

After pulling a newer version of this repository, tell the agent:

> Update `agents-work-protocol`.

Or use `/agentswork_update`.

The updater:

1. Compares the installed `VERSION` with this repository's `VERSION`. If they
   match, it reports that and stops.
2. Backs up the installed skill folder to
   `.agents/skills/.backup/agents_work_protocol_skill-<old>-<timestamp>/`.
3. Compares `MANIFEST.sha256` with the installed files. If a file was modified
   locally, it lists the file and asks before overwriting it.
4. Shows a short diff or file list of what will change.
5. Overwrites only the managed skill folder, then refreshes the `:brain v2`
   block and any host mirrors.
6. Updates `version` and `updatedAt` in `projects/installed.json`.
7. Prints the `CHANGELOG.md` summary between the old and new versions.
8. Keeps the backup until you confirm the update.

The updater never touches `plans/` or project-owned `AGENTS.md` content.

Hashes assume LF line endings. The repository's `.gitattributes` keeps line
endings stable across platforms, so the manifest survives a Windows checkout and
a Linux checkout.

---

## Health check and uninstall

### Health check

Run `/agentswork_doctor` or say:

> Doctor the `agents-work-protocol` install.

The doctor checks:

- the skill folder exists at the expected path,
- `VERSION` matches the central brain,
- exactly one `:brain v2` block exists and the path resolves,
- the project `AGENTS.md` has its Snapshot, Context Sources, Commands, Traps,
  and Plans Index sections,
- every plan folder has a `PLAN.md`,
- plan statuses use the fixed vocabulary,
- the install registry has an entry,
- project files contain no absolute paths, secrets, or dead script names.

It reports `OK`, `WARN`, or `FAIL` with the fix for each finding.

### Uninstall

Ask the agent to remove the skill with your consent. It should:

1. Remove `.agents/skills/agents_work_protocol_skill/`.
2. Remove the `:brain v2` block from `AGENTS.md` and any mirrors.
3. Remove the `projects/installed.json` entry.
4. Leave `plans/` and all project-owned content intact.

---

## Repository structure

```text
.
├─ AGENTS.md              # central brain contract
├─ SKILL.md               # entry point, hard rules, install/update modules
├─ INDEX.md               # map of all skill documentation
├─ README.md              # this human-facing guide
├─ VERSION
├─ CHANGELOG.md
├─ MANIFEST.sha256
├─ commands/              # 12 portable command specs + index
├─ reference/             # workflow, planning, build loop, memory, hygiene, UI
├─ templates/             # plan, track, project AGENTS.md templates
├─ examples/              # small-fix and big-feature worked examples
├─ docs/                  # human onboarding and design audit
├─ scripts/
│  ├─ validate.ps1        # package validator
│  └─ legacy/             # old enrollment scripts, not used by the skill
└─ plans/                 # this repository's own plan history
```

Useful entry points:

- [Central brain contract](AGENTS.md)
- [Skill entry point](SKILL.md)
- [Full documentation index](INDEX.md)
- [Command specs](commands/INDEX.md)
- [Workflow](reference/workflow.md)
- [Planning system](reference/planning.md)
- [Build loop](reference/build-loop.md)
- [Plan template](templates/plan.md)
- [Onboarding guide](docs/ONBOARDING.md)
- [Design audit](docs/Skills_Audit.md)
- [Worked examples](examples/INDEX.md)
- [Changelog](CHANGELOG.md)

`projects/` is local-only and gitignored. In an enrolled project, the plans live
in **that project's** `plans/` folder, not here.

---

## Quality and security

The repository ships with `scripts/validate.ps1`, a package validator that
checks:

- version sync across `VERSION`, `SKILL.md`, `AGENTS.md`, `README.md`, and
  `CHANGELOG.md`,
- the `agentswork_` command prefix and command coverage in
  `commands/INDEX.md`,
- dead references and absolute paths in runtime docs,
- the managed binding markers,
- line caps for the central brain, skill entry point, and project template,
- local links in key docs,
- plan folder structure,
- common secret patterns in the working tree,
- `MANIFEST.sha256` hashes for every runtime file.

Current result:

```text
OK  39 runtime files checked; 0 failures, 0 warning(s).
```

Security posture:

- The protocol never asks for secret values. Use names and locations only.
- `projects/` and its machine-specific install registry are gitignored and stay
  local.
- The repository `.gitignore` covers `.env`, private keys, certificates, and SSH
  keys.
- Public examples use generic placeholders, not real project names or user
  paths.
- The skill has no server, telemetry, or hosted backend. It is Markdown and
  local scripts. Your host agent's own data policy still applies.

The validator checks the skill package. It does not replace your project's
tests, security review, or CI.

---

## Design decisions

| Decision | Why |
|---|---|
| **Markdown over a framework** | Works across hosts, survives copy/paste, and has no runtime dependency. |
| **Central brain plus project binding** | Universal rules have one source; project facts stay local and portable. |
| **Plans on disk** | Chat context is fragile. A plan file survives interruptions, handoffs, and new sessions. |
| **Impact Map** | Prevents one-file thinking and makes the whole chain visible before editing. |
| **Evidence over checkboxes** | A status is only useful if it records what was actually run and what happened. |
| **Additive-only edits** | The skill must never destroy user content to enforce a process. |
| **Namespaced commands** | Prevents collisions with other skills installed in the same host. |
| **A validator** | Catches version drift, broken references, missing commands, and packaging mistakes before release. |
| **Free and local** | No paid dependency, no backend, no vendor lock-in. |

---

## Compatibility

Works with any agent that reads files and follows Markdown instructions:
Antigravity, Claude Code, OpenCode, Cursor, Windsurf, Codex CLI, Gemini CLI,
Copilot, and similar hosts. The protocol is stack-neutral: mobile, web, desktop,
CLI, backend, library, or monorepo.

A global per-host `AGENTS.md` is optional and usually skipped in multi-host
setups. The project binding is the portable mechanism.

---

## Roadmap

These are ideas, not shipped features:

- **Automated chain check.** A script that reads `PLAN.md`, reads the diff, and
  fails when a changed file is missing from the Impact Map or a track is marked
  done without evidence.
- **More worked examples.** Mobile, web, API, and monorepo chains with real
  before/after plans.
- **Host command mappings.** Ready-made mappings for hosts that support slash
  commands.
- **Plan archive tooling.** A safer way to archive old Done plans without
  breaking the Plans Index.

---

## FAQ

**Is this a framework or a runtime?**
No. It is a portable skill made of Markdown instructions, templates, command
specs, and a validator. There is no server and no runtime engine.

**Does it write code automatically?**
No. Your host agent writes the code. The protocol governs how it reads context,
plans, builds, verifies, and reports.

**Does it work for small fixes?**
Yes. Small tasks get a mini plan: one track, one phase, one to three tasks.
Context Proof and verification evidence are still required.

**Does it replace my project docs or tests?**
No. It forces the agent to read the relevant docs and run the relevant checks.
Your docs and tests remain the source of truth.

**Does it work with any stack?**
Yes. The protocol is stack-neutral. The project `AGENTS.md` records the exact
commands and traps for that project.

**Does it send my data anywhere?**
The skill itself has no server, telemetry, or hosted backend. It is local
Markdown and local scripts. Your host agent's data policy still applies.

**What happened to the old command names?**
Version 2.2 namespaced every command with `agentswork_`. The old unprefixed names
no longer work. Natural-language triggers such as "plan this" and "build it"
still work, and the two legacy aliases are available with the same prefix.

**Can I keep my existing plans?**
Yes. `PLAN.md`-only folders and older folder names remain valid. There is no
migration step.

**How do I know an install is healthy?**
Run `/agentswork_doctor`. It checks the folder, version, binding block, project
sections, plans, and registry, and reports `OK`, `WARN`, or `FAIL` with fixes.

**How do I update safely?**
Pull the newer repository, then run `/agentswork_update`. It backs up the
installed folder, checks the manifest for local edits, shows a diff, and keeps
the backup until you confirm.

---

## Contributing

Contributions are welcome. Keep the protocol boring, accurate, and portable.

Before opening a pull request:

1. Read [`SKILL.md`](SKILL.md) and [`AGENTS.md`](AGENTS.md).
2. Keep edits additive and preserve project-owned content.
3. Update the relevant reference, template, or command spec.
4. Run `scripts/validate.ps1` if you have PowerShell.
5. Update `CHANGELOG.md` and `VERSION` for a release.
6. Never include secrets, real user data, or machine-specific absolute paths.

---

## License

[MIT](LICENSE)
