#!/bin/bash
set -e

MYSQL_PASSWORD="$(cat "$MYSQL_PASSWORD_FILE")"
WP_ADMIN_PASSWORD="$(cat "$WP_ADMIN_PASSWORD_FILE")"
WP_USER_PASSWORD="$(cat "$WP_USER_PASSWORD_FILE")"

cd /var/www/html
echo "Initializing Wordpress"

if [ ! -f "wp-config.php" ]; then
    echo "removing root(workdir) for the first intallation of Wordpress"
    find . -mindepth 1 -delete

    echo "Downloading WordPress"
    wp core download --allow-root --version=6.8.5

    echo "Creating config.php files"

    echo "MYSQL_DATABASE=[$MYSQL_DATABASE]"
    echo "MYSQL_USER=[$MYSQL_USER]"
    echo "MYSQL_HOST=[$MYSQL_HOST]"
    MYSQL_PASSWORD="$(cat "$MYSQL_PASSWORD_FILE")"
    echo "MYSQL_PASSWORD length=[${#MYSQL_PASSWORD}]"

    wp config create \
        --dbname="$MYSQL_DATABASE" \
        --dbuser="$MYSQL_USER" \
        --dbpass="$MYSQL_PASSWORD" \
        --dbhost="$MYSQL_HOST" \
        --allow-root
    
    echo "Installing WordPress"
    wp core install \
        --url="https://$DOMAIN_NAME" \
        --title="Inception" \
        --admin_user="$WP_ADMIN_USER" \
        --admin_password="$WP_ADMIN_PASSWORD" \
        --admin_email="$WP_ADMIN_EMAIL" \
        --allow-root
    
    echo "Creating WordPress user"
    wp user create \
        "$WP_USER" \
        "$WP_USER_EMAIL" \
        --user_pass="$WP_USER_PASSWORD" \
        --role=author \
        --allow-root
    
    echo "Setting Ownership on WordPress files"
    chown -R www-data:www-data /var/www/html
else
    echo "WordPress is already installed"
fi

exec /usr/sbin/php-fpm8.2 -F