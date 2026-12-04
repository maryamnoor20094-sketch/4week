# W07-D03 — Build and Run the Application Image

**Week:** W07 — Docker & Containers
**Date:** 3 December 2026

## 1. Docker Image
- Image tag: renusoft-python-app:dev
- Image ID: sha256:83bd895e7d3ee84f7d0f5ddc3ad2b4de781cdacff9ae876bf207851f04cf1086
- Build command: sudo docker build -t renusoft-python-app:dev .
- Build result: Successful.

## 2. Container Execution
- Container name: w07d03-python-app
- Image: renusoft-python-app:dev
- Run command: sudo docker run -d --name w07d03-python-app -p 127.0.0.1:5000:5000 renusoft-python-app:dev
- Application test: curl -i http://127.0.0.1:5000/
- HTTP response: 200 OK
- Flask application successfully served the Contact Us page.

## 3. Container Logs and Details
- Logs command: sudo docker logs w07d03-python-app
- Container inspection and port commands were used during testing.
- The application returned HTTP 200 OK.
- Detailed log output was not saved before container removal.

## 4. Port Mapping
- Internal application port: 5000
- Host port: 5000
- Host binding: 127.0.0.1:5000
- Port mapping: 5000/tcp -> 127.0.0.1:5000

## 5. Docker Networking
- Network: bridge
- Container private IP: 172.17.0.2
- Docker network driver: bridge

The internal port is where Flask listens inside the container.
The host port is used to access the application from the laptop.
The container IP is its private address on the Docker bridge network.

The application was bound to localhost and was not published publicly.

## 6. Cleanup
- Stopped container: w07d03-python-app
- Removed container: w07d03-python-app
- Verified with: sudo docker ps -a
- The application container was no longer listed.
- The Docker image was retained for the next assignment.

## 7. Errors and Security
- No application errors were reported by the HTTP test.
- No public port exposure was configured.
- No credentials or tokens were included in this report.

## Conclusion
The Flask application image was built successfully, and the application ran inside a Docker container. The home page returned HTTP 200 OK. Docker port mapping and bridge networking were inspected. The container was stopped and removed while retaining the image.
