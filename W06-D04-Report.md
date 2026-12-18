# W06-D04 — Python Service Health Checker

## Objective
Monitor Linux services using Python subprocess.

## Services Checked
- SSH: active
- Nginx: inactive on test laptop
- Cron: active

## Error Handling
The script handles missing systemctl commands, timeouts, and unexpected errors.

## Logging
Results are recorded in logs/service-health.log with timestamps and severity levels.

## Testing
Both Python scripts were executed and syntax checked using py_compile.

## Result
Service status detection and logging completed successfully.
