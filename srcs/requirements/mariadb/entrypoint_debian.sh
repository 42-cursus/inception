#!/bin/bash
set -exu

DB_NAME="wordpress"
DB_USER="croy"
DB_PASSWORD=change_me
DB_USER_ROOT="maplepy"
DB_PASS_ROOT=change_me

# Check if the database already exists
if [ ! -d "/var/lib/mysql/$DB_NAME" ]; then
    # Start the MySQL service
    service mysql start

#     mariadb -vu root << EOF
#     CREATE DATABASE IF NOT EXISTS $DB_NAME;
#     CREATE USER IF NOT EXISTS '$DB_USER'@'%' IDENTIFIED BY '$DB_PASSWORD';
#     GRANT ALL PRIVILEGES ON $DB_NAME .* TO '$DB_USER'@'%' IDENTIFIED BY '$DB_PASSWORD';
#     GRANT ALL PRIVILEGES ON $DB_NAME .* TO 'root'@'%' IDENTIFIED BY '$DB_PASS_ROOT';
#     ALTER USER 'root'@'localhost' IDENTIFIED BY '$DB_PASS_ROOT';
#     FLUSH PRIVILEGES;
# EOF

#     mariadb -vu root -p$DB_PASS_ROOT "FLUSH PRIVILEGES;"

    # Create the database if it doesn't exist
    mysql -e "CREATE DATABASE IF NOT EXISTS $DB_NAME;"

    # Create the user if it doesn't exist and grant privileges
    mysql -e "CREATE USER IF NOT EXISTS '$DB_USER'@'%' IDENTIFIED BY '$DB_PASSWORD';"
    mysql -e "GRANT ALL PRIVILEGES ON $DB_NAME.* TO '$DB_USER'@'%' IDENTIFIED BY '$DB_PASSWORD';"

    # Delete the root user if it exists
    mysql -e "GRANT ALL PRIVILEGES ON $DB_NAME.* TO 'root'@'%' IDENTIFIED BY '$DB_PASS_ROOT';"
    mysql -e "SET PASSWORD FOR 'root'@'localhost' = PASSWORD('$DB_PASS_ROOT');"

    # Apply changes
    mysql -e "FLUSH PRIVILEGES;"
    mariadb -vu root "CREATE DATABASE IF NOT EXISTS wordpress;"
    mariadb -vu root "FLUSH PRIVILEGES;"

    # Stop the MySQL service but wait for a few seconds before doing so
    # this avoids error `2002 (Can't connect to local MySQL server through socket '/var/run/mysqld/mysqld.sock' (2))`
    sleep 5
    service mysql stop
    # mysqladmin -u root -p$DB_PASS_ROOT shutdown
fi

# Start MariaDB
exec mysqld_safe
