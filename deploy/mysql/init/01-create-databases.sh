#!/usr/bin/env bash
set -euo pipefail

mysql --protocol=socket -uroot -p"${MYSQL_ROOT_PASSWORD}" <<-EOSQL
    CREATE DATABASE IF NOT EXISTS auth_db;
    CREATE DATABASE IF NOT EXISTS vehicle_db;
    CREATE DATABASE IF NOT EXISTS trip_db;
    CREATE DATABASE IF NOT EXISTS maintenance_db;
    CREATE USER IF NOT EXISTS 'logifleet'@'%' IDENTIFIED BY '${MYSQL_APP_PASSWORD}';
    GRANT ALL PRIVILEGES ON auth_db.* TO 'logifleet'@'%';
    GRANT ALL PRIVILEGES ON vehicle_db.* TO 'logifleet'@'%';
    GRANT ALL PRIVILEGES ON trip_db.* TO 'logifleet'@'%';
    GRANT ALL PRIVILEGES ON maintenance_db.* TO 'logifleet'@'%';
    FLUSH PRIVILEGES;
EOSQL
