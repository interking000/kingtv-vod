#!/usr/bin/env bash
# KING•TV - publica el dominio de .env en el nginx del servidor (el que ya usa DTunnel).
# No abre puertos nuevos: añade un bloque 'server' para KINGTV_DOMAIN.
# Uso: sudo bash nginx/install-nginx.sh
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/.." && pwd)"
ENV_FILE="$ROOT/.env"
SITE=/etc/nginx/sites-available/kingtv.conf
LINK=/etc/nginx/sites-enabled/kingtv.conf

log() { printf '\033[1;34m[nginx]\033[0m %s\n' "$*"; }
ok()  { printf '\033[1;32m[ok]\033[0m %s\n' "$*"; }
die() { printf '\033[1;31m[error]\033[0m %s\n' "$*" >&2; exit 1; }

[ "$(id -u)" -eq 0 ] || die "Ejecuta como root: sudo bash nginx/install-nginx.sh"
[ -f "$ENV_FILE" ] || die "No existe .env. Ejecuta primero: sudo bash install.sh"
command -v nginx >/dev/null 2>&1 || die "nginx no está instalado."

get_env() { grep -E "^$1=" "$ENV_FILE" | tail -1 | cut -d'=' -f2- || true; }
DOMAIN="$(get_env KINGTV_DOMAIN)"
PORT="$(get_env KINGTV_PORT)"; PORT="${PORT:-8095}"
CERT="$(get_env KINGTV_CERT)"; CERT="${CERT:-/root/DTunnel/nginx/fullchain.pem}"
KEY="$(get_env KINGTV_KEY)";   KEY="${KEY:-/root/DTunnel/nginx/privkey.pem}"

[ -n "$DOMAIN" ] || die "KINGTV_DOMAIN está vacío en .env."
[[ "$DOMAIN" =~ ^[a-z0-9]([a-z0-9-]*[a-z0-9])?(\.[a-z0-9]([a-z0-9-]*[a-z0-9])?)+$ ]] || die "Dominio no válido: $DOMAIN"
[ -f "$CERT" ] && [ -f "$KEY" ] || die "No encuentro el certificado ($CERT) o la clave ($KEY)."

# 1) El dominio no puede estar ya publicado por otro bloque (choque con DTunnel u otro sitio)
if grep -rIl --exclude="kingtv.conf" -E "server_name[^;]*\b${DOMAIN//./\\.}\b" /etc/nginx 2>/dev/null | grep -q .; then
  die "$DOMAIN ya está configurado en otro sitio de nginx. Revisa /etc/nginx antes de seguir."
fi

# 2) El certificado debe cubrir el dominio (exacto o comodín)
BASE="${DOMAIN#*.}"
if ! openssl x509 -in "$CERT" -noout -text | grep -qF -e "DNS:$DOMAIN" -e "DNS:*.$BASE"; then
  die "El certificado no cubre $DOMAIN. Crea un certificado para él (Cloudflare Origin o Let's Encrypt) y pon sus rutas en KINGTV_CERT y KINGTV_KEY."
fi
ok "Certificado válido para $DOMAIN"

# 3) Aviso si el DNS no apunta a este servidor (Cloudflare u otra IP)
IP_SERVIDOR="$(ip -4 route get 1.1.1.1 2>/dev/null | awk '{for(i=1;i<=NF;i++) if($i=="src") print $(i+1)}' | head -1)"
DNS="$(dig +short "$DOMAIN" | tail -1 || true)"
[ -n "$DNS" ] && log "DNS de $DOMAIN: $DNS (este servidor: ${IP_SERVIDOR:-desconocido})"

# 4) Bloque nginx: proxy a KING•TV en 127.0.0.1
cat > "$SITE" << CONF
# KING•TV - $DOMAIN (generado por nginx/install-nginx.sh)
server {
    listen 80;
    listen 443 ssl http2;
    server_name ${DOMAIN};

    ssl_certificate     ${CERT};
    ssl_certificate_key ${KEY};
    ssl_protocols       TLSv1.2 TLSv1.3;

    client_max_body_size 2g;

    location / {
        proxy_pass http://127.0.0.1:${PORT};
        proxy_http_version 1.1;
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
        proxy_set_header CF-Connecting-IP \$http_cf_connecting_ip;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection "upgrade";
        proxy_buffering off;
        proxy_read_timeout 600s;
        proxy_send_timeout 600s;
    }
}
CONF
ln -sf "$SITE" "$LINK"

# 5) Probar antes de recargar: si falla, se quita el bloque y no se toca nada más
if ! nginx -t >/tmp/kingtv-nginx-test.log 2>&1; then
  rm -f "$LINK"
  cat /tmp/kingtv-nginx-test.log >&2
  die "La configuración de nginx no pasó la prueba. Se quitó el bloque de KING•TV."
fi
systemctl reload nginx
ok "nginx publica $DOMAIN -> 127.0.0.1:$PORT (sin cambiar los puertos de DTunnel)"
