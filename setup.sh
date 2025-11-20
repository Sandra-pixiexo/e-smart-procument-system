#!/bin/bash

# Install PHP dependencies
composer install

# Generate application key
php artisan key:generate

# Set storage permissions
chmod -R 775 storage
chmod -R 775 bootstrap/cache

# Install Node.js dependencies
npm install
npm run dev

# Run database migrations
php artisan migrate --seed

# Generate storage link
php artisan storage:link
