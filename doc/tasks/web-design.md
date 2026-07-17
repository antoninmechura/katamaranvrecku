# Task: Nahrazení WordPressu statickým webem + vylepšení designu
Datum: 2026-07-17
Status: partial

## Zadání
- Nahradit WordPress na bthodweb statickým webem (MkDocs)
- Vylepšit vizuální design webu (hero sekce, karty plaveb, grafika)
- Připravit MCP server pro správu
- Navrhnout variantu s registračními formuláři

## Log

### Průzkum serveru
- bthodweb: Ubuntu 24.04, nginx 1.24, PHP 8.3-fpm, MariaDB 10.11
- WordPress v `/var/www/plavbastondou/www/` — 1,3 GB, téma Divi
- SSL Let's Encrypt platné, domény: plavbastondou.cz + seminarenamori.cz

### Fáze 1 – Nasazení statiky (hotovo)
- `web/site/` buildem MkDocs na server do `/tmp/plavba-static/`
- Setup script `setup-server.sh` spuštěn přes `ssh -t bthodweb "sudo bash /tmp/setup-server.sh"`
- WP záloha v `/var/www/plavbastondou/www_wordpress_backup`
- Nový nginx config bez PHP, jen statické soubory
- Nginx reload OK (jen ssl_stapling warning — bezvýznamný)
- Web živý na https://www.plavbastondou.cz

### Vylepšení designu (hotovo)
- Problém: výchozí MkDocs vypadal jako dokumentace, žádné fotky
- Řešení: custom `overrides/home.html` s hero sekcí, kartičkami plaveb, why sekce, kontakt
- Nový CSS `docs/stylesheets/extra.css` — oceánská paleta, responsive karty
- `index.md` používá `template: home.html`
- Build OK, náhled http://127.0.0.1:8001 potvrzen

### Otevřené věci
- Fáze 2: MCP server pro deploy (`mcp/server.py`) — TODO
- Fáze 3: Registrační formuláře (Tally.so nebo PHP endpoint) — TODO
- Fotky do webu — uživatel potřebuje nahrát vlastní fotky z plaveb
- `publish.sh` potřebuje sudo NOPASSWD na serveru pro automatický deploy

## Výsledek
Web nasazen a vizuálně vylepšen. Design má hero sekci s gradientem, karty plaveb, sekci "proč jet" a kontaktní blok. Chybí vlastní fotky a automatický deploy bez hesla.

Status: partial
