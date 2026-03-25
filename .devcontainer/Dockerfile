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
        acl \
        apt-transport-https \
        bat \
        build-essential \
        ca-certificates \
        cmake \
        curl \
        direnv \
        fd-find \
        fzf \
        gpg \
        git-delta \
        hyperfine \
        jq \
        libc6 \
        libgcc-s1 \
        libgssapi-krb5-2 \
        libicu74 \
        libssl3t64 \
        libssl-dev \
        libstdc++6 \
        lsb-release \
        ninja-build \
        pass \
        pkg-config \
        protobuf-compiler \
        ripgrep \
        sqlite3 \
        tzdata \
        unzip \
        zlib1g \
        zoxide \
    && ln -sf /usr/bin/batcat /usr/local/bin/bat \
    && ln -sf /usr/bin/fdfind /usr/local/bin/fd \
    && rm -rf /var/lib/apt/lists/*
