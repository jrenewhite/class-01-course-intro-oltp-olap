#!/usr/bin/env bash

set -euo pipefail

if [[ -n ${SCRIPT_PATH-} ]]; then
  script_source="$SCRIPT_PATH"
elif [[ -n ${BASH_SOURCE[0]-} ]]; then
  script_source="${BASH_SOURCE[0]}"
else
  script_source="$0"
fi
SCRIPT_DIR="$(cd "$(dirname "$script_source")" && pwd)"
DEMO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

"$SCRIPT_DIR/check-prereqs.sh"

docker compose -f "$DEMO_DIR/docker-compose.yml" up -d --build

cat <<'EOF'

Ambiente listo.

Acceso por psql:
  psql postgresql://developer:developer@localhost:5432/advanced_databases

Acceso por SSH:
  ssh developer@localhost -p 2222
  password: developer

Siguiente lectura:
  demo/walkthrough.md
EOF
