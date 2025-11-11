#!/bin/bash

SOURCE="/home/data"
DEST="/home/backups"
LOG="/home/backup-project/logs/action.log"
ERR="/home/backup-project/logs/error.log"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")

mkdir -p "$DEST"

tar -czf "$DEST/backup_$DATE.tar.gz" "$SOURCE" >> "$LOG" 2>> "$ERR"

if [ $? -eq 0 ]; then
    echo "$DATE - Backup successful" >> "$LOG"
else
    echo "$DATE - Backup FAILED" >> "$ERR"
fi
