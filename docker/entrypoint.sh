#!/bin/sh
set -eu

: "${PORT:=8080}"

# Render generates a plain base64 key; Laravel expects the base64: prefix.
if [ -z "${APP_KEY:-}" ]; then
    APP_KEY="base64:$(php -r 'echo base64_encode(random_bytes(32));')"
    export APP_KEY
elif [ "${APP_KEY#base64:}" = "$APP_KEY" ]; then
    APP_KEY="base64:${APP_KEY}"
    export APP_KEY
fi

export APP_URL="${APP_URL:-${RENDER_EXTERNAL_URL:-http://localhost:${PORT}}}"

php artisan migrate --force

SEEDED="$(php -r 'require "vendor/autoload.php"; $app = require "bootstrap/app.php"; $app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap(); echo App\Models\User::count();')"

if [ "$SEEDED" = "0" ]; then
    php artisan db:seed --force
fi

exec php artisan serve --host=0.0.0.0 --port="$PORT"
