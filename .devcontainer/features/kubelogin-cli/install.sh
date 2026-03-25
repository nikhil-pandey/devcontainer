#!/usr/bin/env bash
set -euo pipefail

arch="$(dpkg --print-architecture)"

case "${arch}" in
  amd64|arm64) ;;
  *)
    echo "Unsupported kubelogin architecture: ${arch}" >&2
    exit 1
    ;;
esac

temp_dir="$(mktemp -d)"
trap 'rm -rf "${temp_dir}"' EXIT

curl -fsSL --retry 5 --retry-all-errors --retry-delay 2 \
  "https://github.com/Azure/kubelogin/releases/latest/download/kubelogin-linux-${arch}.zip" \
  -o "${temp_dir}/kubelogin.zip"
unzip -q "${temp_dir}/kubelogin.zip" -d "${temp_dir}/extract"
install -m 0755 "${temp_dir}/extract/bin/linux_${arch}/kubelogin" /usr/local/bin/kubelogin
