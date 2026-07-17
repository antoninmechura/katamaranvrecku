#!/bin/bash
# Jednorázový setup: záloha WP, nasazení statiky, nový nginx config
# Spusť: ssh bthodweb "sudo bash -s" < setup-server.sh

set -e

echo "=== 1. Záloha WordPress ==="
if [ -d /var/www/plavbastondou/www_wordpress_backup ]; then
    echo "Záloha už existuje, přeskakuji."
else
    mv /var/www/plavbastondou/www /var/www/plavbastondou/www_wordpress_backup
    echo "WordPress přesunut do www_wordpress_backup"
fi

echo "=== 2. Nový web root ==="
mkdir -p /var/www/plavbastondou/www
cp -r /tmp/plavba-static/. /var/www/plavbastondou/www/
chown -R www-data:www-data /var/www/plavbastondou/www
echo "Statické soubory nasazeny"

echo "=== 3. Nginx config ==="
cp /etc/nginx/sites-enabled/plavbastondou.cz /etc/nginx/sites-enabled/plavbastondou.cz.bak
cp /tmp/nginx-plavba.conf /etc/nginx/sites-enabled/plavbastondou.cz
echo "Config aktualizován"

echo "=== 4. Test a reload nginx ==="
nginx -t && systemctl reload nginx
echo "Nginx reloaded"

echo "=== HOTOVO ==="
echo "Web běží na https://www.plavbastondou.cz"
