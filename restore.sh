#!/bin/bash

BACKUP_DIR="$HOME/backups"
RESTORE_DIR="/mnt/e/moratuwa/cake shop"
LOGFILE="$HOME/restore.log"

echo "Available backups:"
ls -1 $BACKUP_DIR/project_backup_*.tar.gz

echo "Enter the backup filename to restore:"
read BACKUP_FILE

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

{
    if [ -f "$BACKUP_DIR/$BACKUP_FILE" ]; then
        echo "[$TIMESTAMP] Restoring $BACKUP_FILE to $RESTORE_DIR..."
        tar -xzf "$BACKUP_DIR/$BACKUP_FILE" -C "$RESTORE_DIR"
        echo "[$TIMESTAMP] Restore completed successfully."
    else
        echo "[$TIMESTAMP] ERROR: Backup file not found: $BACKUP_FILE"
    fi
} >> "$LOGFILE" 2>&1

