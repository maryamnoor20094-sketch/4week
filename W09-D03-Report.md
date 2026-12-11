# W09-D03 — OWASP Application Security Review

## 1. Review Information
- Application: Flask internship application
- Review commit: 08aaddd
- Environment: Local Linux Mint lab
- Database options: SQLite and PostgreSQL
- Debug mode: False
- Testing data: Dummy data only
- Review scope: Own internship application

## 2. Application Components
- Flask application: app.py
- Frontend: templates/index.html
- JavaScript: static/script.js
- CSS: static/style.css
- SQLite database: database/training.db
- Database modules: database.py and database_postgres.py
- Dependencies: requirements.txt and requirements-dev.txt

## 3. OWASP Areas Reviewed

### A01 — Broken Access Control
- Reviewed the available routes in app.py.
- No authentication or authorization checks were visible.
- The application has no login/session functionality in the reviewed routes.
- Concern: If private or administrative functions are added later, access controls will be necessary.
- Severity: Low for the current simple application; reassess if private data or privileged functions are introduced.

### A02 — Cryptographic Failures
- Confirmed that .env exists locally, is ignored by .gitignore, and is not tracked by Git.
- Secret values were not displayed or copied into this report.
- Full encryption-at-rest and transport-security configuration was not verified.
- Recommendation: Keep secrets outside source control and use HTTPS for network deployment.
- Severity: Not fully assessed.

### A03 — Injection
- SQLite INSERT, UPDATE, and DELETE operations use parameterized queries.
- PostgreSQL INSERT uses parameterized placeholders.
- No SQL injection issue was observed in the reviewed database operations.
- Severity: Low based on reviewed operations.

### A04 — Insecure Design
- Reviewed the application's simple contact and message submission flows.
- No rate-limiting or abuse-prevention controls were confirmed.
- Recommendation: Consider rate limiting and request-size limits before public deployment.
- Severity: Medium concern if exposed publicly.

### A05 — Security Misconfiguration
- Flask application startup specifies debug=False.
- The local review server was bound to 127.0.0.1.
- No server-wide configuration changes were made.
- Recommendation: Keep debug mode disabled outside development and expose only required services.
- Severity: Low based on inspected settings.

### A06 — Vulnerable and Outdated Components
- requirements.txt contains pinned package versions.
- requirements-dev.txt includes pytest and flake8 without pinned versions.
- No vulnerability database scan was performed.
- Recommendation: Pin development dependencies and regularly review package advisories.
- Severity: Not fully assessed.

### A07 — Identification and Authentication Failures
- No login, authentication, or session functionality was visible in the reviewed routes.
- Authentication testing was therefore not applicable to the current routes.
- Severity: Not applicable to current functionality.

### A08 — Software and Data Integrity Failures
- Dependency files and application source were reviewed.
- No dedicated dependency integrity or software supply-chain verification was performed.
- Recommendation: Use trusted package sources and consider dependency integrity controls.
- Severity: Not fully assessed.

### A09 — Security Logging and Monitoring Failures
- Contact endpoint logs server-side exceptions using app.logger.exception.
- The client receives a generic error response.
- Log review was included in the lab checks; no specific result is asserted here.
- Recommendation: Review logs regularly and avoid recording credentials or personal data.
- Severity: Further assessment recommended.

### A10 — Server-Side Request Forgery (SSRF)
- No user-controlled URL fetching or server-side external request functionality was identified in the reviewed routes.
- Severity: Not applicable to reviewed functionality.

## 4. Safe Test Results

| Test | Observed result |
|---|---|
| GET /api/student | 200 OK |
| Valid dummy POST /api/contact | 201 Created |
| Empty contact name | 400 Bad Request |
| Contact name over 50 characters | 400 Bad Request |
| Numeric message to /api/message | 200 OK |

## 5. Findings

### W09D03-F01 — Missing Type and Length Validation
- OWASP area: A04 — Insecure Design
- Location: app.py, /api/message
- Observation: A numeric message value was accepted with HTTP 200.
- Safe reproduction: Submit JSON containing {"message":123}.
- Potential impact: Unexpected data types and inconsistent downstream handling.
- Recommendation: Require a non-empty string and enforce a reasonable maximum length.
- Severity: Low.

### W09D03-F02 — No Authentication or Authorization
- OWASP area: A01 — Broken Access Control
- Location: app.py routes
- Observation: No authentication or authorization checks were visible in the reviewed routes.
- Potential impact: If private functionality or records are added, they could be exposed without access controls.
- Recommendation: Implement authentication and authorization before adding private or privileged functionality.
- Severity: Low for current functionality; reassess if scope changes.

### W09D03-F03 — Development Dependencies Not Pinned
- OWASP area: A06 — Vulnerable and Outdated Components
- Location: requirements-dev.txt
- Observation: pytest and flake8 are not pinned to specific versions.
- Potential impact: Different installations may resolve different dependency versions.
- Recommendation: Pin and regularly review development dependencies.
- Severity: Low.

## 6. Positive Security Controls
- Flask debug mode is disabled.
- Contact endpoint validates required fields and maximum lengths.
- Invalid contact submissions return HTTP 400.
- SQLite and PostgreSQL reviewed insert operations use parameterized queries.
- .env is ignored by Git and is not tracked.
- Contact endpoint returns a generic error to the client when database saving fails.

## 7. Review Limitations
- Review was limited to the local internship application.
- Dummy data was used for request tests.
- No exploitation, destructive testing, or third-party testing was performed.
- Full deployment TLS, authentication, authorization, and dependency vulnerability scanning were not verified.
- No application code was changed during this review.

## 8. Conclusion
The application has useful basic security controls, particularly server-side contact validation, parameterized database queries, disabled debug mode, and local secret-file exclusion from Git.

The main confirmed issue is that /api/message accepts a numeric value instead of requiring text. Development dependency pinning and future access-control planning are also recommended.
