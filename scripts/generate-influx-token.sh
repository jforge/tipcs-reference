#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
STACK_DIR="$ROOT_DIR/stack"
TOKEN="apiv3_$(openssl rand -hex 24)"

mkdir -p "$STACK_DIR/influxdb3"

cat > "$STACK_DIR/influxdb3/admin-token.json" <<JSON
{
  "token": "$TOKEN",
  "name": "_admin"
}
JSON

if [ ! -f "$STACK_DIR/.env" ]; then
  cp "$STACK_DIR/.env.example" "$STACK_DIR/.env"
fi

python3 - "$STACK_DIR/.env" "$TOKEN" <<'PY'
from pathlib import Path
import sys
path = Path(sys.argv[1])
token = sys.argv[2]
text = path.read_text()
lines = []
updated = False
for line in text.splitlines():
    if line.startswith('INFLUX_TOKEN='):
        lines.append(f'INFLUX_TOKEN={token}')
        updated = True
    else:
        lines.append(line)
if not updated:
    lines.append(f'INFLUX_TOKEN={token}')
path.write_text('\n'.join(lines) + '\n')
PY

CFG="$STACK_DIR/influxdb3-ui/config/config.json"
if [ -f "$CFG" ]; then
  python3 - "$CFG" "$TOKEN" <<'PY'
from pathlib import Path
import json, sys
p = Path(sys.argv[1])
obj = json.loads(p.read_text())
obj['DEFAULT_API_TOKEN'] = sys.argv[2]
p.write_text(json.dumps(obj, indent=2) + '\n')
PY
fi

echo "Generated Influx admin token and updated stack/.env and UI config."
