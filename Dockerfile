# Build an isolated ZeroClaw v0.9.1 pilot from the verified public-safe source bundle.
FROM debian:bookworm-slim AS bundle
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates coreutils unzip \
 && rm -rf /var/lib/apt/lists/*
WORKDIR /tmp/bundle
COPY source-bundle.zip.b64.* ./
RUN cat source-bundle.zip.b64.* | base64 -d > /tmp/source-bundle.zip \
 && echo "1255604a00c2c90e85abb260af9474d6c12577058b6fb8c88fbc5dc16aa8e0b2  /tmp/source-bundle.zip" | sha256sum -c - \
 && unzip -q /tmp/source-bundle.zip -d /opt/source \
 && test -f /opt/source/dsa-grouppilot-zeroclaw-render-free/config.toml \
 && test -f /opt/source/dsa-grouppilot-zeroclaw-render-free/docker/entrypoint.sh

FROM debian:bookworm-slim AS fetcher
ARG ZEROCLAW_VERSION=0.9.1
ARG ZEROCLAW_TARBALL_SHA256=0fee052e761f3c36ac83c39f2003ab3b5c58d36059f1ab3c4457051f6b1700ff
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl tar coreutils findutils \
 && rm -rf /var/lib/apt/lists/* \
 && curl --fail --location --retry 3 \
      -o /tmp/zeroclaw.tar.gz \
      "https://github.com/zeroclaw-labs/zeroclaw/releases/download/v${ZEROCLAW_VERSION}/zeroclaw-x86_64-unknown-linux-musl.tar.gz" \
 && echo "${ZEROCLAW_TARBALL_SHA256}  /tmp/zeroclaw.tar.gz" | sha256sum -c - \
 && mkdir -p /tmp/zeroclaw-unpacked \
 && tar -xzf /tmp/zeroclaw.tar.gz -C /tmp/zeroclaw-unpacked \
 && binary="$(find /tmp/zeroclaw-unpacked -type f -name zeroclaw -perm /111 -print -quit)" \
 && test -n "$binary" \
 && install -D -m 0755 "$binary" /out/zeroclaw

FROM debian:bookworm-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates tini \
 && rm -rf /var/lib/apt/lists/* \
 && useradd --system --uid 10001 --create-home --home-dir /zeroclaw-data --shell /usr/sbin/nologin zeroclaw \
 && mkdir -p /opt/zeroclaw-seed/skills /zeroclaw-data/.zeroclaw/agents/primary/workspace \
 && chown -R zeroclaw:zeroclaw /opt/zeroclaw-seed /zeroclaw-data
COPY --from=fetcher /out/zeroclaw /usr/local/bin/zeroclaw
COPY --from=bundle --chown=10001:10001 /opt/source/dsa-grouppilot-zeroclaw-render-free/config.toml /opt/zeroclaw-seed/config.toml
COPY --from=bundle --chown=10001:10001 /opt/source/dsa-grouppilot-zeroclaw-render-free/skills/ /opt/zeroclaw-seed/skills/
COPY --from=bundle /opt/source/dsa-grouppilot-zeroclaw-render-free/docker/entrypoint.sh /usr/local/bin/zeroclaw-entrypoint
RUN chmod 0755 /usr/local/bin/zeroclaw-entrypoint
ENV HOME=/zeroclaw-data
ENV RUST_LOG=info
USER 10001:10001
EXPOSE 10000
ENTRYPOINT ["/usr/bin/tini", "-g", "--", "/usr/local/bin/zeroclaw-entrypoint"]
