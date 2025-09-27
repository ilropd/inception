#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: ./deluser.sh <username>"
    exit 1
fi

USERNAME="$1"

if ! id "$USERNAME" &>/dev/null; then
    echo "User $USERNAME does not exist."
    exit 1
fi

userdel -r "$USERNAME" &>/dev/null

rm -f "/home/$USERNAME/wordpress"

sed -i "/^$USERNAME$/d" /etc/vsftpd.userlist

echo "User $USERNAME deleted successfully"
