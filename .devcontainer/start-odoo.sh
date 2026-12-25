#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/../deploy"

echo "Starting PostgreSQL..."
docker compose up -d db

echo "Waiting for PostgreSQL to be ready..."
for i in $(seq 1 30); do
  if docker compose exec -T db pg_isready -U odoo >/dev/null 2>&1; then
    break
  fi
  sleep 2
done

DB_EXISTS=$(docker compose exec -T db psql -U odoo -d postgres -tAc "SELECT 1 FROM pg_database WHERE datname='odoo19';" || true)
if [ "$DB_EXISTS" != "1" ]; then
  echo "Initializing odoo19 database with all 16 Arabic modules..."
  MODS=$(ls ../*/__manifest__.py | xargs -n1 dirname | xargs -n1 basename | paste -sd,)
  docker compose run --rm odoo odoo -d odoo19 -i "$MODS" --load-language=ar_001 --stop-after-init
  echo "u=env.ref('base.user_admin'); u.write({'password':'Yahya@Odoo19','lang':'ar_001','tz':'Asia/Riyadh'}); env.cr.commit(); print('Admin configured')" | docker compose run --rm -T odoo odoo shell -d odoo19 --no-http
fi

echo "Starting Odoo 19 server on port 8069..."
docker compose up -d odoo
echo "Odoo 19 is ready on port 8069!"
