#!/bin/bash
BASE_START=/root/devops/base/admin/start.sh
mkdir -p /root/logs
source /root/devops/ciber/admin/makefirewall.sh

main() {
    activar_puertos
    bash "$BASE_START" &
    sleep 5
    if ! pgrep -x sshd > /dev/null; then
        echo "SSH no arrancado por la base, lo arranco desde ciber" >> /root/logs/firewall.log
        mkdir -p /var/run/sshd
        /usr/sbin/sshd
    fi
    verificar_puertos
    # vigilante de puertos en segundo plano
    bash /root/devops/ciber/admin/vigilar.sh &
}

main
tail -f /dev/null
