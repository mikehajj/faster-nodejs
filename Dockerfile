FROM mikehajj/faster-nginx:latest

ENV DEBIAN_FRONTEND=noninteractive
ENV NODE_ENV=production

RUN echo "Installing Node.JS ..." \
 && curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
 && apt-get update \
 && apt-get install -y nodejs iputils-ping \
 && node -v \
 && npm -v \
 && rm -rf /var/lib/apt/lists/*

RUN echo "===============================================" \
 && echo "Image Building Completed, Enjoy!"

CMD ["/bin/bash"]
