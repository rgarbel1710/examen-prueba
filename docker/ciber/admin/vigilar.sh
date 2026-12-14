#!/bin/bash
# Cada 60 segundos comprueba que solo escuchen los puertos de PUERTOS
LOG=/root/logs/puertos-$(hostname).log
while true; do
    echo "=== Revision $(date) ===" >> "$LOG"
    # puertos TCP en escucha, sin contar los internos (127.x y ::1)
    ss -tlnH | awk '$4 !~ /^(127\.|\[::1\])/ {print $4}' | sed 's/.*://' | sort -u | while read -r p; do
        case " $PUERTOS " in
            *" $p "*) echo "OK: puerto $p permitido" >> "$LOG" ;;
            *) echo "ALERTA: puerto $p no permitido" >> "$LOG" ;;
        esac
    done
    sleep 60
done
