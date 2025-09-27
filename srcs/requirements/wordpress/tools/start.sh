#!/bin/bash
set -e

echo "Waiting for MariaDB to be available..."
until mysql -h"${DB_HOST}" -u"${DB_USER}" -p"${DB_PWD}" -e "SELECT 1;" &> /dev/null
do
    echo "MariaDB is unavailable - sleeping"
    sleep 2
done
echo "MariaDB is up - continuing"

cd /var/www/html

if [ -f wp-config.php ]; then
    echo "WordPress is already installed."
else
    echo "Downloading WordPress..."
    wp core download --allow-root

    echo "Creating wp-config.php..."
    wp config create \
        --dbname="$DB_NAME" \
        --dbuser="$DB_USER" \
        --dbpass="$DB_PWD" \
        --dbhost="$DB_HOST" \
        --skip-check \
        --allow-root

    echo "Injecting security keys..."
    wp config set AUTH_KEY "$AUTH_KEY" --allow-root
    wp config set SECURE_AUTH_KEY "$SECURE_AUTH_KEY" --allow-root
    wp config set LOGGED_IN_KEY "$LOGGED_IN_KEY" --allow-root
    wp config set NONCE_KEY "$NONCE_KEY" --allow-root

    echo "Installing WordPress..."
    wp core install \
        --url="$DOMAIN_NAME" \
        --title="Your WordPress Site" \
        --admin_user="$WP_ADMIN" \
        --admin_password="$WP_ADMIN_PWD" \
        --admin_email="$WP_ADMIN_EMAIL" \
        --skip-email \
        --allow-root

    echo "Creating secondary user..."
    wp user create "$WP_USER" "$WP_USER_EMAIL" \
        --role=contributor \
        --user_pass="$WP_USER_PWD" \
        --allow-root

    echo "Give permission for instalaation / deleting of plugions"
    wp config set FS_METHOD direct --allow-root

    echo "Install and configurate redis cache"
    wp config set WP_CACHE true --raw --allow-root
    wp config set WP_REDIS_CACHE true --raw --allow-root
    wp config set WP_REDIS_HOST redis --allow-root
    wp config set WP_REDIS_PORT 6379 --raw --allow-root
    wp config set WP_REDIS_PREFIX "${DOMAIN_NAME}" --allow-root
    wp config set WP_REDIS_DATABASE 0 --raw --allow-root 
    wp config set WP_REDIS_CLIENT phpredis --allow-root

    echo "Enabling WP debug logging..."
    wp config set WP_DEBUG true --raw --allow-root
    wp config set WP_DEBUG_LOG true --raw --allow-root
    wp config set WP_DEBUG_DISPLAY false --raw --allow-root

    wp plugin install redis-cache --activate --allow-root
    wp plugin update --all --allow-root
    wp redis enable --allow-root

    echo "Activating default theme..."
    wp theme install twentytwentythree --activate --allow-root

    echo "WordPress setup completed successfully."
fi

echo "Fixing permissions for wp-content..."
chown -R www-data:www-data /var/www/html/wp-content
chmod -R 755 /var/www/html/wp-content

echo "Ensuring PHP error_log is pointed to debug.log..."
sed -i 's|^;error_log =.*|error_log = /var/www/html/wp-content/debug.log|' /etc/php/7.4/fpm/php.ini

if ! pgrep php-fpm > /dev/null; then
  echo "Starting PHP-FPM..."
  php-fpm7.4 -F
else
  echo "PHP-FPM is already running."
fi
