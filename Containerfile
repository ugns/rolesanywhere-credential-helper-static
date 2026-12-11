FROM docker.io/library/golang:1.27.5-alpine@sha256:116c17d8c68fa18fe4d06e6701246279c4640780f2b45d91282fa33b3bc8e3b1 AS build
RUN apk add --no-cache git gcc musl-dev binutils
WORKDIR /build
COPY upstream.lock musl-checksums.txt ./
COPY licenses/gcc/ ./licenses/gcc/
COPY scripts/build scripts/verify ./scripts/
RUN sh scripts/build && sh scripts/verify
FROM scratch
COPY --from=build /build/dist/ /dist/
