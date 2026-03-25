#!/usr/bin/env bash
set -euo pipefail

echo
echo "=== tool versions ==="
node --version
npm --version
python3 --version
uv --version
bun --version
pnpm --version
tsgo --version
wrangler --version
copilot --version || true
codex --version || true
go version
docker --version
docker compose version
cargo --version
rustc --version
dotnet --list-sdks
gh --version
