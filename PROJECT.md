# Herdr Everyday Layout — Project Charter

## Identity

- **Canonical project:** `herdr-everyday-layout`
- **Repository:** <https://github.com/bozoinc/herdr-everyday-layout>
- **Product:** A reusable Herdr app layout and companion mods for everyday work across unrelated repositories, spaces, and workspaces.
- **Status:** In progress. A local `everyday` layout is active, but that is not evidence that the published repository meets the requirements below.

Do not use another project name or infer this project from unrelated chat history. This file and `docs/PROJECT_STATE.md` are the durable scope and status records.

## Goal

Deliver a production-ready, installable Herdr app layout that remains useful when the active project, repository path, machine, agent, or session changes. A fresh user should be able to install it safely, understand its capabilities, and continue using it without relying on Bozo's local environment or on a previous conversation.

## In scope

1. **Complete workspace layout:** Spaces, Agents, Catalog, Settings access, tabs, status bar, sensible keybindings, and a coherent theme.
2. **Functional workspace operations:** Space and agent management; Git and worktree context; task/kanban management; and optional MCP bridge integration.
3. **Project-neutral operation:** Resolve the active workspace and machine from Herdr's live model. Do not assume a developer-specific absolute path, a specific repository, a specific agent name, or a fixed checkout directory.
4. **Security:** No real credentials, personal paths, private endpoints, or confidential workspace/agent details in tracked files. Keep credentials in the service that owns them; provide placeholders and clear setup instructions only.
5. **Distribution:** Safe install and uninstall/upgrade behavior, CI on the actual default branch, reproducible releases, and a valid Herdr gallery recipe and preview.
6. **Session continuity:** Any agent can resume from the tracked project files, verify the current state, coordinate with its peer, and continue the next recorded task without reconstructing intent from chat.

## Constraints

- Use Herdr's documented app/mod APIs and the version the project explicitly supports. Verify version-specific commands and API shapes against the installed Herdr app and current official docs; do not copy old TUI version numbers into app requirements.
- A mod is trusted code, not sandboxed. Every subprocess, network call, file access, or write needs a documented purpose and review.
- Optional integrations must fail clearly and safely when not configured or offline. The layout itself must remain useful without an MCP server.
- Task data should be scoped to a Herdr space/workspace rather than an absolute repository path. **Storage behavior is a pending design decision**; see `docs/TASKS.md`.
- Changes to the user's active Herdr app, GitHub publication, releases, or credentials are outside routine local validation and require explicit user authorization.

## Acceptance criteria

Mark a criterion complete only with evidence recorded in `docs/PROJECT_STATE.md` or a linked test/workflow.

| ID | Requirement | Evidence required |
|---|---|---|
| A1 | Layout provides Spaces, Agents, Catalog, Settings access, tabs, status bar, keybindings, and a theme. | Valid layout; verified controls in a running supported Herdr app; no layout/mod errors. |
| A2 | Space and agent operations work with native Herdr commands and current data. | Test create/select/rename/close flows where safe; test agent focus and lifecycle states; confirm no assumed machine or repo. |
| A3 | Git and worktree information follows the selected space and remote machine. | Test clean/dirty/non-Git folders, branches, worktrees, and a remote space; all operations target the selected workspace. |
| A4 | Task/kanban operations are genuinely functional. | Create, view, move, and complete tasks; state persists at the declared scope; empty/error/loading states are usable. |
| A5 | MCP integration is optional, configurable, and credential-safe. | Test configured, missing, unreachable, timeout, and unauthorized bridge cases; no key in client-side files or logs. |
| A6 | Layout works across arbitrary project paths and supported machines. | Search tracked files for personal paths/names; exercise at least two unrelated workspace paths and supported local/remote contexts. |
| A7 | Install and update do not silently overwrite user files or alter the active app during tests. | Automated temporary-home install, conflict, rerun/idempotence, and rollback tests; supported config roots documented. |
| A8 | CI validates the actual deliverables on the default branch and release artifacts are usable. | Required checks pass on pull request/push; release workflow produces an inspectable archive with correct version and contents. |
| A9 | Gallery listing is complete and truthful. | `herdr-layout` topic, `RECIPE.md` in official format, real `preview.png`, files/mods packaged, feed listing verified. |
| A10 | A fresh session can resume without drift. | A new Hermes or Claude session follows `AGENTS.md`, identifies the same next task and acceptance criteria, and records its handoff. |

## Definition of done

The project is done only when A1–A10 have evidence, no blocking task remains in `docs/TASKS.md`, the peer review is recorded, and the user has approved any final GitHub push/release/gallery-facing action. Do not equate “CI green,” “gallery indexed,” “installed locally,” or “layout active” with project completion.

## Change control

A request to change product scope must be recorded here and in `docs/COORDINATION.md` before implementation. Preserve the existing requirements unless the user explicitly changes them. Update README claims only after the corresponding behavior is implemented and verified.
