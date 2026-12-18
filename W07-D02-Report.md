# W07-D02 — Dockerfile for the Python Application

## Application Details
- Folder: python-backend
- Framework: Flask 3.1.3
- Entry point: app.py
- Dependencies: requirements.txt
- Startup command: python app.py
- Port: 5000

## Flask Configuration
Changed app.run to use host="0.0.0.0", port=5000, debug=False.

## Dockerfile
- FROM python:3.12-slim — selects the Python base image.
- WORKDIR /app — sets the working directory.
- COPY — copies application files into the image.
- RUN — installs dependencies.
- EXPOSE 5000 — documents the container port.
- CMD ["python", "app.py"] — starts the Flask application.

## .dockerignore
Excludes Git files, virtual environments, Python cache files, environment files, and pytest cache.

## Security
No credentials or API keys were added. Environment files are excluded.

## Conclusion
The Flask application is prepared for Docker packaging. Image building and running are reserved for W07-D03.
