#!/bin/bash

PROJECT_DIR="$HOME/devsecops-training/python-backend"
PROJECT_NAME="python-backend"
BACKUP_DIR="$HOME/renusoft-backups"
LOG_FILE="$PROJECT_DIR/operations-toolkit/logs/backup.log"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="$BACKUP_DIR/renusoft-backup-$TIMESTAMP.tar.gz"

mkdir -p "$BACKUP_DIR" "$(dirname "$LOG_FILE")"
exec >> "$LOG_FILE" 2>&1

echo "================================"
echo "Scheduled Backup Started: $(date)"
echo "================================"

if [ ! -d "$PROJECT_DIR/automation" ]; then
    echo "ERROR: Project automation directory not found."
    exit 1
fi

cd "$(dirname "$PROJECT_DIR")" || exit 1

ITEMS=()
for item in automation documentation logs operations-toolkit README.md
do
    if [ -e "$PROJECT_NAME/$item" ]; then
        ITEMS+=("$PROJECT_NAME/$item")
    fi
done

if tar --exclude="$PROJECT_NAME/operations-toolkit/logs/backup.log" -czf "$BACKUP_FILE" "${ITEMS[@]}"; then
    if tar -tzf "$BACKUP_FILE" >/dev/null 2>&1; then
        echo "SUCCESS: Backup created and verified."
        echo "File: $BACKUP_FILE"
        echo "Size: $(du -h "$BACKUP_FILE" | cut -f1)"
    else
        echo "ERROR: Backup verification failed."
        exit 1
    fi
else
    echo "ERROR: Backup creation failed."
    exit 1
fi

echo "Backup completed: $(date)"
echo "================================"
