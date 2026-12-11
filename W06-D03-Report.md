# W06-D03 — Automated Scheduled Backup Script

## Objective
Create an automated Bash backup script with logging, verification, Cron scheduling, and retention checking.

## Backup Details
- Backup directory: ~/renusoft-backups/
- Backup contents: automation/, documentation/, logs/, and README.md (when present).
- Archive format: compressed TAR.GZ
- Filename: renusoft-backup-YYYYMMDD_HHMMSS.tar.gz

## Logging
Backup activities are recorded in logs/backup.log, including start time, completion time, archive location, size, and errors.

## Verification
The script verifies each archive using tar -tzf.
A restoration test was completed in ~/backup-restore-test/.
The automation directory comparison passed with no differences.

## Cron Schedule
0 18 * * *
The backup is scheduled daily at 6:00 PM.

## Retention
The find command checks for backup archives older than seven days.
The check returned no old archives. No files were deleted.

## Result
Backup creation, archive verification, logging, restoration, and Cron scheduling were successful.
