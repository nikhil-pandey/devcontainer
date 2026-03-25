#!/usr/bin/env bash
set -euo pipefail

arch="$(dpkg --print-architecture)"

case "${arch}" in
  amd64|arm64) ;;
  *)
    echo "Unsupported stern architecture: ${arch}" >&2
    exit 1
    ;;
esac

asset_url="$(curl -fsSL --retry 5 --retry-all-errors --retry-delay 2 \
  https://api.github.com/repos/stern/stern/releases/latest |
  jq -r --arg arch "${arch}" '
    .assets[]
    | select(.name | endswith("_linux_" + $arch + ".tar.gz"))
    | .browser_download_url
  ' | head -n1)"

if [ -z "${asset_url}" ] || [ "${asset_url}" = "null" ]; then
  echo "Failed to resolve latest stern asset" >&2
  exit 1
fi

tmp_dir="$(mktemp -d)"
trap 'rm -rf "${tmp_dir}"' EXIT

curl -fsSL --retry 5 --retry-all-errors --retry-delay 2 \
  "${asset_url}" \
  -o "${tmp_dir}/stern.tar.gz"
tar -xzf "${tmp_dir}/stern.tar.gz" -C "${tmp_dir}" stern
install -m 0755 "${tmp_dir}/stern" /usr/local/bin/stern
