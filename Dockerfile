FROM nginx:alpine

COPY mama.html /usr/share/nginx/html/index.html
COPY nginx.conf.template /etc/nginx/templates/default.conf.template

ENV PORT=10000
ENV NGINX_ENVSUBST_FILTER=^PORT$

EXPOSE 10000
