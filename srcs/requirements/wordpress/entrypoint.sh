#!/bin/sh
set -exu

# DB_HOST="mariadb"
# DB_NAME="wordpress"
# DB_USER="croy"
# DB_PASSWORD=change_me
# WP_USER_EMAIL="croy@noreply42.invalid"
# DB_PASS_ROOT=change_me
# DOMAIN_NAME="localhost"
# WP_TITLE="Inception"
# WP_ADMIN_USER="maplepy"
# WP_ADMIN_PASSWORD=change_me
# WP_ADMIN_EMAIL="croy@noreply42.invalid"


while ! mariadb -h$DB_HOST -u$DB_USER -p$DB_PASSWORD $DB_NAME >/dev/null 2>&1; do
    sleep 3
done

if [ ! -f "/var/www/html/index.php" ]; then
    wp core download
    wp config create --dbname=$DB_NAME --dbuser=$DB_USER --dbpass=$DB_PASSWORD --dbhost=$DB_HOST --dbcharset="utf8" --dbcollate="utf8_general_ci"
    wp core install --url=$DOMAIN_NAME --title=$WP_TITLE --admin_user=$WP_ADMIN_USER --admin_password=$WP_ADMIN_PASSWORD --admin_email=$WP_ADMIN_EMAIL
    # wp core install --url=$DOMAIN_NAME/wordpress --title=$WP_TITLE --admin_user=$WP_ADMIN_USER --admin_password=$WP_ADMIN_PASSWORD --admin_email=$WP_ADMIN_EMAIL
    wp user create $DB_USER $WP_USER_EMAIL --role=author --user_pass=$DB_PASSWORD
    wp theme install twentyseventeen --activate
    # wp theme install variations --activate
    # wp theme install vertice --activate
    # wp theme install hello-elementor --activate
    # wp theme install inspiro --activate
    wp plugin update --all
fi

php-fpm7 --nodaemonize
