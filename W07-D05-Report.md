# W07-D05 — Test Persistent Volumes, Restarts, and Container Hardening

## Objective
Test PostgreSQL data persistence, configure restart behavior, and harden the Flask application container.

## Persistent Volume
- Volume: python-backend_postgres_data
- Database service: db
- PostgreSQL data stored in a named Docker volume.
- A persistence test record was inserted and checked after container recreation.
- Final volume listing confirmed the volume remained after Compose cleanup.

## Restart Policy
- Database restart policy: unless-stopped
- Database restart command: docker compose restart db
- Database restarted successfully.

## Container Hardening
Application container controls:
- Runs as non-root user appuser (UID 10001).
- no-new-privileges enabled.
- All Linux capabilities dropped using cap_drop: ALL.

## Verification
- PostgreSQL reported healthy during startup.
- Docker confirmed restart policy: unless-stopped.
- Docker confirmed application UID: 10001.
- PostgreSQL logs reported that the database system was ready to accept connections.

## Cleanup
- Ran docker compose down.
- Application and database containers were removed.
- Compose network was removed.
- Named PostgreSQL volume python-backend_postgres_data was preserved.
- Did not use docker compose down -v.

## Conclusion
Docker volume persistence, database restart behavior, and application container hardening were configured and tested. The named database volume was preserved after cleanup.
