#!/bin/bash
# publish.sh — build MkDocs a deploy na bthodweb
# Použití: ./publish.sh
# Požaduje: sudo NOPASSWD pro rsync+chown — viz setup-server.sh

set -e

REMOTE="bthodweb"
REMOTE_DIR="/var/www/plavbastondou/www"

echo "==> Synchronizuji obsah z trips/ do web/docs/plavby/ ..."
cp trips/2026-10-23-chlapy.md            web/docs/plavby/2026-10-23-chlapy.md
cp trips/2026-10-30-smisena.md           web/docs/plavby/2026-10-30-smisena.md
cp trips/2026-11-08-kamaradi.md          web/docs/plavby/2026-11-08-kamaradi.md
cp trips/2026-06-13-mamma-mia-sporady.md web/docs/plavby/2026-06-13-sporady.md
cp lod/soulmate.md                       web/docs/lod/soulmate.md

echo "==> Build ..."
cd web && mkdocs build --quiet && cd ..

echo "==> Deploy na $REMOTE ..."
rsync -avz --delete web/site/ "$REMOTE:/tmp/plavba-static/"
ssh "$REMOTE" "sudo rsync -a --delete /tmp/plavba-static/ $REMOTE_DIR/ && sudo chown -R www-data:www-data $REMOTE_DIR"

echo "==> Hotovo! https://www.plavbastondou.cz"
