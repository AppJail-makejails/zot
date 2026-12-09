ARG FREEBSD_RELEASE

FROM ghcr.io/appjail-makejails/core:${FREEBSD_RELEASE}

ARG NO_PKGCLEAN

LABEL org.opencontainers.image.title="Zot" \
    org.opencontainers.image.description="Production ready and vendor neutral OCI image registry" \
    org.opencontainers.image.source="https://github.com/AppJail-makejails/zot" \
    org.opencontainers.image.url="https://github.com/AppJail-makejails/zot" \
    org.opencontainers.image.vendor="DtxdF" \
    org.opencontainers.image.authors="Jesús Daniel Colmenares Oviedo <dtxdf@disroot.org>"

RUN set -xe; \
    \
    pkg update; \
    pkg install zot; \
    \
    if [ -z "${NO_PKGCLEAN}" ]; then \
        pkg clean -a; \
        rm -rf /var/cache/pkg/*; \
    fi; \
    rm -rf /var/db/pkg/repos/*

RUN echo -e '{\n\
    "storage": {\n\
        "rootDirectory": "/var/db/zot"\n\
    },\n\
    "http": {\n\
        "address": "0.0.0.0",\n\
        "port": "5000",\n\
        "compat": ["docker2s2"]\n\
    },\n\
    "log": {\n\
        "level": "debug"\n\
    }\n\
}\n' > /usr/local/etc/zot/config.json

VOLUME /var/db/zot

COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
EXPOSE 5000
CMD ["serve", "/usr/local/etc/zot/config.json"]
