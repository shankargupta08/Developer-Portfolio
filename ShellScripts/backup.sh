
#!/bin/bash

echo "===== BACKUP SYSTEM ====="

SOURCE="$HOME/Documents"
DEST="$HOME/Backup/backup_$(date +%Y%m%d_%H%M%S)"

if [ ! -d "$SOURCE" ]; then
    echo "Documents folder not found!"
    exit 1
fi

mkdir -p "$DEST"

find "$SOURCE" -type f -print0 | while IFS= read -r -d '' file
do
    relative_path="${file#"$SOURCE"/}"
    mkdir -p "$DEST/$(dirname "$relative_path")"
    cp -p "$file" "$DEST/$relative_path" || exit 1
done

echo "Backup completed!"
echo "Backup saved at: $DEST"
