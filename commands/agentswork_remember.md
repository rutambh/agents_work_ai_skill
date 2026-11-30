# /agentswork_remember

**Purpose:** Capture a durable lesson or workstyle preference as one line.

**Use when:** The user says "remember this", "note that", or a correction should
change future behavior.

**Steps:**

1. Convert the statement to one line:
   - Lesson: `[area] symptom/context → root cause → fix`
   - Workstyle: `prefers ...`, `wants ...`
2. Choose the location per `reference/memory.md`:
   - Repo-specific → project `AGENTS.md` Lessons.
   - How the user works on this repo → project `AGENTS.md` User Workstyle.
   - Cross-project → optional global file, else project.
   - Durable architecture decision → project docs/decisions.md.
3. Respect caps (~20 lines/section). Overflow → propose compaction, do not
   silently delete.
4. Never store secrets, tokens, passwords, or real user data.

**Output:** The added line and its location.

**Stop if:** The statement contains a secret or an unverified guess.
