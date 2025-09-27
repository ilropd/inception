#!/bin/bash

if [ ! -d /var/lib/mysql/${DB_NAME} ]; then
    echo "Building system database"
    mysql_install_db --user=mysql --datadir=/var/lib/mysql

    echo "Starting MariaDB in background"
    mysqld_safe --datadir=/var/lib/mysql &

    echo "Waiting for MariaDB socket..."
    until [ -S /run/mysqld/mysqld.sock ]; do
        sleep 1
    done
    
    echo "Setting root password"
    mysql -u root --execute="ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT_PWD}';"

    echo "Allow access for root from any host"
    mysql -u root --execute="ALTER USER 'root'@'%' IDENTIFIED BY '${DB_ROOT_PWD}';"

    echo "Creating database and user"
    mysql -u root -p${DB_ROOT_PWD} -e "CREATE DATABASE ${DB_NAME};"
    mysql -u root -p${DB_ROOT_PWD} -e "CREATE USER '${DB_USER}'@'%' IDENTIFIED BY '${DB_PWD}';"
    mysql -u root -p${DB_ROOT_PWD} -e "GRANT ALL PRIVILEGES ON ${DB_NAME}.* TO '${DB_USER}'@'%';"
    mysql -u root -p${DB_ROOT_PWD} -e "DELETE FROM mysql.user WHERE user = '';"
    mysql -u root -p${DB_ROOT_PWD} -e "FLUSH PRIVILEGES;"

    echo "Stopping MariaDB after setup"
    mysqladmin -u root -p${DB_ROOT_PWD} shutdown
fi
	echo "MariaDB already exist"

USER_EXISTS=$(mysql -u root -p"${DB_ROOT_PWD}" -se "SELECT EXISTS(SELECT 1 FROM mysql.user WHERE user='${DB_USER}' AND host='%');")

if [ "$USER_EXISTS" = 0 ]; then
    echo "Creating missing user: ${DB_USER}@'%'"
    mysql -u root -p"${DB_ROOT_PWD}" -e "CREATE USER '${DB_USER}'@'%' IDENTIFIED BY '${DB_PWD}';"
    mysql -u root -p"${DB_ROOT_PWD}" -e "GRANT ALL PRIVILEGES ON ${DB_NAME}.* TO '${DB_USER}'@'%';"
    mysql -u root -p"${DB_ROOT_PWD}" -e "FLUSH PRIVILEGES;"
fi
	echo "${DB_USER} already exists"

# Now start mysqld
echo "Starting MariaDB foreground"
exec mysqld_safe --datadir=/var/lib/mysql
