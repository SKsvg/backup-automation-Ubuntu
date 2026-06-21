#!/bin/bash

SOURCE="/mnt/e/moratuwa/cake shop"
LOCAL_DEST="$HOME/backups"
CLOUD_DEST="/mnt/d/backups"
LOGFILE="$HOME/backup/backup.log"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$LOCAL_DEST/project_backup_$TIMESTAMP.tar.gz"

{
    echo "[$TIMESTAMP] Starting backup..."
    tar -czf "$BACKUP_FILE" -C "$SOURCE" .
    echo "[$TIMESTAMP] Backup created: $BACKUP_FILE"

    cp "$BACKUP_FILE" "$CLOUD_DEST/"
    echo "[$TIMESTAMP] Backup copied to Google Drive: $CLOUD_DEST/"
    echo "[$TIMESTAMP] Backup completed successfully."
} >> "$LOGFILE" 2>&1


