#!/usr/bin/env bash
# KING•TV - construye (si hace falta) y arranca el contenedor. Espera a que esté sano.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"
ENV_FILE="$ROOT/.env"

log() { printf '\033[1;34m[start]\033[0m %s\n' "$*"; }
ok()  { printf '\033[1;32m[ok]\033[0m %s\n' "$*"; }
die() { printf '\033[1;31m[error]\033[0m %s\n' "$*" >&2; exit 1; }

[ -f "$ENV_FILE" ] || die "No existe .env. Ejecuta primero: sudo bash install.sh"
docker info >/dev/null 2>&1 || die "Docker no está corriendo: systemctl status docker"

get_env() { grep -E "^$1=" "$ENV_FILE" | tail -1 | cut -d'=' -f2- || true; }
PORT="$(get_env KINGTV_PORT)"; PORT="${PORT:-8095}"

log "Descargando la imagen de KING•TV..."
docker compose --env-file "$ENV_FILE" -f docker-compose.yml pull
log "Arrancando..."
docker compose --env-file "$ENV_FILE" -f docker-compose.yml up -d

log "Esperando a que KING•TV responda..."
DEADLINE=$(( $(date +%s) + 240 ))
until curl -fsS -m 3 "http://127.0.0.1:${PORT}/api/v1/health" >/dev/null 2>&1; do
  state="$(docker inspect -f '{{.State.Status}}' kingtv 2>/dev/null || echo missing)"
  if [ "$state" != "running" ]; then
    docker logs --tail 40 kingtv 2>&1 || true
    die "KING•TV no arrancó (estado: $state). Revisa los logs de arriba."
  fi
  [ "$(date +%s)" -lt "$DEADLINE" ] || die "Tiempo agotado esperando a KING•TV."
  sleep 4
done
ok "KING•TV responde en 127.0.0.1:${PORT}"

if [ -f "$ROOT/kingtv-data/admin.token" ]; then
  echo "  Token de administrador: $(cat "$ROOT/kingtv-data/admin.token")"
fi
