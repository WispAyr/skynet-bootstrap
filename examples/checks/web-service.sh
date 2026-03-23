#!/bin/bash
# web-service.sh — Canary check for web services
# Usage: ./web-service.sh <health-url> <deploy-command>
set -euo pipefail

HEALTH_URL="${1:-http://localhost:3000/health}"
DEPLOY_CMD="${2:-echo 'no deploy command provided'}"
TIMEOUT=10
RETRIES=3

info()  { echo "[CANARY] $1"; }

check_health() {
  local attempt=0
  while [ $attempt -lt $RETRIES ]; do
    if curl -sf --max-time "$TIMEOUT" "$HEALTH_URL" >/dev/null 2>&1; then
      return 0
    fi
    attempt=$((attempt + 1))
    sleep 2
  done
  return 1
}

# Pre-check
info "Checking $HEALTH_URL before deploy..."
if ! check_health; then
  info "Service already unhealthy — aborting deploy."
  exit 1
fi
info "Pre-deploy health: PASS"

# Deploy
info "Deploying: $DEPLOY_CMD"
eval "$DEPLOY_CMD"

# Post-check (with startup grace period)
info "Waiting 5s for service startup..."
sleep 5

info "Checking $HEALTH_URL after deploy..."
if ! check_health; then
  info "POST-DEPLOY HEALTH CHECK FAILED"
  info "Service may need manual rollback."
  exit 1
fi

info "Post-deploy health: PASS ✅"
