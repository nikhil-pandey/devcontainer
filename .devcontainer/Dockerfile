FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV ASPIRE_CLI_TELEMETRY_OPTOUT=true
ENV CLAUDE_CODE_ENABLE_TELEMETRY=1
ENV DISABLE_TELEMETRY=1
ENV ENTIRE_TELEMETRY=false

LABEL org.opencontainers.image.title="devcontainer" \
      org.opencontainers.image.description="All-in-one devcontainer image" \
      org.opencontainers.image.source="https://github.com/nikhil-pandey/devcontainer" \
      org.opencontainers.image.url="https://github.com/nikhil-pandey/devcontainer" \
      org.opencontainers.image.documentation="https://github.com/nikhil-pandey/devcontainer" \
      org.opencontainers.image.vendor="nikhil-pandey"

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        apt-transport-https \
        ca-certificates \
        curl \
        gpg \
        jq \
        libc6 \
        libgcc-s1 \
        libgssapi-krb5-2 \
        libicu74 \
        libssl3t64 \
        libstdc++6 \
        lsb-release \
        software-properties-common \
        tzdata \
        zlib1g \
    && add-apt-repository -y ppa:dotnet/backports \
    && curl -fsSL https://deb.nodesource.com/setup_current.x | bash - \
    && apt-get update \
    && apt-get install -y --no-install-recommends \
        dotnet-sdk-8.0 \
        dotnet-sdk-9.0 \
        dotnet-sdk-10.0 \
        nodejs \
    && npm install -g \
        @biomejs/biome \
        @github/copilot@prerelease \
        @openai/codex@alpha \
        @typescript/native-preview \
        bun \
        pnpm \
        wrangler \
    && curl -sSL https://aspire.dev/install.sh | bash -s -- --install-path /usr/local/bin --skip-path \
    && su - vscode -c 'curl -fsSL https://claude.ai/install.sh | bash' \
    && ln -sf /home/vscode/.local/bin/claude /usr/local/bin/claude \
    && curl -fsSL https://entire.io/install.sh | bash \
    && install -m 0755 /root/.local/bin/entire /usr/local/bin/entire \
    && npm cache clean --force \
    && rm -rf /var/lib/apt/lists/*
