# W09-D05 — Enable HTTPS in the Lab and Document a Basic Security Audit

**Date:** 2026-12-18

## Lab environment
- Environment: Linux Mint local lab
- Application: Flask internship application
- Flask address: 127.0.0.1:5000
- HTTPS address: https://localhost
- Reverse proxy: Nginx

## HTTPS configuration
- Generated a self-signed RSA certificate using OpenSSL.
- Certificate subject and issuer: CN=localhost.
- Certificate validity: 18 December 2026 to 18 December 2027.
- Nginx uses TLS 1.2 and TLS 1.3.
- Nginx proxies requests to Flask on localhost.
- Private key stored outside the Git repository at /etc/nginx/ssl/w09d05.key.
- HTTP-to-HTTPS redirect was not configured because no HTTP listener was required for this localhost-only test.

## Verification
- Nginx configuration test: successful.
- HTTPS request to https://localhost/: HTTP 200 OK.
- Certificate subject, issuer, and validity inspected with OpenSSL.
- HTTPS application endpoint /api/student tested.
- curl -k was used because the certificate is self-signed and not automatically trusted by clients.

## Basic security audit
- Flask binds to 127.0.0.1:5000.
- Nginx HTTPS listener is configured for 127.0.0.1:443.
- TLS protocols restricted to TLS 1.2 and TLS 1.3.
- Private key stored outside the repository with restricted permissions.
- Git tracking checked for private keys and .env files.
- Flask debug setting reviewed.
- No public exposure intended.

## Limitations and recommendations
- The certificate is self-signed and intended only for local lab testing.
- Clients will show a trust warning unless the certificate is explicitly trusted locally.
- HTTP redirect was not configured; the lab uses the HTTPS endpoint directly.
- This configuration is not intended for production deployment.

## Conclusion
HTTPS was successfully enabled for the local Flask application through Nginx. The HTTPS endpoint returned HTTP 200, and the certificate was inspected. The lab remains restricted to localhost.
