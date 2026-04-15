#!/usr/bin/env bash
set -euo pipefail

# agent-harness lint
# Validates AGENTS.md structure completeness and Corrections Registry format.
#
# Usage:
#   bash lint.sh                     # lint $HOME
#   bash lint.sh /path/to/home       # lint specified directory

TARGET_HOME="${1:-$HOME}"
ERRORS=0
WARNINGS=0

echo "╔══════════════════════════════════════════════╗"
echo "║        agent-harness lint                    ║"
echo "╚══════════════════════════════════════════════╝"
echo ""
echo "  Target: $TARGET_HOME"
echo ""

# --- Check function ---
check() {
    local label="$1"
    local condition="$2"
    if eval "$condition"; then
        echo "  ✅ $label"
    else
        echo "  ❌ $label"
        ERRORS=$((ERRORS + 1))
    fi
}

warn() {
    local label="$1"
    local condition="$2"
    if eval "$condition"; then
        echo "  ✅ $label"
    else
        echo "  ⚠  $label"
        WARNINGS=$((WARNINGS + 1))
    fi
}

# --- File existence ---
echo "── File existence ──"
check "AGENTS.md exists" "test -f '$TARGET_HOME/AGENTS.md'"
check "Corrections Registry exists" "test -f '$TARGET_HOME/control/references/CORRECTIONS_REGISTRY.md'"
warn  "GOVERNANCE.md exists" "test -f '$TARGET_HOME/control/GOVERNANCE.md'"
echo ""

# --- AGENTS.md structure ---
if [[ -f "$TARGET_HOME/AGENTS.md" ]]; then
    echo "── AGENTS.md structure ──"
    AGENTS="$TARGET_HOME/AGENTS.md"
    check "Has 'North Star' section" "grep -q 'North Star' '$AGENTS'"
    check "Has 'Session startup' or 'Session Startup' section" "grep -qi 'session startup' '$AGENTS'"
    check "Has 'Execution' section" "grep -qi 'execution lane' '$AGENTS'"
    check "Has 'Working [Aa]greements' section" "grep -qi 'working agreement' '$AGENTS'"
    check "Has corrections registry reference" "grep -qi 'corrections' '$AGENTS'"
    check "Has 'Correction capture is mandatory'" "grep -q 'Correction capture is mandatory' '$AGENTS'"
    warn  "Has freshness marker" "grep -qE '_Last updated: [0-9]{4}-[0-9]{2}-[0-9]{2}_' '$AGENTS'"
    warn  "Freshness within 90 days" "
        LAST_DATE=\$(grep -oE '[0-9]{4}-[0-9]{2}-[0-9]{2}' '$AGENTS' | head -1);
        if [[ -n \"\$LAST_DATE\" ]]; then
            LAST_TS=\$(date -j -f '%Y-%m-%d' \"\$LAST_DATE\" '+%s' 2>/dev/null || date -d \"\$LAST_DATE\" '+%s' 2>/dev/null || echo 0);
            NOW_TS=\$(date '+%s');
            DIFF=\$(( (NOW_TS - LAST_TS) / 86400 ));
            [[ \$DIFF -le 90 ]];
        else
            false;
        fi
    "
    echo ""
fi

# --- Corrections Registry structure ---
if [[ -f "$TARGET_HOME/control/references/CORRECTIONS_REGISTRY.md" ]]; then
    echo "── Corrections Registry structure ──"
    CR="$TARGET_HOME/control/references/CORRECTIONS_REGISTRY.md"
    check "Has 'Known Pitfalls' section" "grep -q 'Known Pitfalls' '$CR'"
    check "Has 'Constraint Ledger' section" "grep -q 'Constraint Ledger' '$CR'"
    warn  "Has at least one P-NNN entry" "grep -qE '^### P-[0-9]+' '$CR'"
    warn  "Has at least one C-NNN entry" "grep -qE '^### C-[0-9]+' '$CR'"
    echo ""
fi

# --- Directory structure ---
echo "── Canonical directory structure ──"
for dir in control knowledge runtime repos projects; do
    warn "Directory: $dir/" "test -d '$TARGET_HOME/$dir'"
done
echo ""

# --- Summary ---
echo "────────────────────────────────────────────────"
if [[ $ERRORS -eq 0 && $WARNINGS -eq 0 ]]; then
    echo "  ✅ All checks passed."
elif [[ $ERRORS -eq 0 ]]; then
    echo "  ⚠  $WARNINGS warning(s), 0 errors."
else
    echo "  ❌ $ERRORS error(s), $WARNINGS warning(s)."
fi

exit $ERRORS
