#!/usr/bin/env bash
set -euo pipefail

curl -fsSL https://entire.io/install.sh | bash
install -m 0755 /root/.local/bin/entire /usr/local/bin/entire
