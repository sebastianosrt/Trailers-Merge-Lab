#!/usr/bin/env sh
set -eu

# Stage certificates to a path with permissive, container-local permissions.
DEST_DIR="/var/run/envoy-certs"
SRC_DIR="/etc/envoy/certs"

mkdir -p "$DEST_DIR"

# Copy certs from the (read-only) bind mount to our local, writable path.
cp "$SRC_DIR/falcon.crt" "$DEST_DIR/falcon.crt"
cp "$SRC_DIR/falcon.key" "$DEST_DIR/falcon.key"

# Ensure Envoy can read the private key regardless of container user.
chmod 0644 "$DEST_DIR/falcon.key"

# Exec envoy, forwarding any args from Docker/Compose (e.g. -c /etc/envoy/envoy.yaml)
exec /usr/local/bin/envoy "$@"
