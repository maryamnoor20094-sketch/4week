# W08-D04 — Deploy to an Isolated Test Environment

## Test Environment
- OS: Debian GNU/Linux 13
- Host: debian
- Target: Supervisor-approved lab server
- Docker: Installed and verified
- Deployment method: Local Docker image transferred over SSH

## Deployment
- Image: renusoft-python-app:lab
- Container: renusoft-internship-test
- Container port: 5000
- Host port: 8080
- Binding: 127.0.0.1
- GHCR: Not used; Day 03 code was not merged.

## Verification
- Docker container status checked.
- Container logs checked.
- Application tested using curl on localhost.

## Security
- Application bound to localhost only.
- No production credentials or data used.
- GitHub Environment secrets and manual Actions deployment were not configured.

## Cleanup
- Test container stopped and removed after verification.

## Status
Local Docker deployment completed. GitHub Actions deployment and secret-based authentication remain outstanding.
