#!/usr/bin/env bash
set -e

cd /var/www/html

# Create .env if not present
if [ ! -f .env ]; then
    cp .env.example .env
fi

# Generate APP_KEY if not provided via environment
if [ -z "${APP_KEY}" ] && ! grep -q "^APP_KEY=base64:" .env; then
    php artisan key:generate --force
fi

# Prepare SQLite database file if using sqlite
if [ "${DB_CONNECTION:-sqlite}" = "sqlite" ]; then
    mkdir -p database
    touch database/database.sqlite
    chmod 664 database/database.sqlite
fi

# Run migrations
php artisan migrate --force

# Seed demo data only if users table is empty
USER_COUNT=$(php -r "
require 'vendor/autoload.php';
\$app = require 'bootstrap/app.php';
\$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
try { echo App\Models\User::count(); } catch (Throwable \$e) { echo 0; }
")
if [ "${USER_COUNT}" = "0" ]; then
    php artisan db:seed --force
fi

# Cache configuration & routes for production
php artisan config:clear
php artisan route:clear
php artisan view:clear

PORT_TO_USE="${PORT:-8000}"
echo "Starting ERP Batik Madura on 0.0.0.0:${PORT_TO_USE}..."
exec php -S "0.0.0.0:${PORT_TO_USE}" -t public public/index.php
