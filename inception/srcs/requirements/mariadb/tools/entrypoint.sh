#!/bin/sh
set -eu

DB_PASSWORD="$(cat /run/secrets/db_password)"
DB_ROOT_PASSWORD="$(cat /run/secrets/db_root_password)"

if [ ! -f /var/lib/mysql/.inception_done ]; then
    if [ ! -d /var/lib/mysql/mysql ]; then
        mariadb-install-db --user=1000 --datadir=/var/lib/mysql --skip-test-db >/dev/null
    fi
    mariadbd --user=1000 --bootstrap <<EOF
FLUSH PRIVILEGES;
DELETE FROM mysql.global_priv WHERE User='';
CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;
CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${DB_PASSWORD}';
GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO '${MYSQL_USER}'@'%';
ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT_PASSWORD}';
FLUSH PRIVILEGES;
EOF
    touch /var/lib/mysql/.inception_done
fi

exec "$@"

mariadbd --user=1000
