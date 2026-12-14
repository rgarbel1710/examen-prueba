#!/bin/bash

# Configura SSH: permite root login, fija el puerto 22,
# prepara authorized_keys del usuario y lanza sshd en background
config_ssh(){
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config
    sed -i 's/#Port 22/Port 22/' /etc/ssh/sshd_config

    if [ ! -d /home/${USUARIO}/.ssh ]; then
        mkdir /home/${USUARIO}/.ssh
        # solo copia la clave si existe (si no, el arranque se paraba aqui)
        if [ -f /root/datos/id_rsa.pub ]; then
            cat /root/datos/id_rsa.pub >> /home/${USUARIO}/.ssh/authorized_keys
        fi
    fi

    # /etc/init.d/ssh start &
    exec /usr/sbin/sshd -D &   # dejar el ssh en background (2plano)
}

# Añade al usuario privilegios de sudo completos
config_sudoers(){
    if [ -f /etc/sudoers ]; then
        # comprobar que el ${USUARIO} No existe
        echo "${USUARIO} ALL=(ALL:ALL) ALL" >> /etc/sudoers
    fi
}
