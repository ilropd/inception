#!/bin/bash

if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Usage: $0 username password"
    exit 1
fi

USERNAME="$1"
PASSWORD="$2"

useradd -m -G ftponly -s /usr/sbin/nologin "$USERNAME"
echo "$USERNAME:$PASSWORD" | chpasswd

mkdir -p /home/"$USERNAME"/wordpress
chown -R "$USERNAME":"$USERNAME" /home/"$USERNAME"

echo "$USERNAME" >> /etc/vsftpd.userlist

echo "User $USERNAME added successfully"

