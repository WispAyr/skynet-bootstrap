#!/bin/bash
# snapshot.sh — Create a timestamped backup before production changes
# Usage: ./snapshot.sh <path> [--db]
set -euo pipefail

TARGET="${1:-}"
IS_DB=0
[ "${2:-}" = "--db" ] && IS_DB=1

[ -z "$TARGET" ] && { echo "Usage: ./snapshot.sh <path> [--db]"; exit 1; }

TIMESTAMP=$(date +%Y%m%d-%H%M%S)
SNAP_DIR="${SNAPSHOT_DIR:-/tmp/skynet-snapshots}/$TIMESTAMP"
mkdir -p "$SNAP_DIR"

if [ "$IS_DB" -eq 1 ]; then
  echo "[SNAPSHOT] Backing up database: $TARGET"
  sqlite3 "$TARGET" ".backup '$SNAP_DIR/$(basename "$TARGET")'"
  echo "[SNAPSHOT] Database backed up to $SNAP_DIR/$(basename "$TARGET")"
else
  echo "[SNAPSHOT] Backing up files: $TARGET"
  if [ -d "$TARGET" ]; then
    cp -r "$TARGET" "$SNAP_DIR/"
  else
    cp "$TARGET" "$SNAP_DIR/"
  fi
  echo "[SNAPSHOT] Files backed up to $SNAP_DIR/"
fi

# Verify
if [ "$(ls -A "$SNAP_DIR")" ]; then
  echo "[SNAPSHOT] Verified: snapshot is non-empty ✅"
  echo "$SNAP_DIR"
else
  echo "[SNAPSHOT] ERROR: snapshot is empty!"
  exit 1
fi
