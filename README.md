# Entangle Layout for Herdr App

A production-ready Herdr app layout based on the **Entangle** quantum-inspired engineering platform — a conceptual fusion of agentic compute, git truth, and fleet orchestration.

![Preview](preview.png)

## Features

- **Sidebar (240px)**: Spaces · Fleet (agents/qubits) · Core (settings/daemon)
- **Header bar**: Tab navigation (spaces, tabs) + space switcher
- **Main pane**: Terminals with pane headers (agent status, working dir)
- **Observatory panel (320px)**: Changes → Files → Worktree (stack, Changes active by default)
- **Status bar**: Core online, branch, ↑ahead/↓behind, staged, interference, qubits, phase, UTC clock
- **Configurable**: Pane gaps (8), sidebar (rail), space marks (color), helpers (folded)
- **Works everywhere**: No hardcoded paths, adapts to any workspace

## Quick Start

```bash
# 1. Clone
git clone https://github.com/bozoinc/herdr-everyday-layout.git
cd herdr-everyday-layout

# 2. Install
./scripts/install.sh

# 3. Restart Herdr app and select "entangle" layout
pkill -f herdr-app && herdr-app &
# Settings (gear icon) → Layout → entangle
```

## Requirements

- Herdr app v0.1.20+
- Built-in mods: `sheet-side`, `sheet-tabs`, `sheet-pane`, `files`, `changes`, `worktree`, `workspace-status`

## Layout Structure

```
┌─────────────────────────────────────────────────────────────────────┐
│ Header Bar (tabs, space switcher, ⌘K palette trigger)              │
├──────────────────┬────────────────────────────────────┬────────────┤
│ Sidebar (240px)  │ Main Pane (terminals)              │ Observatory │
├──────────────────┤                                    │ (320px)     │
│ Spaces           │  ┌──────────────────────────────┐  │ Changes     │
│   • entangle     │  │ Terminal 1  │ Terminal 2    │  │ Files       │
│   • git-bridge   │  │ (agent:     │ (agent:       │  │ Worktree    │
│   • entangle-core│  │  NOETHER)   │  LOVELACE)    │  │             │
├──────────────────┤  └──────────────────────────────┘  ├─────────────┤
│ Fleet (qubits)   │  Pane headers show agent, path,   │ Stack tabs  │
│   NOETHER ●72%   │  git status, coherence           │ at bottom   │
│   LOVELACE ○41%  │                                    │             │
│   BOHR   ●34%    │                                    │             │
│   PAULI  ○47%    │                                    │             │
├──────────────────┤                                    │             │
│ Core             │                                    │             │
│   daemon ●online │                                    │             │
│   machine: local │                                    │             │
└──────────────────┴────────────────────────────────────┴─────────────┘
                              Status Bar: ●core online · main ↑0 ↓0 · 0 staged · 0 interference · 4 qubits · phase-locked · 14:32Z
```

## Configuration

Customize via Settings (gear icon in Core rail):
| Option | Default | Choices |
|--------|---------|---------|
| Pane gaps | 8 | Off / 4 / 8 / 12 |
| Sidebar button | Fold to rail | Fold to rail / Hide |
| Space marks | Color | Color / Letter |
| Helpers | Folded | Show / Folded |

## Keyboard Shortcuts (Herdr defaults)

| Key | Action |
|-----|--------|
| `⌘K` / `Ctrl+K` | Command palette (if mod installed) |
| `g` + `l/s/f/m/c` | Quick tab switch (Lattice/Superposition/Forge/Fleet/Core) |
| `Escape` | Close drawer/overlay |
| `z` | Toggle zen mode (hides Observatory) |

## Design Inspiration

This layout mirrors the **Entangle** web platform's workspace:
- **Spaces rail** ← Spaces sidebar (projects/repos)
- **Fleet rail** ← Qubits/Fleet sidebar (agents with status, progress)
- **Core rail** ← Core daemon status, machine, walkthrough links
- **Observatory** ← Right panel (Changes/Files/Worktree stack)
- **Tabs** ← Lattice, Superposition, Forge, Fleet, Core
- **Status bar** ← Coherence, entropy, fidelity metrics

## Security

- **No API keys, tokens, or secrets in this repo**
- All credentials via environment variables (see `.env.example`)
- `.gitignore` excludes `.env`, `*.key`, `*.pem`, `secrets/`

## License

MIT - See [LICENSE](LICENSE)

## Credits

- Built on [Herdr](https://herdr.dev/) by the Herdr team
- Inspired by [Entangle](https://github.com/entangle-platform) quantum workbench concept
- Lineage: OpenCode (Rune) · Mergeon · Herdr