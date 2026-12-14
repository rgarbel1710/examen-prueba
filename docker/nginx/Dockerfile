FROM rocigb/ciberseguridad:latest

# Ruta (desde el CONTEXTO) donde está la carpeta de esta capa
ARG RUTA=docker/nginx

# nginx: servidor web
RUN apt-get update \
    && apt-get install -y --no-install-recommends nginx \
    && rm -rf /var/lib/apt/lists/*

# el propietario de la web debe ser www-data (el usuario de nginx)
RUN chown -R www-data:www-data /var/www/html \
    && chmod -R 755 /var/www/html

RUN mkdir -p /root/devops/nginx/admin
COPY ${RUTA}/admin /root/devops/nginx/admin
RUN chmod u+x /root/devops/nginx/admin/*.sh

RUN echo "IMAGEN SERVIDOR WEB NGINX" > /root/nginx.txt

EXPOSE 80

ENTRYPOINT ["/root/devops/nginx/admin/start.sh"]