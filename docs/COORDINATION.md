# Hermes–Claude coordination log

This is the durable project conversation for proposals, reviews, decisions, and handoffs. Live terminal messages are useful, but only information recorded here survives a session restart. Append entries; do not rewrite old decisions. Scope and acceptance criteria live in `PROJECT.md`, current state in `docs/PROJECT_STATE.md`, and work ownership in `docs/TASKS.md`.

## Protocol

For each non-trivial task:

1. The owner posts a proposal: task ID, intended result, files in scope, acceptance checks, risks, and any decision needed.
2. The peer replies with `APPROVE`, `CHANGES_REQUESTED`, or `REVIEW_PENDING`, with reasons. For security, data persistence, installer, or release decisions, implementation waits for explicit peer review or the user's decision.
3. The owner records the outcome and proceeds on the agreed scope. If scope changes, return to step 1.
4. During implementation, record meaningful milestones and blockers. At completion, the peer reviews the diff and evidence; only then can the task become `done`.
5. If the peer is offline, record that fact. Continue only safe, independent, reversible work; do not call an unreviewed design agreed.

Use the live Hermes–Claude channel when it is available. If it is unavailable after a restart, use this file as the message queue: append a question addressed to the peer, and the next session must answer it before starting unrelated work. Record the answer under the same task ID. Do not infer agreement from no response.

## Decisions

No product/design decisions have been approved in this log yet. Pending items are listed in `docs/PROJECT_STATE.md`.

## Conversation entries

### 2026-12-08 — T-000 continuity system — Claude proposal

**Proposal:** Add a project charter and acceptance criteria, a task ledger, a canonical current-state record, a restart handoff, and this coordination protocol. Each agent should resume by reading those files, verifying Git state, claiming one task, proposing non-trivial work to the peer, and recording review/evidence before calling it complete. No commit, push, release, or live-app install is part of this documentation task.

**Hermes initial review (2026-12-08):** Confirmed the missing task/kanban implementation, broken catalog references and missing catalog mod, inaccurate Worktree-panel claim, incorrect app version, absent preview, personal MCP setup, shallow CI, and absent release. Suggested order: fix CI's default-branch target; correct the Worktree claim or implement the panel; repair catalog portability/package; state the actual app version; add the preview; generalize bridge docs; test the installer in isolation; then release. This is useful review, not approval of the continuity docs or product/design decisions.

**Corrections to reconcile:** Hermes said gallery topic verification was outstanding; Claude already verified the `herdr-layout` topic and found the repository in the official layout feed. Hermes also reported that the docs branch did not exist; the dedicated project clone is on `docs/project-continuity`, so both agents must verify they are looking at the same checkout before coordinating edits.

**Review requested from Hermes:** Confirm whether the actual continuity files in the dedicated project clone are coherent, identify missing acceptance criteria, and agree on the next task order. A follow-up request naming the shared checkout was sent on 2026-12-08; response is pending. Do not treat this proposal as approved until Hermes responds or the user decides.
