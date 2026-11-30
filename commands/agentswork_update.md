# /agentswork_update

**Purpose:** Update an installed skill safely, without losing local changes or
project content.

**Use when:** The repo has a newer `VERSION`, or the user says "update the skill".

**Steps:**

1. Compare the target's `VERSION` with the repo `VERSION`. Same → report and stop.
2. Back up the target skill folder to
   `.agents/skills/.backup/agents_work_protocol_skill-<old>-<timestamp>/`.
3. Compare `MANIFEST.sha256` with the installed files. List locally modified
   files and ask before overwriting them.
4. Show a short diff/file list of what will change.
5. Overwrite only the managed skill folder. Refresh the `:brain v2` block and any
   host mirrors.
6. Update `version` and `updatedAt` in `projects/installed.json`.
7. Print the `CHANGELOG.md` summary between the old and new versions.
8. Keep the backup until the user confirms.

**Output:** Update summary, changed files, backup path.

**Stop if:** Local edits are detected without consent; the target is missing;
versions are equal.
