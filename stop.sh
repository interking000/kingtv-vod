#!/usr/bin/env bash
# KING•TV - detiene el contenedor. Conserva la base, las grabaciones y las películas.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"
docker compose --env-file "$ROOT/.env" -f docker-compose.yml down
echo "[ok] KING•TV detenido. Los datos siguen en kingtv-data/."
