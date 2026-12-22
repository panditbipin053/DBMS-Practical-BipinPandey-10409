#!/usr/bin/env bash
# Usage: ./run_all.sh  (runs every script and saves output as text)
cd "$(dirname "$0")"
DB=${DB:-dbms_practical}
createdb "$DB" 2>/dev/null
for f in Unit_*/*.sql; do
  out="$(dirname "$f")/outputs/$(basename "$f" .sql).txt"
  psql -d "$DB" -a -f "$f" > "$out" 2>&1
  echo "Saved $out"
done
