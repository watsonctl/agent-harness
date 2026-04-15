#!/usr/bin/env bash
set -euo pipefail

# agent-harness bootstrap
# Deploys AGENTS.md + Corrections Registry + Governance to a target home directory.
#
# Usage:
#   bash bootstrap.sh                    # deploy to $HOME
#   bash bootstrap.sh /path/to/home      # deploy to specified directory
#   bash bootstrap.sh --dry-run          # preview without writing

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
TARGET_HOME="${1:-$HOME}"
DRY_RUN=false
DATE="$(date +%Y-%m-%d)"

if [[ "${1:-}" == "--dry-run" ]]; then
    DRY_RUN=true
    TARGET_HOME="$HOME"
    shift
fi

if [[ "${1:-}" != "" && "${1:-}" != "--dry-run" ]]; then
    TARGET_HOME="$1"
fi

USERNAME="$(whoami)"
PROJECT_NAME="$(basename "$TARGET_HOME") Home"

echo "╔══════════════════════════════════════════════╗"
echo "║        agent-harness bootstrap               ║"
echo "╚══════════════════════════════════════════════╝"
echo ""
echo "  Target:   $TARGET_HOME"
echo "  User:     $USERNAME"
echo "  Date:     $DATE"
echo "  Dry run:  $DRY_RUN"
echo ""

# --- Substitution function ---
substitute() {
    local src="$1"
    local dst="$2"
    sed \
        -e "s|{{HOME}}|$TARGET_HOME|g" \
        -e "s|{{USER}}|$USERNAME|g" \
        -e "s|{{DATE}}|$DATE|g" \
        -e "s|{{PROJECT_NAME}}|$PROJECT_NAME|g" \
        "$src" > "$dst.tmp"
    mv "$dst.tmp" "$dst"
}

# --- Deploy function ---
deploy_file() {
    local src="$1"
    local dst="$2"
    local label="$3"

    if [[ -f "$dst" ]]; then
        echo "  ⚠  SKIP  $label (already exists: $dst)"
        echo "           To overwrite, delete the existing file first."
        return
    fi

    if $DRY_RUN; then
        echo "  🔍 WOULD create $label → $dst"
    else
        mkdir -p "$(dirname "$dst")"
        substitute "$src" "$dst"
        echo "  ✅ CREATED $label → $dst"
    fi
}

# --- Deploy ---
echo "Deploying governance files..."
echo ""

deploy_file \
    "$REPO_ROOT/templates/AGENTS.template.md" \
    "$TARGET_HOME/AGENTS.md" \
    "Root AGENTS.md"

deploy_file \
    "$REPO_ROOT/templates/CORRECTIONS_REGISTRY.template.md" \
    "$TARGET_HOME/control/references/CORRECTIONS_REGISTRY.md" \
    "Corrections Registry"

deploy_file \
    "$REPO_ROOT/templates/GOVERNANCE.template.md" \
    "$TARGET_HOME/control/GOVERNANCE.md" \
    "Governance"

echo ""

# --- Create minimal directory structure ---
DIRS=(
    "$TARGET_HOME/control/references"
    "$TARGET_HOME/control/scripts"
    "$TARGET_HOME/knowledge"
    "$TARGET_HOME/runtime"
    "$TARGET_HOME/repos"
    "$TARGET_HOME/projects"
    "$TARGET_HOME/inbox"
    "$TARGET_HOME/lab"
    "$TARGET_HOME/archive"
)

echo "Ensuring canonical directory structure..."
echo ""
for dir in "${DIRS[@]}"; do
    if [[ -d "$dir" ]]; then
        echo "  ·  EXISTS $dir"
    elif $DRY_RUN; then
        echo "  🔍 WOULD create $dir"
    else
        mkdir -p "$dir"
        echo "  ✅ CREATED $dir"
    fi
done

echo ""
echo "────────────────────────────────────────────────"
if $DRY_RUN; then
    echo "Dry run complete. No files were written."
else
    echo "Bootstrap complete."
    echo ""
    echo "Next steps:"
    echo "  1. Review $TARGET_HOME/AGENTS.md and customize the canonical routing"
    echo "  2. Add your first corrections to the Corrections Registry"
    echo "  3. Read framework/ docs in this repo for deeper understanding"
fi
