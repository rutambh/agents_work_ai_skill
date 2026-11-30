# Commands — portable specs

These are portable command specs, not host-specific command files. Hosts with
slash commands can map them to their command system; other hosts can use the
trigger phrases in each file. Every command starts by reading the project
`AGENTS.md`, the relevant MD docs, and the code chain.

All commands use the `agentswork_` namespace so they do not collide with other
skills. Old unprefixed names are removed; the legacy aliases now use the same
prefix.

| Command | Alias | Use when | Output |
|---|---|---|---|
| `/agentswork_plan` | `/agentswork_planandbuild` | Context + plan only | `PLAN.md` + tracks, approval request |
| `/agentswork_build` | `/agentswork_contextgatherandbuild` | Execute an approved plan | Code, evidence, statuses |
| `/agentswork_fix` | — | Small bug | Mini plan + fix + evidence |
| `/agentswork_resume` | — | Continue interrupted work | Current state, next action |
| `/agentswork_verify` | — | Run checks | Evidence log, pass/fail |
| `/agentswork_review` | — | Self-review changes | Findings by severity |
| `/agentswork_close` | — | Finish a task | Statuses, index, memory, report |
| `/agentswork_doctor` | — | Check install/plan health | OK/WARN/FAIL table |
| `/agentswork_update` | — | Update installed skill | Backup, diff, new version |
| `/agentswork_remember` | — | Capture a lesson | One-line memory entry |
| `/agentswork_handoff` | — | Stop mid-task | Resume Here block |
| `/agentswork_help` | — | List commands | Command table |

## Common Rules

- Plan format: `plans/YYYY-MM-DD_slug/PLAN.md` + `TRACK-N_name.md`.
- Statuses: `[ ] [~] [x] [!] [-]`.
- Context Proof is mandatory: docs read, docs skipped + why, code chain scanned.
- Approval is recorded before build.
- Verification needs evidence: command + result + date.
- Stop triggers apply to every command: destructive data/auth/payments, new
  dependency, CI/secrets, scope creep, two failed verification attempts, three
  no-new-info rounds.
