#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 5 ]; then
  echo "Usage: $0 <endpoint> <topic> <ca.pem> <client.crt> <client.key> [message]" >&2
  exit 1
fi

ENDPOINT="$1"
TOPIC="$2"
CA="$3"
CERT="$4"
KEY="$5"
MSG="${6:-{\"ping\":true,\"ts\":$(date +%s)}}"

mosquitto_pub -h "$ENDPOINT" -p 8883 \
  --cafile "$CA" \
  --cert "$CERT" \
  --key "$KEY" \
  -t "$TOPIC" -m "$MSG"
