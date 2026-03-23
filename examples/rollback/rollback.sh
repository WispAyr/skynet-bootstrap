#!/bin/bash
# rollback.sh — Restore from the most recent snapshot
# Usage: ./rollback.sh <original-path> [--db]
set -euo pipefail

TARGET="${1:-}"
IS_DB=0
[ "${2:-}" = "--db" ] && IS_DB=1

[ -z "$TARGET" ] && { echo "Usage: ./rollback.sh <original-path> [--db]"; exit 1; }

SNAP_BASE="${SNAPSHOT_DIR:-/tmp/skynet-snapshots}"

# Find most recent snapshot
LATEST=$(ls -1d "$SNAP_BASE"/*/ 2>/dev/null | sort -r | head -1)
[ -z "$LATEST" ] && { echo "[ROLLBACK] No snapshots found in $SNAP_BASE"; exit 1; }

echo "[ROLLBACK] Restoring from: $LATEST"

BASENAME=$(basename "$TARGET")

if [ "$IS_DB" -eq 1 ]; then
  if [ -f "$LATEST/$BASENAME" ]; then
    cp "$LATEST/$BASENAME" "$TARGET"
    echo "[ROLLBACK] Database restored ✅"
  else
    echo "[ROLLBACK] ERROR: $BASENAME not found in snapshot"
    exit 1
  fi
else
  if [ -d "$LATEST/$BASENAME" ]; then
    rm -rf "$TARGET"
    cp -r "$LATEST/$BASENAME" "$TARGET"
    echo "[ROLLBACK] Directory restored ✅"
  elif [ -f "$LATEST/$BASENAME" ]; then
    cp "$LATEST/$BASENAME" "$TARGET"
    echo "[ROLLBACK] File restored ✅"
  else
    echo "[ROLLBACK] ERROR: $BASENAME not found in snapshot"
    exit 1
  fi
fi
