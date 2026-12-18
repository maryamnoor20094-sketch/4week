#!/bin/bash
BASE="$(cd "$(dirname "$0")" && pwd)"
echo "===== RENUSOFT LINUX OPERATIONS TOOLKIT ====="
echo "1. Disk monitoring"
echo "2. Scheduled backup"
echo "3. Service health"
echo "4. Run all tools"
echo "5. Exit"
read -rp "Choose an option: " choice
case "$choice" in
1) bash "$BASE/scripts/bash/disk-monitor.sh";;
2) bash "$BASE/scripts/bash/scheduled-backup.sh";;
3) python3 "$BASE/scripts/python/service_health.py";;
4) bash "$BASE/scripts/bash/disk-monitor.sh"; bash "$BASE/scripts/bash/scheduled-backup.sh"; python3 "$BASE/scripts/python/service_health.py";;
5) exit 0;;
*) echo "Invalid option"; exit 1;;
esac
