FROM debian:bullseye

RUN apt-get update && apt-get install -y vsftpd && rm -rf /var/lib/apt/lists/*

COPY ./conf/vsftpd.conf /etc/vsftpd.conf

COPY ./tools/adduser.sh ./tools/deluser.sh ./tools/start.sh /
RUN chmod 755 /adduser.sh /deluser.sh /start.sh

EXPOSE 21 21100-21110

ENTRYPOINT ["/start.sh"] 
