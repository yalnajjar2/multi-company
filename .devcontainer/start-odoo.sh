#!/usr/bin/env bash
set -euo pipefail

echo "Checking Docker daemon..."
DOCKER_INIT_TRIGGERED=0
DOCKER_READY=0
for i in $(seq 1 45); do
  if docker info >/dev/null 2>&1; then
    DOCKER_READY=1
    break
  fi
  if [ "$DOCKER_INIT_TRIGGERED" -eq 0 ] && [ -x /usr/local/share/docker-init.sh ]; then
    echo "Triggering /usr/local/share/docker-init.sh..."
    sudo /usr/local/share/docker-init.sh >/dev/null 2>&1 &
    DOCKER_INIT_TRIGGERED=1
  fi
  sleep 2
done

if [ "$DOCKER_READY" -ne 1 ]; then
  echo "ERROR: Docker daemon did not become ready within 90 seconds." >&2
  exit 1
fi

cd "$(dirname "$0")/../deploy"

echo "Starting PostgreSQL..."
docker compose up -d db

echo "Waiting for PostgreSQL to accept TCP connections on 127.0.0.1..."
PG_READY=0
for i in $(seq 1 45); do
  if docker compose exec -T -e PGPASSWORD=odoo db psql -h 127.0.0.1 -U odoo -d postgres -tAc "SELECT 1" >/dev/null 2>&1; then
    PG_READY=1
    break
  fi
  sleep 2
done

if [ "$PG_READY" -ne 1 ]; then
  echo "ERROR: PostgreSQL did not become ready on TCP 127.0.0.1 within 90 seconds." >&2
  exit 1
fi

DB_EXISTS=$(docker compose exec -T -e PGPASSWORD=odoo db psql -h 127.0.0.1 -U odoo -d postgres -tAc "SELECT 1 FROM pg_database WHERE datname='odoo19';" | tr -d '[:space:]' || true)
if [ "$DB_EXISTS" != "1" ]; then
  echo "Initializing odoo19 database with all Arabic modules..."
  MODS=$(find .. -maxdepth 2 -name "__manifest__.py" -printf "%h\n" | sed 's|^\.\./||' | sort | paste -sd, -)
  docker compose run --rm odoo odoo -d odoo19 -i "$MODS" --load-language=ar_001 --stop-after-init
  echo "u=env.ref('base.user_admin'); u.write({'password':'Yahya@Odoo19','lang':'ar_001','tz':'Asia/Riyadh'}); env.cr.commit(); print('Admin configured')" | docker compose run --rm -T odoo odoo shell -d odoo19 --no-http
fi

echo "Starting Odoo 19 server on port 8069..."
docker compose up -d odoo

echo "Waiting for Odoo 19 HTTP endpoint..."
ODOO_READY=0
for i in $(seq 1 30); do
  if curl -fsS -o /dev/null http://127.0.0.1:8069/web/login; then
    ODOO_READY=1
    break
  fi
  sleep 2
done

if [ "$ODOO_READY" -ne 1 ]; then
  echo "ERROR: Odoo 19 did not respond on http://127.0.0.1:8069/web/login within 60 seconds." >&2
  docker compose logs --tail=50 odoo >&2 || true
  exit 1
fi

if [ -n "${CODESPACE_NAME:-}" ]; then
  if command -v gh >/dev/null 2>&1; then
    gh codespace ports visibility 8069:public -c "$CODESPACE_NAME" >/dev/null 2>&1 || true
  fi
  LIVE_URL="https://${CODESPACE_NAME}-8069.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN:-app.github.dev}/web/login"
else
  LIVE_URL="http://127.0.0.1:8069/web/login"
fi

echo "Odoo 19 is ready!"
echo "URL: ${LIVE_URL}"
echo "Database: odoo19"
echo "User: admin"
echo "Password: Yahya@Odoo19"
