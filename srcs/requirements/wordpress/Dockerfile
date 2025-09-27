FROM debian:bullseye

RUN apt-get update && apt-get install -y curl vim php7.4 php7.4-fpm php7.4-mysqli php7.4-xml php7.4-gd php7.4-zip php7.4-mbstring php7.4-curl default-mysql-client iputils-ping php7.4-redis wget unzip && rm -rf /var/lib/apt/lists/*

RUN php -v && php-fpm7.4 -v

COPY ./conf/www.conf /etc/php/7.4/fpm/pool.d/

RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && chmod +x wp-cli.phar && mv wp-cli.phar /usr/local/bin/wp

RUN mkdir -p /run/php && chmod 755 /run/php

COPY ./tools/start.sh /start.sh
RUN chmod 755 /start.sh

WORKDIR /var/www/html

EXPOSE 9000

ENTRYPOINT ["/start.sh"]
