#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
STACK_DIR="$ROOT_DIR/stack"
STAMP="$(date +%Y%m%d-%H%M%S)"
DEST="${1:-$ROOT_DIR/backups/influx-$STAMP.tar.gz}"

mkdir -p "$(dirname "$DEST")"

tar -czf "$DEST" \
  -C "$STACK_DIR" \
  influxdb3/data \
  influxdb3/admin-token.json \
  .env \
  telegraf/telegraf.conf \
  influxdb3-ui/config/config.json

echo "Backup written to $DEST"
