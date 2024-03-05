#!/bin/bash
set -exu

# Wait for MariaDB to start
# sleep 10

DB_NAME="wordpress"
DB_USER="croy"
DB_PASSWORD=change_me
DB_USER_ROOT="maplepy"
DB_PASS_ROOT=change_me


# Create database and user if they don't exist
if [ ! -d "/var/lib/mysql/$DB_NAME" ]; then
	service mysql start

	mysql -e "CREATE DATABASE IF NOT EXISTS $DB_NAME;"
#   mysql -e "CREATE DATABASE ${WP_DB_NAME};"
	mysql -e "CREATE USER IF NOT EXISTS '$DB_USER'@'%' IDENTIFIED BY '$DB_PASSWORD';"
#	mysql -e "CREATE USER '${WP_DB_USER}'@'%' IDENTIFIED BY '${WP_DB_PASS}';"
	mysql -e "GRANT ALL PRIVILEGES ON $DB_NAME.* TO '$DB_USER'@'%' IDENTIFIED BY '$DB_PASSWORD';"

	# Remove the root user created by default and name it with DB_USER_ROOT and DB_PASS_ROOT as the password


#   mysql -e "GRANT ALL PRIVILEGES ON ${WP_DB_NAME}.* TO '${WP_DB_USER}'@'%' IDENTIFIED BY '${WP_DB_PASS}' WITH GRANT OPTION;"
	# mysql -e "GRANT ALL PRIVILEGES ON $DB_NAME.* TO 'root'@'%' IDENTIFIED BY '$DB_PASS_ROOT';"
	# mysql -e "SET PASSWORD FOR 'root' = PASSWORD('$DB_PASS_ROOT');"
	mysql -e "FLUSH PRIVILEGES;"

	service mysql stop
fi

# mariadb -v -u root << EOF
# CREATE DATABASE IF NOT EXISTS $DB_NAME;
# CREATE USER IF NOT EXISTS '$DB_USER'@'%' IDENTIFIED BY '$DB_PASSWORD';
# GRANT ALL PRIVILEGES ON $DB_NAME.* TO '$DB_USER'@'%' IDENTIFIED BY '$DB_PASSWORD';
# GRANT ALL PRIVILEGES ON $DB_NAME.* TO 'root'@'%' IDENTIFIED BY '$DB_PASS_ROOT';
# SET PASSWORD FOR 'root'@'localhost' = PASSWORD('$DB_PASS_ROOT');
# EOF

# sleep 5

# service mariadb stop

# Start MariaDB
exec mysqld_safe
