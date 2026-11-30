
#!/bin/bash

SOURCE="$HOME/Documents"
DEST="$HOME/backups"

DATE=$(date +%Y%m%d_%H%M%S)

mkdir -p "$DEST"

tar -czf "$DEST/backup_$DATE.tar.gz" \
    -C "$(dirname "$SOURCE")" \
    "$(basename "$SOURCE")"

if [ $? -eq 0 ]; then
    echo "Backup completed successfully"
else
    echo "Backup failed"
    exit 1
fi
