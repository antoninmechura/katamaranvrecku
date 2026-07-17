## TASK 1 
Zadání:
v minulé session jsme navrhli web s mkdocs  jako statické .
Poběží to na serveru která má nginx a jsou tam stávající stránky na wordpress.
Chci tyto stránky vypnout - worpress a nahradit tím co děláme.
Zároveň chci aby to i hezky vypadalo. Je pro to vhodný mkdocs? 

- projdi si server bthodweb.  ssh bthodweb tě připojí je tam ssh certifikát
- pomoz mi udělat mcp server, aby jsi mohl  publikovat a spravovat tento server
- dej mi ještě další varianru webu, který ale pořád  drží markdown ale má třeba i  možnost udělat přihglašovací formulář a podobně.

---

## Návrh řešení (session 2026-07-17)

### Stav serveru bthodweb
- Ubuntu 24.04, nginx 1.24, PHP 8.3-fpm, MariaDB 10.11
- WordPress v `/var/www/plavbastondou/www/` — 1,3 GB, téma Divi
- SSL přes Let's Encrypt (certbot, platné)
- Domény: `plavbastondou.cz`, `www.plavbastondou.cz`, `seminarenamori.cz`
- nginx config: `/etc/nginx/sites-enabled/plavbastondou.cz`

### Je MkDocs vhodný?
MkDocs Material theme vypadá čistě a profesionálně, ale je dokumentační nástroj.
Formuláře nejsou nativní — řešení přes embed (Tally.so nebo Formspree).

**Dvě varianty:**
| | MkDocs Material (Track A) | Hugo (Track B) |
|---|---|---|
| Design | Dokumentační look, čistý | Plně flexibilní, marketing |
| Formuláře | Embed (Tally.so/Formspree) | Embed + vlastní PHP endpoint |
| Stav | Hotový (web/ v repozitáři) | 1–2 hodiny migrace |
| Markdown | 100% | 100% |

**Rozhodnutí:** Postupujeme s Track A (MkDocs) — je hotový, nasadit rychle.

---

## FÁZE 1 — Nasazení statického webu (✅ realizováno 2026-07-17)

**Postup:**
1. `cd web && mkdocs build` — build lokálně do `web/site/`
2. Záloha WP: `mv www www_wordpress_backup` na serveru
3. Deploy: rsync `web/site/` → `/var/www/plavbastondou/www/`
4. Úprava nginx: vyhodit PHP pravidla, přidat statické servírování
5. `nginx -t && systemctl reload nginx`

**Nginx static config** (`/etc/nginx/sites-enabled/plavbastondou.cz`):
```nginx
server {
    listen 80;
    server_name plavbastondou.cz www.plavbastondou.cz;
    return 301 https://www.plavbastondou.cz$request_uri;
}

server {
    server_name www.plavbastondou.cz plavbastondou.cz;
    root /var/www/plavbastondou/www;
    index index.html;

    location / {
        try_files $uri $uri/ /index.html;
    }

    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg|woff|woff2)$ {
        expires 30d;
        add_header Cache-Control "public, no-transform";
    }

    listen 443 ssl;
    ssl_certificate /etc/letsencrypt/live/www.plavbastondou.cz/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/www.plavbastondou.cz/privkey.pem;
    include /etc/letsencrypt/options-ssl-nginx.conf;
    ssl_dhparam /etc/letsencrypt/ssl-dhparams.pem;
    add_header Strict-Transport-Security "max-age=31536000" always;
}
```

**Publish script:** `publish.sh` v kořeni repozitáře.

---

## FÁZE 2 — MCP server pro správu (TODO)

MCP server (`mcp/server.py`) s nástroji:
- `deploy` — rsync `web/site/` → server
- `build_and_deploy` — mkdocs build + rsync
- `nginx_reload` — `nginx -t && systemctl reload nginx`
- `server_status` — nginx logy + disk space
- `backup_create` — archiv aktuálního www

---

## FÁZE 3 — Registrační formuláře (TODO)

Doporučení: **Tally.so** — bezplatný embed jako iframe do Markdown stránky.
Alternativa: PHP script `/contact.php` na serveru (PHP 8.3-fpm zůstane).
