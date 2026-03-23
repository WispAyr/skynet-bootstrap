#!/bin/bash
# bootstrap.sh — Set up the Skynet framework on a fresh OpenClaw workspace
# Usage: ./bootstrap.sh /path/to/openclaw/workspace

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

info()  { echo -e "${BLUE}[INFO]${NC} $1"; }
ok()    { echo -e "${GREEN}[OK]${NC} $1"; }
warn()  { echo -e "${YELLOW}[WARN]${NC} $1"; }
fail()  { echo -e "${RED}[FAIL]${NC} $1"; exit 1; }

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
WORKSPACE="${1:-}"

if [ -z "$WORKSPACE" ]; then
  echo "Usage: $0 /path/to/openclaw/workspace"
  echo ""
  echo "This will set up the Skynet framework in your OpenClaw workspace."
  echo "The workspace directory is typically ~/clawd or wherever OpenClaw stores its files."
  exit 1
fi

WORKSPACE="$(cd "$WORKSPACE" 2>/dev/null && pwd || echo "$WORKSPACE")"

echo ""
echo "╔══════════════════════════════════════════╗"
echo "║     Skynet Bootstrap Framework v1.0      ║"
echo "║     Building your AI operations system   ║"
echo "╚══════════════════════════════════════════╝"
echo ""
info "Target workspace: $WORKSPACE"
echo ""

# ── PREREQUISITES ─────────────────────────────────────

info "Checking prerequisites..."

# Check OpenClaw
if command -v openclaw &>/dev/null; then
  ok "OpenClaw found: $(openclaw --version 2>/dev/null || echo 'installed')"
else
  warn "OpenClaw not found in PATH. Make sure it's installed before using the framework."
fi

# Check SQLite
if command -v sqlite3 &>/dev/null; then
  ok "SQLite3 found: $(sqlite3 --version | head -1)"
else
  fail "SQLite3 is required but not found. Install it first."
fi

# Check Git
if command -v git &>/dev/null; then
  ok "Git found: $(git --version)"
else
  fail "Git is required but not found. Install it first."
fi

# Check GitHub CLI
if command -v gh &>/dev/null; then
  ok "GitHub CLI found: $(gh --version | head -1)"
  if gh auth status &>/dev/null; then
    ok "GitHub CLI authenticated"
  else
    warn "GitHub CLI not authenticated. Run 'gh auth login' to enable repo management."
  fi
else
  warn "GitHub CLI (gh) not found. Repo management features won't work."
fi

# Check Bash version
BASH_MAJOR="${BASH_VERSINFO[0]:-0}"
if [ "$BASH_MAJOR" -ge 4 ]; then
  ok "Bash ${BASH_VERSION}"
else
  warn "Bash 4+ recommended (found ${BASH_VERSION:-unknown})"
fi

echo ""

# ── DIRECTORY STRUCTURE ───────────────────────────────

info "Creating directory structure..."

DIRS=(
  "governance"
  "skills"
  "memory"
  "memory/subagent-reports"
  "memory/incidents"
  "memory/trajectories"
  "tools"
  "data"
  "scripts"
  "agent-tools/scratchpad"
  "agent-tools/scripts"
  "snapshots"
)

for dir in "${DIRS[@]}"; do
  mkdir -p "$WORKSPACE/$dir"
done
ok "Directory structure created"

# ── TEMPLATE FILES ────────────────────────────────────

info "Copying template files..."

copy_template() {
  local src="$1"
  local dst="$2"
  if [ -f "$dst" ]; then
    warn "Skipping $dst (already exists)"
  else
    cp "$src" "$dst"
    ok "Created $dst"
  fi
}

