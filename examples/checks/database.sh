#!/bin/bash
# database.sh — Canary check for database changes
# Usage: ./database.sh <db-path> <migration-sql-file>
set -euo pipefail

DB_PATH="${1:-./data/app.db}"
MIGRATION="${2:-./migration.sql}"
BACKUP_DIR="/tmp/db-canary-$(date +%s)"

info()  { echo "[DB CANARY] $1"; }

# 1. Backup
info "Backing up $DB_PATH..."
mkdir -p "$BACKUP_DIR"
cp "$DB_PATH" "$BACKUP_DIR/backup.db"
info "Backup saved to $BACKUP_DIR/backup.db"

# 2. Pre-check: verify DB is accessible
info "Pre-migration integrity check..."
if ! sqlite3 "$DB_PATH" "PRAGMA integrity_check;" | grep -q "ok"; then
  info "Database integrity check FAILED before migration — aborting."
  exit 1
fi
PRE_COUNT=$(sqlite3 "$DB_PATH" "SELECT COUNT(*) FROM sqlite_master;")
info "Pre-migration: $PRE_COUNT objects, integrity OK"

# 3. Apply migration
info "Applying migration: $MIGRATION"
if ! sqlite3 "$DB_PATH" < "$MIGRATION" 2>/tmp/db-canary-error.log; then
  info "Migration FAILED — rolling back!"
  cp "$BACKUP_DIR/backup.db" "$DB_PATH"
  info "Restored from backup. Error: $(cat /tmp/db-canary-error.log)"
  exit 1
fi

# 4. Post-check
info "Post-migration integrity check..."
if ! sqlite3 "$DB_PATH" "PRAGMA integrity_check;" | grep -q "ok"; then
  info "Post-migration integrity FAILED — rolling back!"
  cp "$BACKUP_DIR/backup.db" "$DB_PATH"
  info "Restored from backup."
  exit 1
fi

POST_COUNT=$(sqlite3 "$DB_PATH" "SELECT COUNT(*) FROM sqlite_master;")
info "Post-migration: $POST_COUNT objects, integrity OK ✅"
info "Backup preserved at $BACKUP_DIR/backup.db"
