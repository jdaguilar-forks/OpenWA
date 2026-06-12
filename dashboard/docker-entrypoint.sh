#!/bin/sh
set -e

# Use the container's own DNS resolver (Docker's 127.0.0.11, Podman's
# aardvark-dns gateway, etc.) so nginx can re-resolve "openwa" at runtime.
RESOLVER=$(awk '/^nameserver/{print $2; exit}' /etc/resolv.conf)
export RESOLVER

envsubst '${RESOLVER}' < /etc/nginx/templates/default.conf.template > /etc/nginx/conf.d/default.conf

exec nginx -g 'daemon off;'
