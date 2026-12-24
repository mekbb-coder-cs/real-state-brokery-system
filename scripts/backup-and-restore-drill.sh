#!/usr/bin/env sh
# Automated encrypted PostgreSQL backup & restore drill script.
# Usage:
#   BACKUP_PASSPHRASE=... DATABASE_URL=... ./scripts/backup-and-restore-drill.sh backup
#   BACKUP_PASSPHRASE=... RESTORE_DB_URL=... ./scripts/backup-and-restore-drill.sh restore <file.enc>

set -eu

MODE="${1:-backup}"
BACKUP_DIR="${BACKUP_DIR:-/var/backups/addis-market}"
TIMESTAMP="$(date -u +%Y%m%dT%H%M%SZ)"
OUT_FILE="${BACKUP_DIR}/addis_market_${TIMESTAMP}.sql.gz.enc"

: "${BACKUP_PASSPHRASE:?BACKUP_PASSPHRASE must be set from vault/env}"

if [ "$MODE" = "backup" ]; then
  : "${DATABASE_URL:?DATABASE_URL must be set}"
  mkdir -p "$BACKUP_DIR"

  pg_dump "$DATABASE_URL" --no-owner --no-privileges \
    | gzip -9 \
    | openssl enc -aes-256-cbc -pbkdf2 -salt -pass env:BACKUP_PASSPHRASE -out "$OUT_FILE"

  sha256sum "$OUT_FILE" > "${OUT_FILE}.sha256"
  echo "Encrypted backup created: $OUT_FILE"

  # Sync to second physically separate Ethiopian storage host if configured
  if [ -n "${SECONDARY_BACKUP_DEST:-}" ]; then
    rsync -az "$OUT_FILE" "${OUT_FILE}.sha256" "$SECONDARY_BACKUP_DEST"
    echo "Synced encrypted backup to secondary Ethiopian location: $SECONDARY_BACKUP_DEST"
  fi
elif [ "$MODE" = "restore" ]; then
  TARGET_FILE="${2:?Provide encrypted backup file path to restore}"
  : "${RESTORE_DB_URL:?RESTORE_DB_URL must be set}"

  sha256sum -c "${TARGET_FILE}.sha256"
  openssl enc -d -aes-256-cbc -pbkdf2 -pass env:BACKUP_PASSPHRASE -in "$TARGET_FILE" \
    | gunzip \
    | psql "$RESTORE_DB_URL" --set ON_ERROR_STOP=1

  echo "Restore drill succeeded from $TARGET_FILE"
else
  echo "Unknown mode: $MODE (use 'backup' or 'restore')"
  exit 1
fi
