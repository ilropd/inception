FROM debian:bullseye

RUN apt-get update && apt-get install -y nginx openssl netcat && rm -rf /var/lib/apt/lists/*

COPY ./conf/default.conf /etc/nginx/conf.d/default.conf
COPY ./tools/ssl /etc/nginx/ssl

EXPOSE 443

CMD ["nginx", "-g", "daemon off;"] 
