#!/usr/bin/env bash
set -euo pipefail

tmp_dir="$(mktemp -d)"
trap 'rm -rf "${tmp_dir}"' EXIT

curl -fsSL --retry 5 --retry-all-errors --retry-delay 2 \
  https://dot.net/v1/dotnet-install.sh \
  -o "${tmp_dir}/dotnet-install.sh"
chmod +x "${tmp_dir}/dotnet-install.sh"

for channel in 8.0 9.0 10.0; do
  "${tmp_dir}/dotnet-install.sh" \
    --channel "${channel}" \
    --install-dir /usr/local/share/dotnet
done

ln -sf /usr/local/share/dotnet/dotnet /usr/local/bin/dotnet
