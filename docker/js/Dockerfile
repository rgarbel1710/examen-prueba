FROM rocigb/nginx:latest
ARG RUTA=docker/js

# certificados (para descargar por https) + Node.js 22 desde su repositorio oficial
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates gnupg \
    && curl -fsSL https://deb.nodesource.com/setup_22.x | bash - \
    && apt-get install -y --no-install-recommends nodejs \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /root/devops/js/admin /opt/app
COPY ${RUTA}/admin /root/devops/js/admin
RUN chmod u+x /root/devops/js/admin/*.sh

RUN echo "IMAGEN REACT (NODE + NPM)" > /root/js.txt
EXPOSE 3000 80
ENTRYPOINT ["/root/devops/js/admin/start.sh"]
