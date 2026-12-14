#!/bin/bash

activar_puertos() {
    echo "=== Configurando firewall $(date) ===" >> /root/logs/firewall.log
    ufw --force reset
    ufw default deny incoming
    ufw default allow outgoing

    for i in ${PUERTOS}; do
        if [ -n "${RED_PERMITIDA:-}" ] && [ "$i" != "22" ]; then
            ufw allow from "$RED_PERMITIDA" to any port "$i" proto tcp
            echo "Puerto $i abierto solo desde $RED_PERMITIDA" >> /root/logs/firewall.log
        elif [ "$i" = "22" ]; then
            # SSH limitado: bloquea IPs con 6+ intentos en 30 segundos (fuerza bruta)
            ufw limit 22/tcp
            echo "Puerto 22 abierto con LIMIT (anti fuerza bruta)" >> /root/logs/firewall.log
        else
            ufw allow $i/tcp
            echo "Puerto $i abierto" >> /root/logs/firewall.log
        fi
    done

    ufw --force enable
}

verificar_puertos() {
    echo "--- Puertos escuchando ---" >> /root/logs/firewall.log
    ss -tulnp >> /root/logs/firewall.log 2>&1
    ufw status verbose >> /root/logs/firewall.log 2>&1
}
