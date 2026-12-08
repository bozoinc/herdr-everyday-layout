# Entangle Layout for Herdr App

A production-ready Herdr app layout based on the **Entangle** quantum-inspired engineering platform — a conceptual fusion of agentic compute, git truth, and fleet orchestration.

## Features

- **Sidebar (240px)**: Spaces · Fleet (agents/qubits) · Core (settings/daemon)
- **Header bar**: Tab navigation + space switcher
- **Main pane**: Terminals with pane headers (agent status, working dir, git state)
- **Observatory panel (320px)**: Changes → Files → Worktree (stack, Changes active by default)
- **Status bar**: Core online, branch, ↑ahead/↓behind, staged, interference, qubits, phase, UTC clock
- **Pane gaps**: Configurable (default 8px)
- **Space marks**: Color-based (default)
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
cp layouts/entangle.json ~/.config/herdr-app/layouts/entangle.json

# 2. Copy mods (companion mods included)
cp -r mods/* ~/.config/herdr-app/mods/

# 3. Restart Herdr app
herdr-app
# Then: Settings → Layout → entangle
```

## Requirements

- Herdr app v0.1.20+
- Built-in mods: `sheet-side`, `sheet-tabs`, `sheet-pane`, `files`, `changes`, `worktree`, `workspace-status`

## Configuration

The layout uses Herdr's built-in options. Customize via Settings (gear icon in Core rail):
- Pane gaps: Off / 4 / 8 / 12
- Sidebar button: Fold to rail / Hide
- Space marks: Color / Letter
- Helpers: Show / Folded

## Mods Included

| Mod | Purpose |
|-----|---------|
| `sheet-side` (extended) | Sidebar with Spaces, Fleet (agents), Core (settings) |
| `sheet-tabs` | Tab bar with space/tab management |
| `sheet-pane` | Pane header with agent status |
| `files` | File explorer (bare mode) |
| `changes` | Git changes panel (bare mode) |
| `worktree` | Git worktree panel (bare mode) |
| `workspace-status` | Bottom status bar |

## Sidebar Sections

The sidebar has three rails (top to bottom):
1. **Spaces** — Project/repo spaces with branch, sync status, coherence
2. **Fleet** — Agents (qubits) with callsign, status, task, progress
3. **Core** — Daemon status, machine, walkthrough/architecture links

## Observatory Panel

Right panel (320px, resizable) with stack tabs:
- **Changes** (default) — Git changes with stage/unstage/resolve/discard
- **Files** — File explorer
- **Worktree** — Git worktree management

## Status Bar

Shows: core daemon status, current branch, ahead/behind, staged count, interference (conflicts), active qubits, phase state, UTC clock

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