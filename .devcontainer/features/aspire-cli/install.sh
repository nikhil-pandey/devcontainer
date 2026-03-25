#!/usr/bin/env bash
set -euo pipefail

curl -sSL https://aspire.dev/install.sh | bash -s -- --install-path /usr/local/bin --skip-path
