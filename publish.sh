#!/bin/bash
# Publikace webu na plavbastondou.cz
# Použití: ./publish.sh

set -e

# Načti konfiguraci
SERVER_USER="${SERVER_USER:-}"
SERVER_HOST="${SERVER_HOST:-plavbastondou.cz}"
SERVER_PATH="${SERVER_PATH:-/var/www/plavbastondou.cz/}"

if [ -z "$SERVER_USER" ]; then
  echo "Nastav SERVER_USER v prostředí nebo v souboru .env"
  echo "Příklad: SERVER_USER=tonda ./publish.sh"
  exit 1
fi

echo "==> Synchronizuji obsah z trips/ do web/docs/plavby/ ..."
cp trips/2026-10-23-chlapy.md     web/docs/plavby/2026-10-23-chlapy.md
cp trips/2026-10-30-smisena.md    web/docs/plavby/2026-10-30-smisena.md
cp trips/2026-06-13-mamma-mia-sporady.md web/docs/plavby/2026-06-13-sporady.md
cp lod/soulmate.md                web/docs/lod/soulmate.md
cp lod/tym.md                     web/docs/lod/tym.md

echo "==> Sestavuji web ..."
cd web
mkdocs build --quiet

echo "==> Nahrávám na ${SERVER_HOST} ..."
rsync -avz --delete site/ "${SERVER_USER}@${SERVER_HOST}:${SERVER_PATH}"

echo "==> Hotovo! Web je na https://www.plavbastondou.cz/"
