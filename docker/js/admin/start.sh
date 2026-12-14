#!/bin/bash
# Capa JS (React): clonar -> instalar dependencias -> dev (3000) o produccion (build + nginx)
CIBER_START=/root/devops/ciber/admin/start.sh
APP=/opt/app
LOG=/root/logs/js.log
mkdir -p /root/logs

load_entrypoint_ciber() {
    bash "$CIBER_START" &
}

clonar_e_instalar() {
    echo "=== Clonando $REPO_URL $(date) ===" >> $LOG
    rm -rf /tmp/repo "$APP" && mkdir -p "$APP"
    git clone "$REPO_URL" /tmp/repo >> $LOG 2>&1
    cp -r /tmp/repo/${REPO_CARPETA:-.}/. "$APP"/
    cd "$APP"
    echo "--- npm install ---" >> $LOG
    npm install >> $LOG 2>&1
}

modo_dev() {
    echo "--- Modo DESARROLLO: npm run dev en el puerto 3000 ---" >> $LOG
    exec npm run dev -- --host 0.0.0.0 --port 3000
}

modo_prod() {
    echo "--- Modo PRODUCCION: npm run build ---" >> $LOG
    npm run build >> $LOG 2>&1
    rm -rf /var/www/html/*
    cp -r "$APP"/dist/. /var/www/html/
    chown -R www-data:www-data /var/www/html
    echo "--- Web copiada a /var/www/html, arranco nginx ---" >> $LOG
    exec nginx -g "daemon off;"
}

main() {
    load_entrypoint_ciber
    sleep 8
    clonar_e_instalar
    if [ "${MODO:-prod}" = "dev" ]; then
        modo_dev
    else
        modo_prod
    fi
}

main
