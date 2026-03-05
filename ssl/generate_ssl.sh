#!/usr/bin/env sh
set -eu

mkdir -p certs

# self-signed cert for local testing
openssl req -x509 -nodes -days 365 \
  -newkey rsa:2048 \
  -keyout certs/server.key \
  -out certs/server.crt \
  -subj "/C=EG/ST=Cairo/L=Cairo/O=TaskManager/OU=Dev/CN=localhost"

echo "✅ SSL generated:"
ls -l certs