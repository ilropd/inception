#!/bin/bash
# start.sh

set -e

#host="$1"
#shift
#cmd="$@"

#until nc -z "$host" 9000; do
#  echo "Waiting for $host:9000..."
#  sleep 2
#done

if [ ! -f ${SS_CERT} ]; then
	openssl req -newkey rsa:4096 -x509 -days 365 -nodes -out ${SS_CERT} -keyout ${SS_KEY} -subj "/C=ES/ST=Barcelona/L=Barcelona/O=42Barcelona/CN=${DOMAIN_NAME}";
fi

exec nginx -g daemon off

