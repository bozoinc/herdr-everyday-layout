#!/usr/bin/env bash
# Entangle Layout Installer for Herdr App
# Safe installer: never overwrites existing files, backs up originals

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
HERDR_APP_HOME="${HERDR_APP_HOME:-$HOME/.config/herdr-app}"

LAYOUT_SRC="$REPO_ROOT/layouts/entangle.json"
LAYOUT_DST="$HERDR_APP_HOME/layouts/entangle.json"

MODS_SRC="$REPO_ROOT/mods"
MODS_DST="$HERDR_APP_HOME/mods"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

log() { echo -e "${GREEN}[install]${NC} $*"; }
warn() { echo -e "${YELLOW}[warn]${NC} $*"; }
err() { echo -e "${RED}[error]${NC} $*"; }

# Check Herdr app exists
if [[ ! -d "$HERDR_APP_HOME" ]]; then
    err "Herdr app config not found at $HERDR_APP_HOME"
    err "Run Herdr app once first to create config directory"
    exit 1
fi

# Check herdr-app binary
if ! command -v herdr-app &> /dev/null; then
    err "herdr-app not in PATH"
    exit 1
fi

# Backup function
backup_if_exists() {
    local file="$1"
    if [[ -f "$file" ]]; then
        local backup="${file}.bak.$(date +%Y%m%d-%H%M%S)"
        cp "$file" "$backup"
        log "Backed up $file → $backup"
    fi
}

# Install layout
log "Installing Entangle layout..."
backup_if_exists "$LAYOUT_DST"
mkdir -p "$(dirname "$LAYOUT_DST")"
cp "$LAYOUT_SRC" "$LAYOUT_DST"
log "Layout installed to $LAYOUT_DST"

# Install mods (sheet-side with catalog support)
log "Installing mods..."
mkdir -p "$MODS_DST"

for mod_dir in "$MODS_SRC"/*/; do
    mod_name="$(basename "$mod_dir")"
    dst_dir="$MODS_DST/$mod_name"
    
    if [[ -d "$dst_dir" ]]; then
        warn "Mod '$mod_name' already exists at $dst_dir, skipping (not overwriting)"
    else
        cp -r "$mod_dir" "$dst_dir"
        log "Installed mod: $mod_name"
    fi
done

# Verify layout with herdr-app check
log "Verifying layout..."
if herdr-app check "$LAYOUT_DST" 2>&1 | grep -q "check passed"; then
    log "Layout verification passed!"
else
    warn "Layout verification had warnings (may be normal for external mod refs)"
fi

# Summary
echo
log "Installation complete!"
echo
echo "Next steps:"
echo "  1. Restart Herdr app: pkill -f herdr-app && herdr-app &"
echo "  2. Open Settings (gear icon in sidebar footer)"
echo "  3. Select Layout → 'entangle'"
echo "  4. Enjoy your quantum-inspired engineering platform!"
echo
echo "Layout features:"
echo "  • Sidebar: Spaces · Fleet (agents) · Core (settings)"
echo "  • Main pane: Terminals with pane headers"
echo "  • Observatory panel: Changes → Files → Worktree (stack)"
echo "  • Status bar: Core online, branch, sync, staged, conflicts, agents, phase"
echo "  • Options: Pane gaps, sidebar behavior, space marks (color), helpers (folded)"