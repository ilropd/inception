#!/bin/bash
set -e

if [ ! -f /run/secrets/portainer-pass ]; then
  echo "Secret file /run/secrets/portainer-pass not found"
  exit 1
fi

/usr/local/bin/portainer \
  --bind ":9443" \
  --sslcert /certs/cert.pem \
  --sslkey /certs/key.pem \
  --admin-password-file '/run/secrets/portainer-pass' \
  --base-url /portainer \
  -H unix:///var/run/docker.sock

