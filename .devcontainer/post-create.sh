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
biome --version || true
tsgo --version
wrangler --version
aspire --version || true
claude --version || true
entire version || true
copilot --version || true
codex --version || true
go version
docker --version
docker compose version
cargo --version
rustc --version
dotnet --list-sdks
gh --version
