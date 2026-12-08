# Project state — canonical resume record

> Update this file whenever ownership, task status, blockers, verification, or the next action changes. Keep claims tied to evidence; chat summaries are not evidence.

## Snapshot

- **Last checked:** 2026-12-08
- **Repository:** `bozoinc/herdr-everyday-layout` (public; GitHub default branch `master`; topic `herdr-layout` is set)
- **Working branch:** `docs/project-continuity`, based on parent commit `54e3173` (`ci: add workflow_dispatch trigger`).
- **Remote changes:** None made by this work. No commit or push has been made.
- **Local changes:** Continuity documents are being added on this branch; check `git status` for the exact state.
- **Local app:** At the time checked, `herdr-app status` showed layout `everyday` and no reported errors. This verifies only that the local layout loaded, not the acceptance criteria.
- **Gallery:** The official layout feed generated at `2026-12-08T14:00:15Z` contained this repository at the root layout path. The feed entry does not prove that the packaged preview/recipe or behavior is complete.
- **CI:** Run `48067720052` succeeded via `workflow_dispatch`. It was not a push/PR run on the default branch. Workflow triggers currently name `main`, while the repository default is `master`.
- **Releases:** No published GitHub release was present at the time checked.

## Verified implementation gaps

1. The tracked tree contains one custom mod (`mods/sheet-side`) and no task/kanban mod, no bundled MCP bridge, and no bundled `awesome-herdr-catalog` mod. The sidebar invokes that missing catalog mod. `docs/opencaw-bridge.md` is a setup note for a separate local service, not a bundled bridge.
2. `mods/sheet-side/main.js` passes unsupported options to `mod.open`, calls `shell.open` (not a command in the current app), and hardcodes a developer-specific absolute path to the catalog file.
3. The layout's right-panel stack contains Files and Changes; the README/recipe also claim a visible Worktree panel. Worktree actions may exist in a space menu, but that does not make it a panel.
4. `README.md` and `RECIPE.md` claim Herdr app `v0.9.5+`. The installed desktop app reports `herdr-app 0.1.20`; choose and document the supported minimum based on the APIs the layout uses.
5. GitHub tree did not contain `preview.png`; the recipe did not contain the required preview image/spec structure.
6. `scripts/install.sh` backs up then overwrites `layouts/everyday.json`, ignores `--help`, uses a fixed catalog directory, and passes a layout file to `herdr-app check` (which expects a mod folder). It also recommends killing/restarting the user's app.
7. `.github/workflows/ci.yml` targets `main` instead of `master`, its install check is only a best-effort `--help` invocation, and the release asset path uses a shell variable in action configuration where it will not expand.
8. `docs/opencaw-bridge.md` includes a developer-specific checkout path, private agent names, and machine-specific setup instructions. `.env.example` values checked were placeholders, but the full security audit is still pending; the current CI scan is heuristic and excludes Markdown.

## Active task

- **ID:** T-000 — continuity system.
- **Owner:** Claude (documentation branch).
- **Peer reviewer:** Hermes; review request sent in the live Herdr session. Await its response and record it in `docs/COORDINATION.md`.
- **Scope:** `AGENTS.md`, `PROJECT.md`, `docs/TASKS.md`, `docs/PROJECT_STATE.md`, `docs/HANDOFF.md`, `docs/COORDINATION.md`.
- **Acceptance:** The six files agree; Hermes reviews them; a fresh-resume dry run yields the same active task and next action. Do not publish.

## Next action after T-000

Start **T-001**: scan all tracked files for personal paths/names and real secrets; remove or generalize personal bridge instructions; correct security/privacy claims. Then update this state file with exact scan commands/results and proceed to T-002.

## Decisions still needed

- Task/kanban persistence scope: proposed default is private, per-space Herdr app state keyed by machine + space identity, with no writes into arbitrary repositories unless explicitly requested.
- MCP scope: decide whether the first supported bridge is the existing OpenClaw adapter only, or a documented generic configurable MCP endpoint plus an OpenClaw example. In either case, credentials must remain outside the layout/mod repository.
- Worktree UI: choose a visible panel or truthful menu-only documentation after checking current Herdr app capabilities.
- Supported Herdr app releases and operating systems: verify from current official docs and state the tested matrix.

## Update rule

For each session handoff, replace/update this snapshot with: date, branch and commit, dirty files, active task/owner, completed checks with output or URLs, blockers, peer-review state, and one exact next action. Never write `done` without evidence.
