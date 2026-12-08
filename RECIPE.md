# Everyday Layout for Herdr App

A production-ready Herdr app layout for everyday development across any project, repo, or workspace.

## Features

- **Complete sidebar**: Spaces, Agents, Catalog (awesome-herdr 592 tools), Settings
- **Status bar**: Workspace status with machine, branch, agent count, needs-attention count
- **Right panel**: Files, Changes, Worktree (git worktrees) - visible by default
- **Pane gaps**: Configurable (default 8px)
- **Space marks**: Letter-based (default)
- **Agent helpers**: Folded by default for cleaner view
- **Works everywhere**: No hardcoded paths, adapts to any workspace

## Quick Install

```bash
# Clone and run installer
git clone https://github.com/bozoinc/herdr-everyday-layout.git
cd herdr-everyday-layout
./scripts/install.sh
```

Or use the Herdr app's built-in gallery installer (when published).

## Manual Install

```bash
# 1. Copy layout
cp layouts/everyday.json ~/.config/herdr-app/layouts/everyday.json

# 2. Copy mods (companion mods included)
cp -r mods/* ~/.config/herdr-app/mods/

# 3. Restart Herdr app
herdr-app
# Then: Settings → Layout → everyday
```

## Requirements

- Herdr app v0.9.5+
- Built-in mods: `sheet-side`, `sheet-tabs`, `sheet-pane`, `files`, `changes`, `worktree`, `workspace-status`
- Optional: `awesome-herdr-catalog` mod for catalog section (included in `mods/`)

## Configuration

The layout uses Herdr's built-in options. Customize via Settings (gear icon in sidebar footer):
- Pane gaps: Off / 4 / 8 / 12
- Sidebar button: Fold to rail / Hide
- Space marks: Color / Letter
- Helpers: Show / Folded

## Mods Included

| Mod | Purpose |
|-----|---------|
| `sheet-side` (extended) | Sidebar with Spaces, Agents, **Catalog**, Settings |
| `sheet-tabs` | Tab bar with space/tab management |
| `sheet-pane` | Pane header with agent status |
| `files` | File explorer (bare mode) |
| `changes` | Git changes panel (bare mode) |
| `worktree` | Git worktree panel (bare mode) |
| `workspace-status` | Bottom status bar |

## Catalog Section

The **Catalog** sidebar section (between Agents and Settings) provides:
- Open Machine-Readable Catalog (592 entries) → popup with searchable list
- Search Catalog Online → https://yigitkonur.github.io/awesome-herdr/
- Open Local catalog/index.json → local JSON file

Requires the `awesome-herdr` repo cloned to `~/awesome-herdr` (handled by installer).

## OpenClaw Bridge (Optional)

For AI agent orchestration via MCP:
- Bridge server: `http://127.0.0.1:8765/mcp`
- Tools: `call_openclaw`, `delegate_to_servant`
- Credentials: Environment variables only (never in layout)

See `docs/opencaw-bridge.md` for setup.

## Security

- No API keys, tokens, or secrets in this repo
- All credentials via environment variables
- `.env.example` template provided
- Gitignored: `*.env`, `*.key`, `*.pem`, `secrets/`

## License

MIT - See LICENSE file.

## Gallery Submission

This layout follows the Herdr gallery recipe format:
- Public repo with `herdr-layout` topic
- `RECIPE.md` (this file)
- `preview.png` (1280x720)
- Layout + required mods in repo
- Install script that never overwrites existing files