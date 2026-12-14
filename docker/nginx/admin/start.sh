#!/bin/bash
# Ruta del start.sh de la capa de abajo (ciber)
CIBER_START=/root/devops/ciber/admin/start.sh

mkdir -p /root/logs

load_entrypoint_ciber() {
    # ejecuta la capa de ciber: firewall + (base: usuario + SSH)
    bash "$CIBER_START" &
}

config_nginx() {
    echo "nginx arrancado $(date)" >> /root/logs/nginx.log
    # nginx en PRIMER PLANO: es lo que mantiene vivo el contenedor
    exec nginx -g "daemon off;"
}

main() {
    load_entrypoint_ciber       # 1. capa de abajo en 2º plano
    sleep 8                     #    esperamos a que termine (firewall, usuario, SSH)
    config_nginx                # 2. nginx en primer plano
}

main