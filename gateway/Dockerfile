FROM nginxinc/nginx-unprivileged:1.30.6-alpine3.24

USER root
RUN rm -f /etc/nginx/conf.d/default.conf
USER 101

COPY snippets/ /etc/nginx/snippets/
COPY templates/ /etc/nginx/templates/

ENV PUBLIC_HOST=_ \
    STAFF_HOST=support.quaystone.internal \
    NGINX_RESOLVER=127.0.0.11 \
    STAFF_AUTH_URL=http://oauth2-proxy:4180

EXPOSE 8080 8081
