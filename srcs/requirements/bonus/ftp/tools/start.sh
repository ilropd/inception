#!/bin/bash

mkdir -p /var/run/vsftpd/empty

if [ -z "$FTP_USER" ] || [ -z "$FTP_PWD" ]; then
    echo "FTP_USER and FTP_PWD must be set."
    exit 1
fi

useradd -d /var/www/wordpress -s /sbin/nologin "$FTP_USER"
echo "$FTP_USER:$FTP_PWD" | chpasswd
usermod -s /bin/bash "$FTP_USER"

chown -R "$FTP_USER:$FTP_USER" /var/www/wordpress

echo "$FTP_USER" > /etc/vsftpd.userlist

touch /var/log/vsftpd.log
chmod 640 /var/log/vsftpd.log
chown root:adm /var/log/vsftpd.log

exec /usr/sbin/vsftpd /etc/vsftpd.conf

