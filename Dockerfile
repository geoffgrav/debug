FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y \
        bash \
        curl \
        wget \
        gnupg \
        telnet \
        iputils-ping \
        dnsutils \
        netcat \
        redis-tools \
        jq \
        mongodb-clients \
        httpie && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

CMD ["sleep", "infinity"]
