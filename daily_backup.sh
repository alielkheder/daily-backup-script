#!/bin/bash

# === CONFIGURATION ===
BACKUP_SRC="/etc"                             # Change to /var/www or other if needed
BACKUP_DEST="/var/backups/system"
LOG_DIR="/var/log/backup"
RETENTION_DAYS=7
LOG_RETENTION=5
EMAIL_TO="abo3lwa@localhost"             # Must be a local system user
DATE=$(date +"%Y-%m-%d_%H-%M")
HOSTNAME=$(hostname)
LOG_FILE="$LOG_DIR/backup_$DATE.log"
BACKUP_FILE="$BACKUP_DEST/${HOSTNAME}_backup_$DATE.tar.gz"

# === ENSURE DIRECTORIES EXIST ===
mkdir -p "$BACKUP_DEST"
mkdir -p "$LOG_DIR"

# === START LOGGING ===
exec > >(tee "$LOG_FILE") 2>&1
echo "===== Starting backup: $DATE ====="

# === BACKUP PROCESS ===
if tar -czf "$BACKUP_FILE" "$BACKUP_SRC"; then
    echo "Backup created at $BACKUP_FILE"
else
    echo "ERROR: Failed to create backup." >&2
    echo "Backup failed on $HOSTNAME at $DATE" | mail -s "[ERROR] Backup Failed on $HOSTNAME" "$EMAIL_TO"
    exit 1
fi

# === CLEANUP OLD BACKUPS ===
find "$BACKUP_DEST" -name "${HOSTNAME}_backup_*.tar.gz" -mtime +$RETENTION_DAYS -exec rm -f {} \;

# === LOG ROTATION ===
cd "$LOG_DIR" || exit 1
ls -1t backup_*.log | tail -n +$(($LOG_RETENTION + 1)) | xargs rm -f

echo "===== Backup complete: $DATE ====="
