#!/bin/sh
# Rebuild pms.db from the SQL files (run on any Mac after git pull)
cd "$(dirname "$0")"
rm -f pms.db
sqlite3 pms.db < 01_schema.sql
sqlite3 pms.db < 02_seed.sql
echo "pms.db rebuilt"
