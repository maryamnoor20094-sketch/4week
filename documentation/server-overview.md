# Renusoft Linux Server Overview

## Server Information
- Operating System: Debian 13 (trixie)
- Hostname: debian
- Server IP: 192.168.0.56

## Web Server
- Web Server: Nginx
- HTTP Port: 80

## Backend Application
- Framework: Python Flask
- Backend Port: 5000

## Reverse Proxy
- Nginx is configured to serve the website; API upstream availability should be verified.

## Firewall
- Firewall: UFW
- Allowed Ports: 22, 80, 443

## Backup
- Backup Directory: /home/maryam/server-backups
- Backup Method: tar.gz and SQLite backup
- Restoration Test: Website restoration verified successfully
