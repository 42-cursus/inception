#!/bin/bash
set -exu

DB_NAME="wordpress"
DB_USER="croy"
DB_PASSWORD=change_me
DB_PASS_ROOT=change_me

# Check if the database already exists
if [ ! -d "/var/lib/mysql/$DB_NAME" ]; then
    # Start the MySQL service
    # service mysql start

    # initialize the database
    mysql_install_db --basedir=/usr --datadir=/var/lib/mysql --user=mysql --rpm > /dev/null

    mysqld --user=mysql --bootstrap << EOF
    USE mysql;
    FLUSH PRIVILEGES;
    DELETE FROM mysql.user WHERE user = '';
    DROP DATABASE IF EXISTS test;
    DELETE FROM mysql.db WHERE Db='test';
    DELETE FROM mysql.user WHERE User='root' AND Host NOT IN ('localhost', '127.0.0.1', '::1');
    ALTER USER 'root'@'localhost' IDENTIFIED BY '$DB_PASS_ROOT';

    CREATE DATABASE IF NOT EXISTS $DB_NAME;
    CREATE USER IF NOT EXISTS '$DB_USER'@'%' IDENTIFIED BY '$DB_PASSWORD';
    GRANT ALL PRIVILEGES ON $DB_NAME.* TO '$DB_USER'@'%';

    FLUSH PRIVILEGES;
EOF
    # USE mysql; <- select the database
    # FLUSH PRIVILEGES; <- apply changes
    # DELETE FROM mysql.user WHERE user = ''; <- delete empty users
    # DROP DATABASE IF EXISTS test; <- delete the test database
    # DELETE FROM mysql.db WHERE Db='test'; <- delete the test database
    # DELETE FROM mysql.user WHERE User='root' AND Host NOT IN ('localhost', '
    # ALTER USER 'root'@'localhost' IDENTIFIED BY '$DB_PASS_ROOT'; <- change the root password
    # CREATE DATABASE IF NOT EXISTS $DB_NAME; <- create the database
    # CREATE USER IF NOT EXISTS '$DB_USER'@'%' IDENTIFIED BY '$DB_PASSWORD'; <- create the user
    # GRANT ALL PRIVILEGES ON $DB_NAME.* TO '$DB_USER'@'%'; <- grant privileges to the user
    # FLUSH PRIVILEGES; <- apply changes

    # # Stop the MySQL service but wait for a few seconds before doing so
    # # this avoids error `2002 (Can't connect to local MySQL server through socket '/var/run/mysqld/mysqld.sock' (2))`
    # sleep 5
    # service mysql stop
fi

sed -i "s|skip-networking|# skip-networking|g" /etc/my.cnf.d/mariadb-server.cnf
sed -i "s|.*bind-address\s*=.*|bind-address=0.0.0.0|g" /etc/my.cnf.d/mariadb-server.cnf

# Start MariaDB
exec mysqld_safe
