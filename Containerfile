ARG ALPINE_TAG=3.22

FROM alpine:${ALPINE_TAG}

ARG ARCH=x64
ARG PROWLARR_VERSION

RUN apk add --update --no-cache ca-certificates icu-libs libstdc++ sqlite-libs

RUN mkdir -p /app/ \
 && wget -O - "https://github.com/Prowlarr/Prowlarr/releases/download/v${PROWLARR_VERSION}/Prowlarr.master.${PROWLARR_VERSION}.linux-musl-core-${ARCH}.tar.gz" | tar xzf - -C /app/ --strip-components=1 --exclude="*/Prowlarr.Update"

EXPOSE 9696
VOLUME /config

LABEL org.opencontainers.image.title="Prowlarr"
LABEL org.opencontainers.image.description="Lightweight Prowlarr"
LABEL org.opencontainers.image.authors="Kazumori"
LABEL org.opencontainers.image.source="https://github.com/IKazumori/Prowlarr-Simple-Alpine-Image"
LABEL org.opencontainers.image.version=${PROWLARR_VERSION}

ENTRYPOINT ["/app/Prowlarr", "-nobrowser", "-data=/config"]
