#!/bin/bash
# deploy.sh — nasadí jednu nabídku z web/offers/ na Cloudflare Pages
# Použití:  ./deploy.sh 2028-usa        (projekt se čte z <nabídka>/.pages-project)
#           ./deploy.sh 2028-usa --dry  (jen sestaví dist a vypíše cestu)
#
# Zdroj odkazuje sdílené soubory přes ../_shared/ (funguje i při otevření z disku).
# Do dist se _shared/ zkopíruje jako shared/ a cesty se přepíšou, takže výsledná
# stránka je samostatná a URL projektu zůstává stejné.
set -euo pipefail
cd "$(dirname "$0")"

OFFER="${1:?Použití: ./deploy.sh <nabídka> [--dry]}"
OFFER="${OFFER%/}"
[ -f "$OFFER/index.html" ] || { echo "Chybí $OFFER/index.html"; exit 1; }
PROJECT="$(cat "$OFFER/.pages-project")"

DIST="$(mktemp -d)/$OFFER"
mkdir -p "$DIST"
rsync -a --exclude '.pages-project' --exclude '.DS_Store' "$OFFER/" "$DIST/"
rsync -a --exclude '.DS_Store' _shared/ "$DIST/shared/"
sed -i '' 's#\.\./_shared/#shared/#g' "$DIST/index.html"

# kontrola: každý lokální odkaz musí existovat
missing=0
for ref in $(grep -oE '(src|href)="[^"#:]+"' "$DIST/index.html" | sed -E 's/^(src|href)="//; s/"$//' | sort -u); do
  [ -e "$DIST/$ref" ] || { echo "CHYBÍ: $ref"; missing=1; }
done
for ref in $(grep -ohE 'url\([^)]+\)' "$DIST/shared/offer.css" | sed -E 's/url\(//; s/\)$//' | sort -u); do
  [ -e "$DIST/shared/$ref" ] || { echo "CHYBÍ (css): $ref"; missing=1; }
done
[ $missing -eq 0 ] || exit 1

if [ "${2:-}" = "--dry" ]; then echo "Dist: $DIST"; exit 0; fi
npx wrangler pages deploy "$DIST" --project-name "$PROJECT" --commit-dirty=true
echo "==> https://$PROJECT.pages.dev"
