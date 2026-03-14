#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
STACK_DIR="$ROOT_DIR/stack"

mkdir -p "$STACK_DIR/influxdb3/data" "$STACK_DIR/influxdb3/plugins" "$STACK_DIR/secrets/mqtt"

if [ ! -f "$STACK_DIR/.env" ]; then
  cp "$STACK_DIR/.env.example" "$STACK_DIR/.env"
  echo "Created $STACK_DIR/.env from example. Edit it before starting the stack."
fi

if [ ! -f "$STACK_DIR/influxdb3/admin-token.json" ]; then
  "$ROOT_DIR/scripts/generate-influx-token.sh"
fi

echo "Bootstrap complete."
echo "Next: place MQTT certs in stack/secrets/mqtt/ and run docker compose up -d from stack/."