# Core identity files
copy_template "$SCRIPT_DIR/templates/AGENTS.md" "$WORKSPACE/AGENTS.md"
copy_template "$SCRIPT_DIR/templates/SOUL.md" "$WORKSPACE/SOUL.md"
copy_template "$SCRIPT_DIR/templates/USER.md" "$WORKSPACE/USER.md"
copy_template "$SCRIPT_DIR/templates/IDENTITY.md" "$WORKSPACE/IDENTITY.md"
copy_template "$SCRIPT_DIR/templates/HEARTBEAT.md" "$WORKSPACE/HEARTBEAT.md"
copy_template "$SCRIPT_DIR/templates/TOOLS.md" "$WORKSPACE/TOOLS.md"

# Memory templates
copy_template "$SCRIPT_DIR/templates/memory/active-tasks.md" "$WORKSPACE/memory/active-tasks.md"

# Governance docs
for gov_file in "$SCRIPT_DIR/templates/governance/"*.md; do
  [ -f "$gov_file" ] || continue
  copy_template "$gov_file" "$WORKSPACE/governance/$(basename "$gov_file")"
done

ok "Template files copied"

# ── MEMDB TOOL ────────────────────────────────────────

info "Installing memdb CLI..."

if [ -f "$WORKSPACE/tools/memdb" ]; then
  warn "Skipping tools/memdb (already exists)"
else
  cp "$SCRIPT_DIR/tools/memdb" "$WORKSPACE/tools/memdb"
  chmod +x "$WORKSPACE/tools/memdb"
  ok "Installed tools/memdb"
fi

# ── INITIALIZE DATABASE ──────────────────────────────

info "Initializing memory database..."

export MEMDB_WORKSPACE="$WORKSPACE"
"$WORKSPACE/tools/memdb" init
ok "Memory database initialized at $WORKSPACE/data/skynet-memory.db"

# ── SEED OBLIGATIONS ─────────────────────────────────

info "Seeding default obligations..."

MEMDB="$WORKSPACE/tools/memdb"

# Only seed if no obligations exist yet
OB_COUNT=$("$MEMDB" query "SELECT COUNT(*) FROM obligations;" 2>/dev/null | tail -1 | tr -d ' ')

if [ "${OB_COUNT:-0}" -eq 0 ]; then
  "$MEMDB" obligation add "System Health" --category=ops --severity=high \
    --check="pm2 jlist 2>/dev/null | jq length" --expected=">0" >/dev/null
  "$MEMDB" obligation add "Memory Persistence" --category=ops --severity=medium \
    --check="test -f \$WORKSPACE/data/skynet-memory.db && echo ok" --expected="ok" >/dev/null
  "$MEMDB" obligation add "Git Repos Pushed" --category=ops --severity=medium \
    --check="git -C \$WORKSPACE status --porcelain | wc -l" --expected="0" >/dev/null
  "$MEMDB" obligation add "Disk Space" --category=infra --severity=high \
    --check="df -h / | tail -1 | awk '{print \$5}' | tr -d '%'" --expected="<90" >/dev/null
  "$MEMDB" obligation add "Security Posture" --category=security --severity=high \
    --check="echo check_manually" --expected="pass" >/dev/null
  ok "Seeded 5 default obligations"
else
  warn "Obligations already exist ($OB_COUNT found), skipping seed"
fi

# ── SENTINEL ALERTS ───────────────────────────────────

if [ ! -f "$WORKSPACE/data/sentinel-alerts.json" ]; then
  echo "[]" > "$WORKSPACE/data/sentinel-alerts.json"
  ok "Created sentinel-alerts.json"
fi

# ── CRON JOBS ─────────────────────────────────────────

info "Setting up cron jobs..."

# Create daily memory summary script
DAILY_SCRIPT="$WORKSPACE/scripts/daily-memory-summary.sh"
if [ ! -f "$DAILY_SCRIPT" ]; then
  cat > "$DAILY_SCRIPT" << 'DAILY_EOF'
#!/bin/bash
# daily-memory-summary.sh — Archive and summarize daily memory
# Run via cron at end of day (e.g., 23:55)

WORKSPACE="${MEMDB_WORKSPACE:-$(cd "$(dirname "$0")/.." && pwd)}"
TODAY=$(date '+%Y-%m-%d')
MEMORY_FILE="$WORKSPACE/memory/$TODAY.md"

