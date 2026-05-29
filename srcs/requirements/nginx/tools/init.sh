#!/bin/bash
set -e

echo "DOMAIN_NAME=[$DOMAIN_NAME]"

mkdir -p /etc/nginx/ssl_priv

openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout /etc/nginx/ssl_priv/nginx.key -out /etc/nginx/ssl_priv/nginx.crt -subj "/CN=${DOMAIN_NAME}"
exec nginx -g "daemon off;"