# W06-D05 — Linux Operations Toolkit

## Objective
Combine disk monitoring, scheduled backups, and Python service health monitoring into one toolkit.

## Components
- scripts/bash/disk-monitor.sh: disk usage monitoring and alerts.
- scripts/bash/scheduled-backup.sh: compressed backup creation and verification.
- scripts/python/service_health.py: SSH, Nginx, and Cron health checks.
- run-toolkit.sh: menu-based launcher.

## Troubleshooting
Documented inactive Nginx, Flask port conflicts, SSH connectivity, and missing website assets.

## Testing
Each script and the toolkit launcher are tested. Backup restoration is tested in a separate directory.

## Logs
Logs are stored in operations-toolkit/logs/.
