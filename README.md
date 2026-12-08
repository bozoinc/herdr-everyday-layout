# Herdr Everyday Layout

A production-ready Herdr app layout for everyday development across any project, repo, or workspace.

![Preview](preview.png)

## Features

- **Complete Sidebar**: Spaces, Agents, Catalog (awesome-herdr 592 tools), Settings
- **Status Bar**: Machine, branch, agent count, needs-attention count
- **Right Panel**: Files, Changes, Worktree (git worktrees) - visible by default
- **Configurable**: Pane gaps, sidebar behavior, space marks, agent helpers
- **Works Everywhere**: No hardcoded paths, adapts to any workspace
- **Secure**: No secrets in repo, all credentials via environment variables

## Quick Start

```bash
# 1. Clone
git clone https://github.com/bozoinc/herdr-everyday-layout.git
cd herdr-everyday-layout

# 2. Install
./scripts/install.sh

# 3. Restart Herdr app and select "everyday" layout
pkill -f herdr-app && herdr-app &
# Settings (gear icon) → Layout → everyday
```

## Requirements

- Herdr app v0.9.5+
- Built-in mods: `sheet-side`, `sheet-tabs`, `sheet-pane`, `files`, `changes`, `worktree`, `workspace-status`
- Optional: `awesome-herdr` catalog (auto-cloned by installer)

## Layout Structure

```
┌─────────────────────────────────────────────────────────────┐
│ Sidebar (280px)                    │ Main Work Area         │
├────────────────────────────────────┤                        │
│ Top (Herdr logo, search)           │ Tabs (spaces, tabs)   │
├────────────────────────────────────┤                        │
│ Spaces          │                  │ Sheet (terminals)      │
├─────────────────┤                  ├────────────────────────┤
│ Agents          │                  │ Panel (380px)          │
├─────────────────┤                  ├────────────────────────┤
│ Catalog 📚      │                  │ Files / Changes /      │
├─────────────────┤                  │ Worktree               │
│ Settings ⚙️    │                  │                        │
└─────────────────┴──────────────────┴────────────────────────┘
                              Status Bar (machine, branch, agents)
```

## Catalog Section

The **Catalog** sidebar section provides one-click access to the awesome-herdr catalog:
- **Open Machine-Readable Catalog (592 entries)** → Popup with searchable list
- **Search Catalog Online** → https://yigitkonur.github.io/awesome-herdr/
- **Open Local catalog/index.json** → Local JSON file

## OpenClaw Bridge (Optional)

For AI agent orchestration via MCP:
- Bridge: `http://127.0.0.1:8765/mcp`
- Tools: `call_openclaw`, `delegate_to_servant`
- See [docs/opencaw-bridge.md](docs/opencaw-bridge.md)

## Configuration

Customize via Settings (gear icon in sidebar footer):
| Option | Default | Choices |
|--------|---------|---------|
| Pane gaps | 8 | Off / 4 / 8 / 12 |
| Sidebar button | Fold to rail | Fold to rail / Hide |
| Space marks | Letter | Color / Letter |
| Helpers | Folded | Show / Folded |

## Security

- **No API keys, tokens, or secrets in this repo**
- All credentials via environment variables (see `.env.example`)
- `.gitignore` excludes `.env`, `*.key`, `*.pem`, `secrets/`
- Bridge uses localhost only (127.0.0.1)

## Development

```bash
# Validate layout
python3 -m json.tool layouts/everyday.json

# Run install script locally
./scripts/install.sh

# Check for secrets
git secrets --scan  # or use the CI patterns
```

## Gallery Submission

This layout follows Herdr gallery requirements:
- ✅ Public repo with `herdr-layout` topic
- ✅ `RECIPE.md` with install instructions
- ✅ `preview.png` (1280x720)
- ✅ Layout + companion mods in repo
- ✅ Install script that never overwrites existing files
- ✅ No secrets or sensitive data

## License

MIT - See [LICENSE](LICENSE)

## Credits

- Built on [Herdr](https://herdr.dev/) by the Herdr team
- Catalog from [awesome-herdr](https://github.com/yigitkonur/awesome-herdr) by yigitkonur
- OpenClaw integration via [OpenClaw](https://openclaw.ai/)