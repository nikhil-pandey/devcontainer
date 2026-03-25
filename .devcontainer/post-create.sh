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
az version --query '"azure-cli"' -o tsv || true
terraform version || true
tflint --version || true
tsgo --version
wrangler --version
aspire --version || true
claude --version || true
entire version || true
gh aw version || true
copilot --version || true
codex --version || true
go version
rg --version | head -n 1 || true
fd --version || true
bat --version | head -n 1 || true
delta --version || true
direnv version || true
hyperfine --version || true
kubectl version --client || true
helm version --short || true
kubelogin --version || true
kustomize version || true
kubectx --help >/dev/null || true
k9s version || true
stern --version || true
starship --version || true
zoxide --version || true
cargo-zigbuild --version || true
zig version || true
docker --version
docker compose version
cargo --version
rustc --version
dotnet --list-sdks
gh --version