# Create daily memory file if it doesn't exist
if [ ! -f "$MEMORY_FILE" ]; then
  cat > "$MEMORY_FILE" << EOF
# Daily Memory: $TODAY

## Summary
_No activity logged today._

## Tasks Completed
_None._

## Decisions Made
_None._

## Notes
_None._
EOF
fi

# Archive completed tasks from active-tasks.md
if [ -f "$WORKSPACE/memory/active-tasks.md" ]; then
  # Count active tasks
  ACTIVE=$(grep -c "^- \[" "$WORKSPACE/memory/active-tasks.md" 2>/dev/null || echo "0")
  echo "Active tasks: $ACTIVE"
fi

echo "Daily memory summary complete for $TODAY"
DAILY_EOF
  chmod +x "$DAILY_SCRIPT"
  ok "Created daily-memory-summary.sh"
fi

# Check if cron job already exists
if crontab -l 2>/dev/null | grep -q "daily-memory-summary"; then
  warn "Cron job already exists, skipping"
else
  # Add cron job
  (crontab -l 2>/dev/null; echo "55 23 * * * $DAILY_SCRIPT") | crontab -
  ok "Added daily memory summary cron job (23:55 daily)"
fi

# ── VALIDATION ────────────────────────────────────────

echo ""
info "Validating setup..."

ERRORS=0

check_file() {
  if [ -f "$1" ]; then
    ok "$2"
  else
    warn "Missing: $2 ($1)"
    ERRORS=$((ERRORS + 1))
  fi
}

check_dir() {
  if [ -d "$1" ]; then
    ok "$2"
  else
    warn "Missing: $2 ($1)"
    ERRORS=$((ERRORS + 1))
  fi
}

check_file "$WORKSPACE/AGENTS.md" "AGENTS.md"
check_file "$WORKSPACE/SOUL.md" "SOUL.md"
check_file "$WORKSPACE/USER.md" "USER.md"
check_file "$WORKSPACE/IDENTITY.md" "IDENTITY.md"
check_file "$WORKSPACE/HEARTBEAT.md" "HEARTBEAT.md"
check_file "$WORKSPACE/TOOLS.md" "TOOLS.md"
check_file "$WORKSPACE/tools/memdb" "memdb CLI"
check_file "$WORKSPACE/data/skynet-memory.db" "Memory database"
check_dir "$WORKSPACE/governance" "Governance directory"
check_dir "$WORKSPACE/skills" "Skills directory"
check_dir "$WORKSPACE/memory" "Memory directory"
check_dir "$WORKSPACE/memory/subagent-reports" "Sub-agent reports"

# Count governance docs
GOV_COUNT=$(ls "$WORKSPACE/governance/"*.md 2>/dev/null | wc -l | tr -d ' ')
info "Governance documents: $GOV_COUNT"

# Test memdb
if "$WORKSPACE/tools/memdb" stats &>/dev/null; then
  ok "memdb CLI working"
else
  warn "memdb CLI test failed"
  ERRORS=$((ERRORS + 1))
fi

echo ""
echo "════════════════════════════════════════════"
if [ "$ERRORS" -eq 0 ]; then
  echo -e "${GREEN}✅ Bootstrap complete! All checks passed.${NC}"
else
  echo -e "${YELLOW}⚠️  Bootstrap complete with $ERRORS warnings.${NC}"
fi
echo ""
echo "Next steps:"
echo "  1. Edit $WORKSPACE/SOUL.md — define your AI's personality"
echo "  2. Edit $WORKSPACE/USER.md — fill in your preferences"
echo "  3. Edit $WORKSPACE/TOOLS.md — add your services and URLs"
echo "  4. Add custom obligations: $WORKSPACE/tools/memdb obligation add \"Name\" --severity=high"
echo "  5. Create skills in $WORKSPACE/skills/"
echo ""
echo "════════════════════════════════════════════"
