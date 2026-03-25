#!/usr/bin/env bash
set -euo pipefail

arch="$(dpkg --print-architecture)"

case "${arch}" in
  amd64|arm64) ;;
  *)
    echo "Unsupported k9s architecture: ${arch}" >&2
    exit 1
    ;;
esac

tmp_dir="$(mktemp -d)"
trap 'rm -rf "${tmp_dir}"' EXIT

curl -fsSL --retry 5 --retry-all-errors --retry-delay 2 \
  "https://github.com/derailed/k9s/releases/latest/download/k9s_Linux_${arch}.tar.gz" \
  -o "${tmp_dir}/k9s.tar.gz"
tar -xzf "${tmp_dir}/k9s.tar.gz" -C "${tmp_dir}" k9s
install -m 0755 "${tmp_dir}/k9s" /usr/local/bin/k9s
