FROM mikehajj/faster-nginx:latest

ENV DEBIAN_FRONTEND=noninteractive
ENV NODE_ENV=production
# EC-3742: rebuild on patched faster-nginx (NGINX2Root / USN-9159-1).
# Same release as the official node:20.19 image (20.19.6).
ENV NODE_VERSION=20.19.6
# Yarn classic shipped by node:20.19; activated through corepack.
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
 && rm -rf /var/lib/apt/lists/*

RUN echo "===============================================" \
 && echo "Image Building Completed, Enjoy!"

CMD ["/bin/bash"]
