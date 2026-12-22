# W10-D02 — Dependency Vulnerability Scan

## Environment
- OS: Linux Mint 22.3
- Python: 3.12.3
- pip: 24.0
- Scanner: pip-audit 2.10.1
- Dependency manager: pip

## Dependency files reviewed
- requirements.txt — application dependencies, pinned versions.
- requirements-dev.txt — development dependencies, references requirements.txt.

## Scan commands
- `pip-audit -r requirements.txt`
- `pip-audit -r requirements.txt -f json -o dependency-audit.json`

## Scan results
- Result: No known vulnerabilities found.
- JSON report generated and validated successfully.
- No vulnerable application dependencies were identified.
- No application dependency upgrades were necessary.

## Reviewed packages
| Package | Installed version | Audit result |
|---|---|---|
| Flask | 3.1.3 | No known vulnerabilities reported |
| Werkzeug | 3.1.9 | No known vulnerabilities reported |
| Jinja2 | 3.1.6 | No known vulnerabilities reported |

## Outdated versus vulnerable
An outdated package has a newer available release. A vulnerable package has a known security advisory affecting its version. An outdated package is not automatically vulnerable, and a reported vulnerability does not automatically mean it is exploitable in this application.

## Remediation and verification
- No known vulnerable packages were found.
- No application dependency versions were changed.
- pip-audit was run again after review.
- Automated application tests were run; results recorded separately in the task verification.

## Maintenance improvement
Run pip-audit regularly when dependencies change and during scheduled security reviews. Review release notes and compatibility before updating pinned versions.

## Limitations
The audit checks known advisories available to pip-audit at scan time. It does not prove that dependencies are free of every possible security issue. The scan targeted requirements.txt.
