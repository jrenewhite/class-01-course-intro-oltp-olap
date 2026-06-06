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
repo_root="$(cd "$script_dir/.." && pwd)"
compose_file="$repo_root/demo/docker-compose.yml"
workspace_repo_root="/workspace/session"

usage() {
  echo "Uso: $(basename "$0") <activity-name>" >&2
  exit 1
}

activity_name="${1:-}"
[[ -n "$activity_name" ]] || usage

activity_dir="$repo_root/activities/$activity_name"
submission_sql="$activity_dir/submission.sql"
public_tests_dir="$activity_dir/tests/public"
private_tests_dir="$activity_dir/tests/private"
actual_dir="$activity_dir/actual"
actual_csv="$actual_dir/output.csv"
public_expected_csv="$public_tests_dir/expected.csv"
private_expected_csv="$private_tests_dir/expected.csv"
input_sql="$public_tests_dir/input.sql"
test_scope="${ACTIVITY_TEST_SCOPE:-public}"
database_url="${DATABASE_URL:-postgresql://developer:developer@postgres:5432/advanced_databases}"
submission_sql_container="$workspace_repo_root/activities/$activity_name/submission.sql"
input_sql_container="$workspace_repo_root/activities/$activity_name/tests/public/input.sql"
combined_sql="$(mktemp "$activity_dir/.run-activity.XXXX.sql")"
combined_sql_container="$workspace_repo_root/activities/$activity_name/$(basename "$combined_sql")"

if command -v docker >/dev/null 2>&1; then
  psql_cmd=(docker compose -f "$compose_file" exec -T workspace psql -v ON_ERROR_STOP=1 -X -q "$database_url")
  combined_sql_target="$combined_sql_container"
else
  psql_cmd=(psql -v ON_ERROR_STOP=1 -X -q "$database_url")
  combined_sql_target="$combined_sql"
fi

cleanup() {
  rm -f "$combined_sql"
}
trap cleanup EXIT

normalize_file() {
  tr -d '\r' < "$1"
}

if [[ ! -d "$activity_dir" ]]; then
  echo "ERROR: no existe la actividad '$activity_name'." >&2
  exit 1
fi

if [[ ! -f "$submission_sql" ]]; then
  echo "ERROR: falta '$submission_sql'." >&2
  exit 1
fi

if [[ ! -s "$submission_sql" ]]; then
  echo "ERROR: '$submission_sql' esta vacio." >&2
  exit 1
fi

if [[ "$test_scope" != "public" && "$test_scope" != "private" ]]; then
  echo "ERROR: ACTIVITY_TEST_SCOPE debe ser 'public' o 'private'." >&2
  exit 1
fi

mkdir -p "$actual_dir"

: > "$combined_sql"
if [[ -f "$input_sql" && -s "$input_sql" ]]; then
  cat "$input_sql" > "$combined_sql"
  printf '\n' >> "$combined_sql"
fi
cat "$submission_sql" >> "$combined_sql"

# TODO: agregar setup especifico de cada sesion cuando haga falta.
if ! "${psql_cmd[@]}" --csv -f "$combined_sql_target" > "$actual_csv"; then
  echo "ERROR: el SQL de '$activity_name' fallo dentro de psql." >&2
  exit 1
fi

if [[ "$test_scope" == "private" ]]; then
  if [[ ! -f "$private_expected_csv" ]]; then
    echo "ERROR: se pidio validacion privada, pero no existe '$private_expected_csv'." >&2
    exit 1
  fi

  if ! diff -u <(normalize_file "$private_expected_csv") <(normalize_file "$actual_csv"); then
    echo "ERROR: la salida no coincide con el expected privado." >&2
    exit 1
  fi
elif [[ -f "$public_expected_csv" ]]; then
  if ! diff -u <(normalize_file "$public_expected_csv") <(normalize_file "$actual_csv"); then
    echo "ERROR: la salida no coincide con el expected publico." >&2
    exit 1
  fi
else
  python3 - "$actual_csv" <<'PY'
import csv
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
if not path.exists() or path.stat().st_size == 0:
    raise SystemExit("ERROR: no se genero salida CSV.")

with path.open(newline="", encoding="utf-8") as fh:
    try:
        rows = list(csv.reader(fh))
    except csv.Error as exc:
        raise SystemExit(f"ERROR: la salida no tiene formato CSV valido: {exc}")

if not rows:
    raise SystemExit("ERROR: la salida CSV esta vacia.")
PY
fi

echo "OK: $activity_name -> $actual_csv"
