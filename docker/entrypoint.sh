#!/bin/sh
set -eu

cd /var/www/html

if [ ! -f .env ]; then
    cp .env.example .env
fi

if ! grep -q '^APP_KEY=base64:' .env; then
    php artisan key:generate --force
fi

if [ "${DB_CONNECTION:-}" = "sqlite" ]; then
    touch database/database.sqlite
fi

php artisan config:clear

# After a PC/Docker restart the app can start before MySQL is ready. Wait for the
# database (up to ~3 minutes) instead of crashing, so nginx does not answer 502.
if [ "${DB_CONNECTION:-}" = "mysql" ] && [ -n "${DB_HOST:-}" ]; then
    i=0
    until php -r '$h=getenv("DB_HOST");$p=getenv("DB_PORT")?:3306;$s=@fsockopen($h,(int)$p,$e,$m,2);exit($s?0:1);'; do
        i=$((i+1))
        if [ "$i" -ge 90 ]; then echo "Database $DB_HOST not reachable, giving up"; exit 1; fi
        echo "Waiting for database $DB_HOST..."
        sleep 2
    done
fi

# Migrations only run when asked (RUN_MIGRATIONS=true, set in .env.docker-local),
# so starting the containers against the live RDS database never changes it.
if [ "${RUN_MIGRATIONS:-false}" = "true" ]; then
    php artisan migrate --force
fi

exec php-fpm
