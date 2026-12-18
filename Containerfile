FROM docker.io/library/golang:1.27.5-alpine@sha256:8a75a689dd0c842764e6df05ff6d8a06fd2c2824f3668352f747bef28e6b39fa AS build
RUN apk add --no-cache git gcc musl-dev binutils
WORKDIR /build
COPY upstream.lock musl-checksums.txt ./
COPY licenses/gcc/ ./licenses/gcc/
COPY scripts/build scripts/verify ./scripts/
RUN sh scripts/build && sh scripts/verify
FROM scratch
COPY --from=build /build/dist/ /dist/
