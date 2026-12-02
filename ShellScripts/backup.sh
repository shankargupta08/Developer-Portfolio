#!/bin/bash

echo "===== BACKUP SYSTEM ====="

SOURCE="$HOME/Documents"
DEST="$HOME/Backup"

mkdir -p "$DEST"

cp -r "$SOURCE" "$DEST"

echo "Backup completed successfully!"
echo "Backup saved at: $DEST"