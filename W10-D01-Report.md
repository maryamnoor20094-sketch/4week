# W10-D01 — Static Application Security Testing (Bandit)

## Environment
- OS: Linux Mint 22.3
- Python: 3.12.3
- Bandit: 1.9.4
- Branch: security/w10d01-sast-scan

## Scan
- Tool: Bandit
- Command: `bandit -r . -x ./venv,./.venv,./build-output`
- Scope: Repository Python files; 325 lines scanned.
- JSON output: `bandit-report.json`

## Initial findings
- Total: 11
- High: 1
- Medium: 1
- Low: 9

## Review and remediation
1. B201 — High: `app_day01_backup.py` uses Flask `debug=True`. This is an archived backup, not the active application entry point. It should not be used as a production entry point.
2. B104 — Medium: `app.py` binds to `0.0.0.0`. This can be required for Docker/container port access. Retained for the lab configuration; production deployment should restrict network exposure.
3. B607 — Low: helper scripts invoked `systemctl` using a partial executable path. Updated three helper scripts to use `/usr/bin/systemctl`. The three B607 findings were cleared in the rescan.
4. B404/B603 — Low: Bandit flags use of the subprocess module and subprocess calls. The reviewed calls use argument lists rather than `shell=True`; service names in the health-check scripts come from a fixed list. These warnings remain documented for review.

## Verification
- Pytest: 14 passed, 3 subtests passed.
- Final Bandit scan: 8 findings (1 High, 1 Medium, 6 Low).
- No `#nosec` suppressions were added.
- JSON report generated after remediation.

## Limitations
This was a local lab scan, not a production penetration test. The repository-wide scan includes helper scripts and an archived backup as well as application code. Findings require context-based review.
