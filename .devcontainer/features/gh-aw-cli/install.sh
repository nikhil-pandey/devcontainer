#!/usr/bin/env bash
set -euo pipefail

target_user="${_REMOTE_USER:-vscode}"

if ! id -u "${target_user}" >/dev/null 2>&1; then
  echo "Missing target user for gh-aw install: ${target_user}" >&2
  exit 1
fi

su - "${target_user}" -c "curl -sL https://raw.githubusercontent.com/github/gh-aw/main/install-gh-aw.sh | bash"
