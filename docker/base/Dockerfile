FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    nano tree curl wget git \
    iputils-ping net-tools \
    sudo openssh-server openssh-client \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /root/devops/logs \
    /root/devops/base/admin \
    /root/datos \
    /var/run/sshd \
    /root/logs

RUN ssh-keygen -A

# Copiar todo el contenido de admin desde el contexto /home/roci/DANUBE
COPY docker/base/admin/ /root/devops/base/admin/

RUN chmod -R a+rX /root/devops/base/admin \
    && find /root/devops/base/admin -type f -name "*.sh" -exec chmod +x {} +

EXPOSE 22

ENTRYPOINT ["/root/devops/base/admin/start.sh"]
