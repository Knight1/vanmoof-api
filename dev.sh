#!/bin/bash

set -e

# Run from the repository root, no matter where the script is called from (also from inside temp_app)
cd "$(dirname "$0")"
ROOT="$(pwd)"

if ! command -v php > /dev/null 2>&1; then
    echo "PHP is not installed. Please install PHP and try again."
    exit 1
fi

# Current Laravel and Scribe need PHP 8.2+. With an older PHP, Composer quietly installs
# years-old versions that build different docs than GitHub Actions (no elements theme).
if ! php -r 'exit(version_compare(PHP_VERSION, "8.2.0", ">=") ? 0 : 1);'; then
    echo "PHP $(php -r 'echo PHP_VERSION;') is too old. Laravel and Scribe need PHP 8.2 or newer."
    exit 1
fi

# Use the composer.phar from the repo if Composer is not installed
if ! command -v composer > /dev/null 2>&1; then
    if [ -f "$ROOT/composer.phar" ]; then
        composer() { php "$ROOT/composer.phar" "$@"; }
    else
        echo "Composer is not installed. Please install Composer and try again."
        exit 1
    fi
fi

# Delete temp_app if it exists
if [ -d "temp_app" ]; then
    rm -rf temp_app
fi

# same as GitHub Actions script
composer create-project laravel/laravel temp_app --prefer-dist --quiet
cd temp_app
composer require knuckleswtf/scribe --dev
cp ../scribe.php config/scribe.php
cp -r ../.scribe .scribe
mkdir -p resources/views/vendor/scribe
cp -r ../views/. resources/views/vendor/scribe/
php artisan scribe:generate --no-extraction --verbose
# -i.bak works with both GNU sed (Linux/WSL) and BSD sed (macOS)
sed -i.bak 's|\.\./docs/|\./|g' public/docs/index.html
rm public/docs/index.html.bak

# Start a simple Python web server to serve the generated docs locally
cd public/docs
python3 -m http.server 8000
