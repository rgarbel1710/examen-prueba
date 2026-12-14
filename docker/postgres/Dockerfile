FROM rocigb/ciberseguridad:latest
ARG RUTA=docker/postgres

# PostgreSQL: sistema gestor de base de datos (SGBD)
RUN apt-get update \
    && apt-get install -y --no-install-recommends postgresql \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /root/devops/postgres/admin
COPY ${RUTA}/admin /root/devops/postgres/admin
RUN chmod u+x /root/devops/postgres/admin/*.sh

RUN echo "IMAGEN BASE DE DATOS POSTGRESQL" > /root/postgres.txt
EXPOSE 5432
ENTRYPOINT ["/root/devops/postgres/admin/start.sh"]
