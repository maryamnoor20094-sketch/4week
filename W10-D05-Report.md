# W10-D05 — Automated Security Pipeline

## Objective
Integrate automated application testing and security scanning into GitHub Actions.

## Implemented pipeline
- Application tests using pytest.
- Static application security testing using Bandit.
- Dependency vulnerability auditing using pip-audit.
- Secret scanning using Gitleaks.
- Container vulnerability scanning using Trivy.
- Workflow triggers: pushes and pull requests targeting main, plus manual dispatch.
- Minimal GitHub Actions permissions: contents: read and pull-requests: read.

## Reviewed action versions
- actions/checkout: v6.0.3
- actions/setup-python: v7.1.0
- gitleaks/gitleaks-action: v3.0.0
- aquasecurity/trivy-action: v0.36.0

## Security improvements
- Disabled Flask debug mode in app.py and app_day01_backup.py.
- Added the Dockerfile and .dockerignore needed to build the application image.
- Configured Bandit to report findings and block High-severity findings.
- Configured pip-audit to fail when dependency vulnerabilities are found.
- Configured Gitleaks to scan the repository history.
- Configured Trivy to report all vulnerability severities and block Critical findings.

## Local validation results
- pytest: 9 tests passed.
- Bandit: 0 findings.
- pip-audit: no known vulnerabilities found in requirements.txt.
- Gitleaks: no leaks found across 34 commits.
- Docker image build: successful.

## Trivy container scan
Image: python-backend:w10d05
Detected operating system: Debian 13.8

| Package group | Total | Critical | High | Medium | Low | Unknown |
|---|---:|---:|---:|---:|---:|---:|
| Debian packages | 274 | 0 | 64 | 102 | 89 | 19 |
| Python packages | 6 | 0 | 0 | 5 | 1 | 0 |
| Total | 280 | 0 | 64 | 107 | 90 | 19 |

No Critical vulnerabilities were detected. High, Medium, Low, and Unknown findings remain for review. The pipeline reports all severities and currently blocks Critical findings.

## Limitations and follow-up
- Vulnerability results depend on the scanner database at scan time.
- Findings should be reviewed before changing base images or dependencies.
- No automatic dependency or operating-system upgrades were performed.
- Automated scanning does not replace manual security review or penetration testing.

## Conclusion
The security workflow and local scanning checks are configured. The next step is to push this feature branch, open a pull request to main, and verify the GitHub Actions results.
