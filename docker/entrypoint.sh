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

# Migrations only run when asked (RUN_MIGRATIONS=true, set in .env.docker-local),
# so starting the containers against the live RDS database never changes it.
if [ "${RUN_MIGRATIONS:-false}" = "true" ]; then
    php artisan migrate --force
fi

exec php-fpm
