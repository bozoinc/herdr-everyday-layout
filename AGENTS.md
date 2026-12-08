# Agent instructions for this repository

This file is binding project guidance for every coding agent, including Hermes and Claude. It points to the durable project record; chat history is not the source of truth.

## Resume protocol

Before doing project work, read these files in order:

1. `PROJECT.md` — scope, constraints, and acceptance criteria.
2. `docs/PROJECT_STATE.md` — verified state, active task, and blockers.
3. `docs/TASKS.md` — task IDs, owners, dependencies, and completion criteria.
4. `docs/HANDOFF.md` — latest session handoff and the exact next action.
5. The latest entries in `docs/COORDINATION.md` — proposals, peer review, and decisions.

Then verify the repository yourself:

```sh
git status --short --branch
git log -1 --oneline --decorate
git remote -v
```

Do not infer that work is complete from a prior chat, a README claim, a green manual CI run, or an active local layout. Treat only recorded evidence and repeatable checks as proof. If the files disagree, stop and reconcile them before implementation.

## Collaboration protocol

- Every non-trivial change must map to an open `T-###` task. Claim one task at a time in `docs/PROJECT_STATE.md` before editing; state the owner, files in scope, and acceptance checks.
- Before architecture, persistence, security, installer, or release changes, record a short proposal in `docs/COORDINATION.md` and request review from the other agent. Record the reply or explicitly record that review is pending/unavailable. Do not describe silence as approval.
- Keep one owner per task and coordinate file ownership before parallel edits. Never silently overwrite the other agent's uncommitted changes.
- During work, update `docs/PROJECT_STATE.md` when the active task, blocker, or verification result changes. Add a dated entry to `docs/COORDINATION.md` for meaningful decisions, review comments, and handoffs. `docs/HANDOFF.md` is the current resume packet; replace its current section at handoff and retain the previous handoff in the coordination log.
- Use the live Hermes–Claude channel when available, but record decisions and next actions in this repository so a restart does not lose them.

## Safety and publication

- Never add API keys, tokens, private endpoints, machine-specific absolute paths, private workspace names, or personal agent names. Keep secrets in the external service's local environment; checked-in examples contain placeholders only.
- Treat Herdr mods as trusted executable code. Disclose and review every network request, subprocess (`exec`/`hc`), file read/write, and destructive action.
- Test installers only against a disposable `HERDR_APP_HOME`; never overwrite or restart the user's active Herdr app as a test.
- Do not commit, push, publish a release, change GitHub metadata, or install to the live app unless the user explicitly authorizes that outward-facing action. Work on a named branch and report the exact verification performed.
- A task is complete only when its acceptance checks pass and the evidence is recorded. If an app-only check requires the user's live environment, mark it `needs manual verification`, not `done`.
