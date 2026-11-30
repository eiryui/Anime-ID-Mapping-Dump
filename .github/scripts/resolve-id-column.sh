#!/usr/bin/env bash
# Prints the ID column of a public table (argument 1).
# ID_COLUMN wins; otherwise the first primary-key column; otherwise "id".
set -euo pipefail
table="$1"
c="${ID_COLUMN:-}"
if [ -z "$c" ]; then
  c=$(psql "$DATABASE_URL" -X -Atq -v qt="public.\"$table\"" 2>/dev/null <<'SQL'
select a.attname
from pg_index i
join pg_attribute a on a.attrelid = i.indrelid and a.attnum = any (i.indkey)
where i.indrelid = :'qt'::regclass and i.indisprimary
order by array_position(i.indkey::int2[], a.attnum)
limit 1;
SQL
  ) || c=""
  c="${c:-id}"
fi
[[ "$c" =~ ^[A-Za-z0-9_]+$ ]] || { echo "::error::Bad ID column name: '$c'. Set the ID_COLUMN variable." >&2; exit 1; }
echo "$c"
