# Project task ledger

This ledger is the implementation queue. `PROJECT.md` defines the acceptance bar; `docs/PROJECT_STATE.md` names the single active task. Do not mark a task done without recording its evidence there.

**Status values:** `open`, `active`, `blocked`, `review`, `done`.

| ID | Priority | Task | Status | Dependencies | Completion evidence |
|---|---:|---|---|---|---|
| T-000 | P0 | Add and peer-review the restart-safe project charter, task ledger, state record, handoff, and coordination protocol. | active | — | Hermes review recorded; all documents agree; fresh-resume dry run identifies the same next task. |
| T-001 | P0 | Remove personal configuration details and audit portability/security claims. | open | T-000 | No personal absolute paths, private names, or real credentials in tracked files; scanner and manual review pass; docs describe optional integrations generically. |
| T-002 | P0 | Fix the catalog and sidebar actions and package every non-shipped dependency. | open | T-000 | Catalog actions use valid Herdr commands, work independently of any developer's home-directory layout, and degrade gracefully when optional catalog assets are absent. |
| T-003 | P1 | Agree and implement task/kanban and MCP integration behavior. | open | T-000 | Data scope and bridge contract recorded as decisions; task lifecycle works; MCP is optional/configurable and tested with absent and failing endpoints. |
| T-004 | P1 | Make Git/worktree claims match the actual layout and behavior. | open | T-000 | Either implement a visible worktree panel or accurately document menu-only operations; verify Git follows selected spaces and machines. |
| T-005 | P1 | Make installer safe, portable, and testable. | open | T-001, T-002 | Honors documented config roots; never silently replaces existing layout/mod files; supports dry-run/help; clean, conflict, rerun, and rollback tests pass in a disposable app home. |
| T-006 | P1 | Repair CI and release automation. | open | T-001–T-005 | Triggers on the real default branch; validates JSON, mods, safety, and installer fixtures; release artifact builds and is attached with correct version. |
| T-007 | P1 | Complete gallery submission materials and verify the listing. | open | T-001–T-006 | Official-format `RECIPE.md`, truthful `README.md`, real `preview.png`, gallery topic/feed entry, and supported Herdr app version documented. |
| T-008 | P1 | Run the production acceptance pass and cross-session resume test. | open | T-001–T-007 | A1–A10 evidence is recorded; peer review is closed; remaining limitations are disclosed; user approves publication. |

## Task execution contract

Every task owner records before editing: task ID, proposed files, design choices, risks, and exact acceptance checks. For architecture, data persistence, security, installer, or release work, obtain and log peer review before implementation. If the peer is unavailable, keep the task `review`/`blocked` and do not represent the change as agreed. Routine independent checks can proceed if their scope does not conflict.

A task may split into subtasks, but keep the parent ID and acceptance criteria. If scope changes, amend `PROJECT.md` first with the user's direction, then update this ledger.
