# W07-D04 — Docker Compose Application and Database Services

## Objective
Configure the Flask application and PostgreSQL database as separate Docker Compose services.

## Implementation
- Added psycopg2-binary PostgreSQL driver.
- Added database_postgres.py for PostgreSQL operations.
- Updated app.py to use PostgreSQL when DATABASE_URL is configured.
- Preserved the existing SQLite implementation as the local fallback.
- Created .env.example with lab environment variables.
- Created a private .env file, excluded from Git.
- Created compose.yaml with app and PostgreSQL services.
- Configured PostgreSQL health checks and a named persistent volume.

## Testing Results
- Docker Compose configuration validated.
- Application image built successfully.
- Flask container started successfully.
- PostgreSQL 16 container reported healthy.
- Homepage returned HTTP 200 OK.
- Contact API returned HTTP 201 Created.
- Verified the submitted test message directly in PostgreSQL.
- Confirmed both containers were connected to the Compose bridge network.
- PostgreSQL port 5432 was not published to the host.

## Cleanup and Data Persistence
- Stopped and removed containers using docker compose down.
- Removed the Compose network.
- Confirmed python-backend_postgres_data remained available.
- Did not delete the database volume.

## Security Notes
- .env is excluded from Git and Docker build context.
- .env.example contains placeholder lab credentials only.
- PostgreSQL is accessible to the application through the private Compose network.

## Conclusion
The Flask application and PostgreSQL database successfully operated as separate Docker Compose services. Database connectivity and data persistence were verified.
