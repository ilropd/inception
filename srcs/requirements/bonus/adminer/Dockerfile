FROM debian:bullseye

RUN apt-get update && apt-get install -y vim php7.4 php7.4-fpm php7.4-mysqli php7.4-xml php7.4-gd php7.4-zip php7.4-mbstring php7.4-curl wget unzip && rm -rf /var/lib/apt/lists/*

WORKDIR /var/www/html

RUN wget https://www.adminer.org/static/download/4.8.1/adminer-4.8.1.php -O adminer.php

COPY ./conf/index.php index.php
COPY ./conf/block-back.js block-back.js

EXPOSE 8080

CMD ["php", "-S", "0.0.0.0:8080", "index.php"]
