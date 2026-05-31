FROM node:22-bookworm

ENV DEBIAN_FRONTEND=noninteractive \
    CODEX_HOME=/workspace/.codex \
    NPM_CONFIG_UPDATE_NOTIFIER=false

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
      bash \
      ca-certificates \
      curl \
      git \
      jq \
      openssh-client \
      python3 \
      python3-pip \
      ripgrep \
      tini \
    && rm -rf /var/lib/apt/lists/*

RUN npm install -g @openai/codex

WORKDIR /workspace

COPY entrypoint.sh /usr/local/bin/floorservice-entrypoint.sh
RUN chmod +x /usr/local/bin/floorservice-entrypoint.sh

VOLUME ["/workspace"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/floorservice-entrypoint.sh"]
CMD ["sleep", "infinity"]
