#!/bin/bash
# pre-deploy.sh — Generic canary check template
# Usage: ./pre-deploy.sh <service-name>
set -euo pipefail

SERVICE="${1:-my-service}"
SNAPSHOT_DIR="/tmp/canary-snapshots/$SERVICE-$(date +%s)"
HEALTH_CMD="${HEALTH_CMD:-echo ok}"  # Override with actual health check

info()  { echo "[CANARY] $1"; }
fail()  { echo "[CANARY FAIL] $1"; exit 1; }

# 1. Snapshot current state
info "Snapshotting current state to $SNAPSHOT_DIR..."
mkdir -p "$SNAPSHOT_DIR"
# Add your snapshot commands here, e.g.:
# cp -r /path/to/service/config "$SNAPSHOT_DIR/config"
# pg_dump mydb > "$SNAPSHOT_DIR/db.sql"

# 2. Pre-change health check
info "Running pre-change health check..."
if ! eval "$HEALTH_CMD"; then
  fail "Pre-change health check FAILED. System is already unhealthy — aborting."
fi
info "Pre-change health: PASS"

# 3. Apply change
info "Applying change..."
# Add your deployment commands here, e.g.:
# pm2 restart $SERVICE
# rsync -av ./dist/ server:/app/
echo "  (add your deploy commands here)"

# 4. Post-change health check
info "Running post-change health check..."
sleep 2  # Give service time to start
if ! eval "$HEALTH_CMD"; then
  info "Post-change health: FAIL — rolling back!"
  # 5. Rollback
  # Add your rollback commands here, e.g.:
  # cp -r "$SNAPSHOT_DIR/config" /path/to/service/config
  # psql mydb < "$SNAPSHOT_DIR/db.sql"
  # pm2 restart $SERVICE
  fail "Rolled back to snapshot at $SNAPSHOT_DIR"
fi

info "Post-change health: PASS ✅"
info "Deploy successful. Snapshot preserved at $SNAPSHOT_DIR for manual rollback if needed."
