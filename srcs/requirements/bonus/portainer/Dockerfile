FROM debian:bullseye

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y curl ca-certificates apache2-utils && \
    rm -rf /var/lib/apt/lists/*

RUN curl -L https://github.com/portainer/portainer/releases/download/2.27.6/portainer-2.27.6-linux-amd64.tar.gz -o /tmp/portainer.tar.gz && \
    tar -xzf /tmp/portainer.tar.gz -C /usr/local/bin/ --strip-components=1 portainer && \
    chmod +x /usr/local/bin/portainer && \
    rm /tmp/portainer.tar.gz

COPY tools/start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 9443

CMD ["/start.sh"] 
