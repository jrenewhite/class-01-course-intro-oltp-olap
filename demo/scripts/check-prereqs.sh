#!/usr/bin/env bash

set -euo pipefail

if [[ -n ${SCRIPT_PATH-} ]]; then
  script_source="$SCRIPT_PATH"
elif [[ -n ${BASH_SOURCE[0]-} ]]; then
  script_source="${BASH_SOURCE[0]}"
else
  script_source="$0"
fi
script_dir="$(cd "$(dirname "$script_source")" && pwd)"
unset script_source script_dir

status=0

check_binary() {
  local label="$1"
  local cmd="$2"

  if command -v "$cmd" >/dev/null 2>&1; then
    echo "[OK] $label disponible"
  else
    echo "[MISSING] $label no esta instalado o no esta en PATH"
    status=1
  fi
}

check_docker_compose() {
  if docker compose version >/dev/null 2>&1; then
    echo "[OK] docker compose disponible"
  else
    echo "[MISSING] docker compose no esta disponible"
    status=1
  fi
}

check_daemon() {
  if docker info >/dev/null 2>&1; then
    echo "[OK] Docker daemon en ejecucion"
  else
    echo "[NOT RUNNING] Docker daemon no esta corriendo"
    status=1
  fi
}

check_binary "docker" "docker"

if command -v docker >/dev/null 2>&1; then
  check_docker_compose
  check_daemon
fi

if [[ "$status" -ne 0 ]]; then
  echo
  echo "Correccion minima sugerida:"
  echo "- instala Docker Desktop o Docker Engine"
  echo "- habilita el plugin de docker compose"
  echo "- inicia Docker antes de ejecutar start-session"
fi

exit "$status"
