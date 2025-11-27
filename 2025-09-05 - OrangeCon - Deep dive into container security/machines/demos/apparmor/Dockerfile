FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    apparmor-utils \
    coreutils \
    pandoc \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY application.sh text.txt .

CMD ["/app/application.sh"]