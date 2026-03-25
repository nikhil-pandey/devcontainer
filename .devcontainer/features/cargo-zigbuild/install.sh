#!/usr/bin/env bash
set -euo pipefail

arch="$(dpkg --print-architecture)"

case "${arch}" in
  amd64)
    zig_arch="x86_64-linux"
    ;;
  arm64)
    zig_arch="aarch64-linux"
    ;;
  *)
    echo "Unsupported Zig architecture: ${arch}" >&2
    exit 1
    ;;
esac

tmp_dir="$(mktemp -d)"
trap 'rm -rf "${tmp_dir}"' EXIT

asset_url="$(
  curl -fsSL --retry 5 --retry-all-errors --retry-delay 2 https://ziglang.org/download/index.json |
    jq -r --arg zig_arch "${zig_arch}" '
      to_entries
      | map(select(.key != "master"))
      | map(select(.value[$zig_arch].tarball != null))
      | sort_by(.key | split(".") | map(tonumber))
      | last
      | .value[$zig_arch].tarball
    '
)"

if [ -z "${asset_url}" ] || [ "${asset_url}" = "null" ]; then
  echo "Failed to resolve Zig download URL for ${zig_arch}" >&2
  exit 1
fi

curl -fsSL --retry 5 --retry-all-errors --retry-delay 2 \
  "${asset_url}" \
  -o "${tmp_dir}/zig.tar.xz"
tar -xJf "${tmp_dir}/zig.tar.xz" -C "${tmp_dir}"

zig_dir="$(find "${tmp_dir}" -mindepth 1 -maxdepth 1 -type d -name 'zig-*' | head -n1)"

if [ -z "${zig_dir}" ]; then
  echo "Failed to unpack Zig archive" >&2
  exit 1
fi

rm -rf /usr/local/lib/zig
mv "${zig_dir}" /usr/local/lib/zig
ln -sf /usr/local/lib/zig/zig /usr/local/bin/zig

cargo install --locked --root /usr/local cargo-zigbuild
