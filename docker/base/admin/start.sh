#!/bin/bash
set -euo pipefail

export LOGS="/root/logs/logs.txt"
mkdir -p /root/logs /var/run/sshd

if [ -f /root/devops/base/admin/makeusuarios.sh ]; then
    bash /root/devops/base/admin/makeusuarios.sh
fi

if [ -f /root/devops/base/admin/ssh.sh ]; then
    # shellcheck disable=SC1091
    source /root/devops/base/admin/ssh.sh
    config_ssh
fi

if [ -f /root/devops/base/admin/makesudo.sh ]; then
    # shellcheck disable=SC1091
    source /root/devops/base/admin/makesudo.sh
    config_sudoers
fi

/usr/sbin/sshd

exec tail -f /dev/null