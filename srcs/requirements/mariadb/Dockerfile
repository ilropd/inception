FROM debian:bullseye

USER root

RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y mariadb-server && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* && \
    install -d -o mysql -g mysql -m 755 /var/run/mysqld

COPY ./conf/mdb.cnf /etc/mysql/mariadb.conf.d/
COPY ./tools/start.sh /start.sh

RUN chmod a+x /start.sh

EXPOSE 3306

ENTRYPOINT [ "/start.sh" ]
