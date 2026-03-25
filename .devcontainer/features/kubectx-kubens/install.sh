#!/usr/bin/env bash
set -euo pipefail

tmp_dir="$(mktemp -d)"
trap 'rm -rf "${tmp_dir}"' EXIT

tag="$(curl -fsSL --retry 5 --retry-all-errors --retry-delay 2 \
  https://api.github.com/repos/ahmetb/kubectx/releases/latest | jq -r '.tag_name')"

if [ -z "${tag}" ] || [ "${tag}" = "null" ]; then
  echo "Failed to resolve latest kubectx release" >&2
  exit 1
fi

curl -fsSL --retry 5 --retry-all-errors --retry-delay 2 \
  "https://github.com/ahmetb/kubectx/archive/refs/tags/${tag}.tar.gz" \
  -o "${tmp_dir}/kubectx.tar.gz"
tar -xzf "${tmp_dir}/kubectx.tar.gz" -C "${tmp_dir}"

repo_dir="$(find "${tmp_dir}" -mindepth 1 -maxdepth 1 -type d | head -n1)"

if [ -z "${repo_dir}" ]; then
  echo "Failed to unpack kubectx release" >&2
  exit 1
fi

install -m 0755 "${repo_dir}/kubectx" /usr/local/bin/kubectx
install -m 0755 "${repo_dir}/kubens" /usr/local/bin/kubens
