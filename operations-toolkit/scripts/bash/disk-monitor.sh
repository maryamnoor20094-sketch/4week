#!/bin/bash

THRESHOLD=${THRESHOLD:-80}
LOG_FILE="$HOME/devsecops-training/python-backend/operations-toolkit/logs/disk-monitor.log"

mkdir -p "$(dirname "$LOG_FILE")"
exec > >(tee -a "$LOG_FILE") 2>&1

echo "================================"
echo " Renusoft Disk Usage Monitor"
echo "================================"
echo "Date: $(date)"
echo "Threshold: ${THRESHOLD}%"
echo ""
echo "Checking disk usage..."
echo ""

df -P -x tmpfs -x devtmpfs | awk 'NR > 1 {print $1, $5, $6}' |
while read -r filesystem usage mountpoint
do
    usage=${usage%\%}
    if [[ "$usage" =~ ^[0-9]+$ ]]; then
        if [ "$usage" -ge "$THRESHOLD" ]; then
            echo "WARNING: Disk usage is HIGH!"
            echo "Filesystem: $filesystem"
            echo "Mount Point: $mountpoint"
            echo "Usage: ${usage}%"
            echo "-----------------------------"
        else
            echo "OK: $mountpoint usage is ${usage}%"
        fi
    else
        echo "WARNING: Invalid usage value for $filesystem"
    fi
done

echo ""
echo "Disk monitoring completed."
echo "================================"
