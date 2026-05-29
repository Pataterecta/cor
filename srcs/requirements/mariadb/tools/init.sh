#!/bin/bash
set -e

MYSQL_PASSWORD="$(cat "$MYSQL_PASSWORD_FILE")"
MYSQL_ROOT_PASSWORD="$(cat "$MYSQL_ROOT_PASSWORD_FILE")"

mkdir -p /tmp
chmod 1777 /tmp

if [ ! -d "/var/lib/mysql/" ]; then
    echo "Initializing MariaDB"

    mariadb-install-db \
        --user=mysql \
        --datadir=/var/lib/mysql \
        --auth-root-authentication-method=normal
    
    cat > /tmp/init.sql <<ENDSQL
CREATE DATABASE IF NOT EXISTS ${MYSQL_DATABASE};
CREATE USER '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
GRANT ALL PRIVILEGES ON ${MYSQL_DATABASE}.* TO '${MYSQL_USER}'@'%';
SET PASSWORD FOR 'root'@'localhost' = PASSWORD('${MYSQL_ROOT_PASSWORD}');
FLUSH PRIVILEGES;
ENDSQL

    exec mysqld --user=mysql --init-file=/tmp/init.sql
else

    echo "Starting MariaDB"
    exec mysqld --user=mysql
fi
