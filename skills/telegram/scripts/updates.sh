#!/usr/bin/env bash
set -euo pipefail

offset="${1:-}"
url="https://api.telegram.org/bot${TELEGRAM_API_KEY}/getUpdates"

if [[ -n "${offset}" ]]; then
  curl -fsS "${url}?offset=${offset}"
else
  curl -fsS "${url}"
fi

