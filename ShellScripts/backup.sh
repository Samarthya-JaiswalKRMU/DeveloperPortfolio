#!/bin/bash
# Author: Samarthya Jaiswal
# Description: Creates a compressed backup of a folder

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: folder '$1' does not exist."
    exit 1
fi

SOURCE=$(realpath "$1")
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
FILE="backup_$TIMESTAMP.tar.gz"

mkdir -p "$BACKUP_DIR"

if tar -czf "$BACKUP_DIR/$FILE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
    SIZE=$(du -h "$BACKUP_DIR/$FILE" | cut -f1)
    echo "Backup successful: $FILE (Size: $SIZE)"
    echo "$TIMESTAMP SUCCESS $FILE $SIZE" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: backup failed."
    echo "$TIMESTAMP FAILED $SOURCE" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
