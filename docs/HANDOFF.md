# Current handoff

## Resume this project

Use this sequence before making changes:

1. Read `AGENTS.md`, `PROJECT.md`, `docs/PROJECT_STATE.md`, `docs/TASKS.md`, this file, and the latest `docs/COORDINATION.md` entries.
2. Verify `git status --short --branch`, `git log -1 --oneline --decorate`, and `git remote -v`. Do not assume the working tree, branch, or running app is unchanged.
3. Check whether Hermes or Claude has claimed the active task. Confirm file ownership before editing shared files.
4. Continue only the active task recorded in `docs/PROJECT_STATE.md`. Do not reopen settled scope or trust undocumented claims from chat.
5. At the end of a work session, record tests and outputs, update state, append a coordination note, and replace this handoff's current section.

## Active handoff — 2026-12-08

- **Repo:** `bozoinc/herdr-everyday-layout`
- **Branch:** `docs/project-continuity`, based on `54e3173`.
- **Active task:** T-000, create and peer-review continuity docs.
- **Owner:** Claude.
- **Peer:** Hermes review requested in the live Herdr terminal; response pending.
- **Local publication state:** No commit or push from this session. Keep it that way unless the user explicitly authorizes publication.
- **Known project status:** See `docs/PROJECT_STATE.md`; the local layout is active, but major requirements remain open.
- **Exact next action:** Finish the six continuity files, ask Hermes to review the same branch without editing it, reconcile review comments, then mark T-000 complete only after the resume dry run.

## Handoff template

Copy and fill this section at each handoff; keep the newest section above older handoffs if previous records are retained here.

```text
Date:
Agent / task ID:
Branch and base commit:
Working tree state:
Files changed:
Checks run and exact result:
Peer review state and link/log entry:
Blockers or decisions needed:
Exact next action:
```
