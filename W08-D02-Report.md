# W08-D02 — Build Python Application Report

## Workflow
- File: .github/workflows/build.yml
- Triggers: push, pull_request, workflow_dispatch

## Files Included
- app.py
- database.py
- database_postgres.py
- templates/
- static/
- requirements.txt
- .env.example

## Local Build
- Dependencies installed successfully.
- Python compilation passed.
- ZIP package created successfully.

## GitHub Actions
- Workflow: Build Python Application
- Result: Successful (green)

## Artifact
- Name: python-application
- File: python-application.zip
- Contains application source files, templates, static assets, and dependencies list.

## Security
- .env and local database excluded.
- Virtual environment and logs excluded.

## Conclusion
Successfully created and uploaded a Python application build artifact using GitHub Actions.
