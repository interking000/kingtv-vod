#!/usr/bin/env bash
# KING•TV - instalación completa: dependencias, dominio, contenedor y nginx.
# Uso: sudo bash install.sh
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"
ENV_FILE="$ROOT/.env"

log()  { printf '\033[1;34m[install]\033[0m %s\n' "$*"; }
ok()   { printf '\033[1;32m[ok]\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m[aviso]\033[0m %s\n' "$*"; }
die()  { printf '\033[1;31m[error]\033[0m %s\n' "$*" >&2; exit 1; }

[ "$(id -u)" -eq 0 ] || die "Ejecuta como root: sudo bash install.sh"

get_env() { grep -E "^$1=" "$ENV_FILE" 2>/dev/null | tail -1 | cut -d'=' -f2- || true; }
set_env() {
  local key="$1" value="$2"
  if grep -qE "^${key}=" "$ENV_FILE"; then
    sed -i "s|^${key}=.*|${key}=${value}|" "$ENV_FILE"
  else
    printf '%s=%s\n' "$key" "$value" >> "$ENV_FILE"
  fi
}

# ---------- 1. Dependencias ----------
log "Revisando dependencias..."
if command -v apt-get >/dev/null 2>&1; then
  apt-get update -y >/dev/null
  apt-get install -y curl openssl ca-certificates dnsutils iproute2 >/dev/null
fi
if ! command -v docker >/dev/null 2>&1; then
  log "Instalando Docker (puede tardar unos minutos)..."
  curl -fsSL https://get.docker.com | sh
fi
systemctl enable --now docker >/dev/null 2>&1 || true
if ! docker compose version >/dev/null 2>&1; then
  apt-get install -y docker-compose-plugin >/dev/null 2>&1 || die "No pude instalar 'docker compose'."
fi
command -v nginx >/dev/null 2>&1 || die "No encuentro nginx. Este servidor ya lo tiene para DTunnel; revisa la instalación."
ok "Docker y nginx listos"

# ---------- 2. Archivo .env y dominio ----------
[ -f "$ENV_FILE" ] || cp "$ROOT/.env.example" "$ENV_FILE"
chmod 600 "$ENV_FILE"

DOMAIN="$(get_env KINGTV_DOMAIN)"
if [ -z "$DOMAIN" ]; then
  [ -t 0 ] || die "Falta KINGTV_DOMAIN en .env (ejecuta install.sh en una terminal para escribirlo)."
  read -rp "Dominio para KING•TV (ej. tv2.innterking.online): " DOMAIN
fi
if ! [[ "$DOMAIN" =~ ^[a-z0-9]([a-z0-9-]*[a-z0-9])?(\.[a-z0-9]([a-z0-9-]*[a-z0-9])?)+$ ]]; then
  die "Dominio no válido: '$DOMAIN'"
fi
set_env KINGTV_DOMAIN "$DOMAIN"
ok "Dominio: $DOMAIN"

PORT="$(get_env KINGTV_PORT)"; PORT="${PORT:-8095}"
case "$PORT" in 8080|8081|8082|8083) die "El puerto $PORT es de DTunnel. Cambia KINGTV_PORT en .env.";; esac
set_env KINGTV_PORT "$PORT"

# Si el puerto ya lo usa otra cosa (y no es nuestro contenedor), no seguimos
if ss -tln | awk '{print $4}' | grep -qE "[:.]${PORT}\$"; then
  if ! docker ps --format '{{.Names}}' | grep -qx kingtv; then
    die "El puerto $PORT ya está en uso. Cambia KINGTV_PORT en .env."
  fi
fi
ok "Puerto interno $PORT libre (solo 127.0.0.1)"

# ---------- 3. Carpetas ----------
mkdir -p "$ROOT/kingtv-data"
chown 1000:1000 "$ROOT/kingtv-data"
MEDIA="$(get_env KINGTV_MEDIA_DIR)"; MEDIA="${MEDIA:-./media}"
case "$MEDIA" in ./*|/*) ;; *) MEDIA="./$MEDIA";; esac
[ -d "$MEDIA" ] || mkdir -p "$MEDIA"
ok "Carpetas de datos y de películas listas"

# ---------- 4. Contenedor ----------
log "Construyendo y arrancando KING•TV..."
bash "$ROOT/start.sh"

# ---------- 5. nginx del dominio ----------
log "Configurando nginx para $DOMAIN..."
bash "$ROOT/nginx/install-nginx.sh"

echo
ok "Instalación lista."
echo "  Panel:   https://$DOMAIN"
echo "  Token de administrador: cat $ROOT/kingtv-data/admin.token"
echo "  Para ver de nuevo los datos: sudo bash start.sh"
