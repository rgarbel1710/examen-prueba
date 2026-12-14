FROM rocigb/ubuntubase:latest

# Ruta (desde el CONTEXTO) donde está la carpeta de esta capa
ARG RUTA=docker/ciber

# UFW: cortafuegos
# iproute2: proporciona el comando ss (ver puertos abiertos)
RUN apt-get update \
    && apt-get install -y --no-install-recommends ufw iproute2 \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /root/devops/ciber/admin
COPY ${RUTA}/admin /root/devops/ciber/admin
RUN chmod u+x /root/devops/ciber/admin/*.sh

RUN touch /root/ciberseguridad.txt
RUN echo "IMAGEN PARA GESTIONAR LA CIBERSEGURIDAD" >> /root/ciberseguridad.txt

ENTRYPOINT ["/root/devops/ciber/admin/start.sh"]
