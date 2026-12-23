FROM nginx:alpine
RUN printf '%s\n' 'server { listen 10000; root /srv/yani; index index.html; add_header Cache-Control "no-cache"; }' > /etc/nginx/conf.d/default.conf
COPY index.html yani-live-child.html /srv/yani/
EXPOSE 10000
