# KING•TV server image. The binaries are built outside (GitHub Actions, see
# .github/workflows/docker.yml) into build/linux_<arch>/kingtv-server; this
# file only assembles the image for each platform.
# The current stable Alpine branch: ffmpeg comes from its community
# repository, which gets fixes only until the next stable branch, so move
# to each new branch (May and December) and re-test conversion with the
# graphics card. Pinned by digest: Dependabot proposes the updates.
FROM alpine:3.25@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

# ffmpeg: pause of live TV, recordings, MKV/AVI in the browser.
# su-exec: see packaging/docker-entrypoint.sh (PUID/PGID).
# On amd64 also the Intel VAAPI driver, for conversion with the graphics
# card (passed with --device /dev/dri). AMD's (mesa) would add 165 MB.
ARG TARGETARCH
ARG TARGETVARIANT
RUN apk add --no-cache ffmpeg ca-certificates tzdata su-exec \
 && if [ "$TARGETARCH" = amd64 ]; then apk add --no-cache intel-media-driver; fi \
 && addgroup -S -g 1000 kingtv && adduser -S -u 1000 -G kingtv -h /var/lib/kingtv kingtv \
 && mkdir -p /var/lib/kingtv && chown kingtv:kingtv /var/lib/kingtv

COPY build/linux_${TARGETARCH}${TARGETVARIANT}/kingtv-server /usr/local/bin/kingtv-server
COPY build/docker-entrypoint.sh /usr/local/bin/kingtv-entrypoint

USER kingtv
VOLUME /var/lib/kingtv
EXPOSE 8095
ENV TZ=Europe/Rome
HEALTHCHECK --interval=1m --timeout=5s CMD wget -q -O /dev/null http://127.0.0.1:8095/api/v1/health || exit 1
ENTRYPOINT ["kingtv-entrypoint", "-data", "/var/lib/kingtv", "-listen", "0.0.0.0:8095"]

LABEL org.opencontainers.image.title="KING•TV" \
      org.opencontainers.image.description="Self-hosted media center for live TV playlists and your movie folders" \
      org.opencontainers.image.source="https://github.com/interking000/kingtv" \
      org.opencontainers.image.licenses="AGPL-3.0-only"
