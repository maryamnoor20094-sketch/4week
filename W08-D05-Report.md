# W08-D05 — Rollback Simulation Report

## Objective
Simulate a failed Docker release and recover using a known-good image.

## Environment
- Docker image: renusoft-python-app:lab
- Deployment server: Debian
- Test ports: 127.0.0.1:18081, 18082, 18083

## Results
- Built the Docker image successfully.
- Transferred and loaded the image on Debian.
- Started the known-good container.
- Verified HTTP 200 OK.
- Attempted a release using a nonexistent image tag.
- Docker rejected the invalid image.
- Started a rollback container using the known-good image.
- Rollback verification returned HTTP 200 OK.
- Removed test containers after verification.

## Conclusion
The rollback simulation demonstrated recovery using a previously available Docker image. Application testing was restricted to localhost.
