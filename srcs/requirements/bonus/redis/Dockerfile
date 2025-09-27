FROM debian:bullseye

RUN apt-get update && apt-get install -y redis-server && rm -rf /var/lib/apt/lists/*

COPY ./tools/start.sh	/start.sh

RUN chmod 755 /start.sh

EXPOSE 6379

ENTRYPOINT ["./start.sh"]

CMD ["redis-server", "--protected-mode", "no"] 
