#!/bin/bash
CIBER_START=/root/devops/ciber/admin/start.sh
PGBIN=$(ls -d /usr/lib/postgresql/*/bin | head -n1)
DATA=/var/lib/postgresql/data
mkdir -p /root/logs

load_entrypoint_ciber() {
    bash "$CIBER_START" &
}

init_db() {
    mkdir -p "$DATA" /var/run/postgresql
    chown -R postgres:postgres "$DATA" /var/run/postgresql
    chmod 700 "$DATA"
    if [ ! -s "$DATA/PG_VERSION" ]; then
        echo "Creando base de datos $(date)" >> /root/logs/postgres.log
        runuser -u postgres -- "$PGBIN/initdb" -D "$DATA" >> /root/logs/postgres.log 2>&1
        echo "listen_addresses='*'" >> "$DATA/postgresql.conf"
        echo "host all all 172.31.20.0/24 scram-sha-256" >> "$DATA/pg_hba.conf"
        runuser -u postgres -- "$PGBIN/pg_ctl" -D "$DATA" -w start
        runuser -u postgres -- psql -c "CREATE USER $POSTGRES_USER WITH PASSWORD '$POSTGRES_PASSWORD';"
        runuser -u postgres -- psql -c "CREATE DATABASE $POSTGRES_DB OWNER $POSTGRES_USER;"
        runuser -u postgres -- psql -d "$POSTGRES_DB" -v usuario="$POSTGRES_USER" < /root/devops/postgres/admin/init.sql
        runuser -u postgres -- "$PGBIN/pg_ctl" -D "$DATA" -w stop
    fi
}

main() {
    load_entrypoint_ciber
    sleep 8
    init_db
    echo "postgres arrancado $(date)" >> /root/logs/postgres.log
    exec runuser -u postgres -- "$PGBIN/postgres" -D "$DATA"
}

main
