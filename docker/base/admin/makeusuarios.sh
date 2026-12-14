#!/bin/bash

check_home() {
    if [ -d "/home/${USUARIO}" ]; then
        echo "El directorio /home/${USUARIO} existe" >> "$LOGS"
        return 1
    else
        echo "El directorio /home/${USUARIO} NO existe" >> "$LOGS"
        return 0
    fi
}

check_user() {
    if grep -q "^${USUARIO}:" /etc/passwd; then
        echo "El usuario ${USUARIO} existe en /etc/passwd" >> "$LOGS"
        return 1
    else
        echo "El usuario ${USUARIO} NO existe en /etc/passwd" >> "$LOGS"
        return 0
    fi
}

User() {
    check_user
    local user_exists=$?

    check_home
    local home_exists=$?

    if [ $user_exists -eq 0 ] && [ $home_exists -eq 0 ]; then
        useradd -m -d "/home/${USUARIO}" -s /bin/bash "${USUARIO}"
        echo "${USUARIO}:${PASSWORD}" | chpasswd
        echo "Bienvenido ${USUARIO} a Caronte Sistemas S.A" > "/home/${USUARIO}/bienvenida.txt"
        echo "El usuario ${USUARIO} ha sido creado con ÉXITO" >> "$LOGS"
    else
        echo "No se puede crear el usuario ${USUARIO}:" >> "$LOGS"
        [ $user_exists -eq 1 ] && echo "  - El usuario ya existe en /etc/passwd" >> "$LOGS"
        [ $home_exists -eq 1 ] && echo "  - El directorio /home/${USUARIO} ya existe" >> "$LOGS"
        echo "El usuario ${USUARIO} NO ha sido creado" >> "$LOGS"
    fi
}

# Ejecutar la función principal
User
