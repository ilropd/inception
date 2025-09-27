FROM debian:bullseye

RUN apt-get update && apt-get install -y nginx && rm -rf /var/lib/apt/lists/*

COPY ./html /var/www/static
COPY ./conf/static.conf /etc/nginx/sites-available/static.conf

RUN ln -s /etc/nginx/sites-available/static.conf /etc/nginx/sites-enabled/ && rm -f /etc/nginx/sites-enabled/default

EXPOSE 8081

CMD ["nginx", "-g", "daemon off;"]
