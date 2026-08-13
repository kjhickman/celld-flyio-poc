FROM tinygo/tinygo:0.41.1 AS wasm
WORKDIR /src
COPY go.mod .
COPY wasm ./wasm
RUN tinygo build -target=wasm-unknown -no-debug -o /src/counter.wasm ./wasm

FROM ghcr.io/denoland/celld:v0.2.0
USER root
ARG TARGETARCH
ARG ESBUILD_VERSION=0.27.2
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates nodejs npm \
    && npm install --global --omit=dev "esbuild@${ESBUILD_VERSION}" \
    && npm cache clean --force \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /var/lib/celld/state
WORKDIR /app
COPY --from=wasm /src/counter.wasm ./counter.wasm
COPY index.js wrangler.jsonc ./
COPY bin/start-celld /usr/local/bin/start-celld
RUN chmod +x /usr/local/bin/start-celld
ENTRYPOINT ["/usr/local/bin/start-celld"]
