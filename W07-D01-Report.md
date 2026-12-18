# W07-D01 — Install Docker and Run Sample Containers

**Week:** W07 — Docker & Containers
**Date:** 3 December 2026

## System Information
- OS: Linux Mint 22.3
- Kernel: 6.14.0-37-generic
- Architecture: x86_64
- Disk: 109 GB total, 88 GB available
- RAM: 7.6 GiB

## Docker Installation
- Installed using apt.
- Docker version: 29.1.3
- Docker service: Active.

## Hello World Test
- Ran `sudo docker run hello-world`.
- Successfully displayed "Hello from Docker!".
- Container exited with status 0.

## Nginx Container
- Image: nginx:alpine
- Container: w07d01-nginx
- Port mapping: 127.0.0.1:8080:80
- HTTP test: 200 OK
- Checked logs and container configuration.

## Cleanup
- Stopped and removed w07d01-nginx.
- Verified using `sudo docker ps -a`.
- Only the completed hello-world container remained.

## Concepts Learned
- Docker images and containers.
- Running and inspecting containers.
- Viewing logs.
- Stopping and removing containers.
- Localhost port mapping.

## Conclusion
Docker was successfully installed and tested. The hello-world container ran successfully, and the Nginx container returned HTTP 200 OK. Container inspection and cleanup were completed.
