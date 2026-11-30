# /agentswork_help

**Purpose:** Show the available commands and trigger phrases.

**Use when:** The user asks "what can you do", "commands", or "help".

**Steps:**

1. Read `commands/INDEX.md`.
2. Show the table below, grouped by planning, building, finishing, and
   maintenance.
3. Point the user to the matching `commands/agentswork_<name>.md` spec for details.

All commands are prefixed with `agentswork_` so they do not collide with other
skills installed in the same host.

**Output:**

| Command | Trigger phrases | Result |
|---|---|---|
| `/agentswork_plan` (alias `/agentswork_planandbuild`) | "plan this", "design this" | Plan only, no code |
| `/agentswork_build` (alias `/agentswork_contextgatherandbuild`) | "build it", "go ahead" | Execute approved plan |
| `/agentswork_fix` | "fix this bug" | Mini plan + fix |
| `/agentswork_resume` | "continue", "where were we" | Resume from plan |
| `/agentswork_verify` | "verify", "test it" | Run checks + evidence |
| `/agentswork_review` | "review this" | Self-review findings |
| `/agentswork_close` | "close it", "wrap up" | Statuses, index, memory |
| `/agentswork_doctor` | "health check", "is it installed" | Install/plan health |
| `/agentswork_update` | "update the skill" | Safe update |
| `/agentswork_remember` | "remember this" | One-line memory |
| `/agentswork_handoff` | "stop here", "handoff" | Resume Here block |
| `/agentswork_help` | "help", "commands" | This table |

**Stop if:** A command spec is missing from `commands/INDEX.md`; report the gap
instead of inventing a command.
