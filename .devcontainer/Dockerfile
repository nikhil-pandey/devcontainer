FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ENV DEBIAN_FRONTEND=noninteractive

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
        lsb-release \
        software-properties-common \
    && add-apt-repository -y ppa:dotnet/backports \
    && curl -fsSL https://deb.nodesource.com/setup_current.x | bash - \
    && apt-get update \
    && apt-get install -y --no-install-recommends \
        dotnet-sdk-8.0 \
        dotnet-sdk-9.0 \
        dotnet-sdk-10.0 \
        nodejs \
    && npm install -g \
        @github/copilot@prerelease \
        @openai/codex@alpha \
        @typescript/native-preview \
        bun \
        pnpm \
        wrangler \
    && npm cache clean --force \
    && rm -rf /var/lib/apt/lists/*
