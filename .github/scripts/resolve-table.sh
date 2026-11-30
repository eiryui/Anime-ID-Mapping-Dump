#!/usr/bin/env bash
# Prints the name of the "main" table (no schema). Used by the status and sample workflows.
# Env: DATABASE_URL, MAIN_TABLE (optional). Without MAIN_TABLE it picks the public table
# with the most rows (planner statistics), so set MAIN_TABLE if that guess is wrong.
set -euo pipefail
t="${MAIN_TABLE:-}"
if [ -z "$t" ]; then
  t=$(psql "$DATABASE_URL" -X -Atq -c \
    "select relname from pg_stat_user_tables where schemaname = 'public' order by n_live_tup desc, relname limit 1")
fi
[[ "$t" =~ ^[A-Za-z0-9_]+$ ]] || { echo "::error::Bad or missing main table name: '$t'. Set the MAIN_TABLE variable." >&2; exit 1; }
echo "$t"
