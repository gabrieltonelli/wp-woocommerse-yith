#!/usr/bin/env bash
set -e

echo "Waiting for MySQL..."
until wp db check --path=/var/www/html --quiet; do
  sleep 2
done
echo "MySQL is ready."

# Check if WordPress is already installed
if ! wp core is-installed --path=/var/www/html; then
  echo "Installing WordPress..."
  wp core install \
    --path=/var/www/html \
    --url="http://localhost:8000" \
    --title="Be WordPress Store" \
    --admin_user="admin" \
    --admin_password="admin123" \
    --admin_email="admin@example.com" \
    --skip-email
else
  echo "WordPress is already installed."
fi

echo "Installing and activating WooCommerce..."
wp plugin install woocommerce --activate --path=/var/www/html

echo "✅ WordPress and WooCommerce are ready!"
