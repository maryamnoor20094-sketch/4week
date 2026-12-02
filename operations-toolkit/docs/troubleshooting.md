# Troubleshooting Guide

1. Nginx inactive: check with systemctl status nginx; start it with sudo systemctl start nginx if needed.
2. Flask port 5000 already in use: identify the process with ss -ltnp | grep :5000 and stop only the process you recognize.
3. SSH connection unavailable: check network connectivity and service status with ping and systemctl status ssh.
4. Website CSS or JavaScript missing: verify the asset paths and Nginx document root.
