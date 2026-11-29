FROM debian:trixie-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends bc bsdextrautils ca-certificates coreutils curl mawk tar \
    && rm -rf /var/lib/apt/lists/*

COPY build/distributions /app
WORKDIR /app
RUN chmod +x raptor download-java && ./download-java
