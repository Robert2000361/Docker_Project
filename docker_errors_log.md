Docker Project – Troubleshooting & Knowledge Base
This document records the main errors encountered while building a Docker-based application (Flask + PostgreSQL + Redis + Nginx) and the solutions applied. It also includes an advanced troubleshooting appendix for future reference.
Section 1: Docker Error Log
Unknown Group in Dockerfile
Error:
adduser: unknown group appgroup

Cause:
The Dockerfile created a group named 'addgroup' but attempted to add the user to 'appgroup'.

Fix:
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

Then rebuild:
docker compose up -d --build

Containers Became Unhealthy (Healthcheck Failure)
Error:
wget: invalid option -- '0'

Cause:
The Alpine Linux BusyBox version of wget does not support the -qO- option.

Fix:
Install curl instead and modify the healthcheck.

RUN apk add --no-cache libpq curl

HEALTHCHECK --interval=10s --timeout=3s --retries=5 CMD curl -fsS http://localhost:8000/api/health >/dev/null || exit 1

Port 80 Already in Use
Error:
failed to bind host port for 0.0.0.0:80

Cause:
Another service on the system was already using port 80.

Fix:
Change ports in .env

Before:
NGINX_HTTP=80
NGINX_HTTPS=443

After:
NGINX_HTTP=8080
NGINX_HTTPS=8443

Port 443 Already in Use
Error:
failed to bind host port for 0.0.0.0:443

Cause:
Another Docker container was using port 443.

Diagnosis:
sudo ss -ltnp | grep :443

Fix:
Use a different HTTPS port:
NGINX_HTTPS=8443

Duplicate Port Variables in .env
Error:
Docker still attempted to use port 443 even after changing it.

Cause:
Port variables were defined twice in the .env file.

Fix:
Comment out or remove the duplicate values:

# NGINX_HTTP=80
# NGINX_HTTPS=443

Port 8080 Already in Use
Error:
failed to bind host port for 0.0.0.0:8080

Cause:
A Java service was already using port 8080.

Diagnosis:
sudo ss -ltnp | grep :8080

Fix:
Change port to another free port such as:

NGINX_HTTP=8081
NGINX_HTTPS=8443

Nginx Configuration Error
Error:
no "events" section in configuration

Cause:
The nginx.conf file was empty (0 bytes).

Diagnosis:
ls -la conf/nginx.conf

Fix:
Add proper nginx configuration with events section:

worker_processes 1;

events {
    worker_connections 1024;
}

Browser SSL Warning
Issue:
Browser shows security warning when opening HTTPS.

Cause:
Self‑signed certificate used in development.

Fix:
Proceed manually in browser:
Advanced → Proceed

Section 2: Advanced Docker Troubleshooting Guide

Common Debugging Commands

Check running containers:
docker compose ps

View logs:
docker compose logs

Check container ports:
docker ps

Check used system ports:
sudo ss -ltnp

Test API endpoint:
curl -k https://localhost:8443/api/health


Common Docker Problems & Quick Fixes

Container exits immediately:
Check logs with docker logs <container>

Image build fails:
Check Dockerfile syntax or missing dependencies

Port already in use:
Use sudo ss -ltnp to identify conflicting service

Volume not mounting:
Check file path and permissions

Service dependency failure:
Verify depends_on and healthchecks


Production Best Practices

Use non-root users inside containers
Use multi-stage builds to reduce image size
Always define healthchecks
Use environment variables instead of hardcoding secrets
Use reverse proxy (Nginx or Traefik)
Separate services using Docker Compose


Future Learning Topics

Docker Networking
Docker Volumes and persistent storage
Docker image optimization
CI/CD with Docker
Kubernetes deployment
Monitoring with Prometheus and Grafana