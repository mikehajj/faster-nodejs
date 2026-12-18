FROM mikehajj/faster-nginx:latest

ENV DEBIAN_FRONTEND=noninteractive
ENV NODE_ENV=production
# Official nodejs.org 26.15.1 (CVE-2026-143945 floor). Same release as node:26.15.1.
ENV NODE_VERSION=26.15.1
# Yarn classic via corepack.
ENV YARN_VERSION=1.22.22
ENV COREPACK_ENABLE_DOWNLOAD_PROMPT=0

RUN echo "Installing Node.JS ${NODE_VERSION} ..." \
 && apt-get update \
 && echo "Installing build essentials ... " \
 && apt-get install -y --no-install-recommends \
      build-essential \
      python3 \
      g++ \
      make \
      xz-utils \
      ca-certificates \
      libatomic1 \
      iputils-ping \
 && ARCH="$(dpkg --print-architecture)" \
 && case "$ARCH" in \
      amd64) NODE_ARCH='x64' ;; \
      arm64) NODE_ARCH='arm64' ;; \
      *) echo "unsupported architecture: $ARCH"; exit 1 ;; \
    esac \
 && curl -fsSLO --compressed "https://nodejs.org/dist/v${NODE_VERSION}/node-v${NODE_VERSION}-linux-${NODE_ARCH}.tar.xz" \
 && curl -fsSLO --compressed "https://nodejs.org/dist/v${NODE_VERSION}/SHASUMS256.txt" \
 && grep " node-v${NODE_VERSION}-linux-${NODE_ARCH}.tar.xz\$" SHASUMS256.txt | sha256sum -c - \
 && tar -xJf "node-v${NODE_VERSION}-linux-${NODE_ARCH}.tar.xz" -C /usr/local --strip-components=1 --no-same-owner \
 && rm -f "node-v${NODE_VERSION}-linux-${NODE_ARCH}.tar.xz" SHASUMS256.txt \
 && ln -sf /usr/local/bin/node /usr/local/bin/nodejs \
 && corepack enable \
 && corepack prepare "yarn@${YARN_VERSION}" --activate \
 && node -v \
 && npm -v \
 && corepack --version \
 && yarn -v \
 && node -e 'const [a,b,c]=process.versions.node.split(".").map(Number); if (a<26 || (a===26 && (b<15 || (b===15 && c<1)))) { console.error("Node "+process.versions.node+" below 26.15.1 (CVE-2026-143945)"); process.exit(1) }' \
 && rm -rf /var/lib/apt/lists/*

RUN echo "===============================================" \
 && echo "Image Building Completed, Enjoy!"

CMD ["/bin/bash"]
