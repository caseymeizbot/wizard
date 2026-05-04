#!/usr/bin/env bash
set -euo pipefail

message="${1:-}"

curl -fsS \
  -X POST "https://api.telegram.org/bot${TELEGRAM_API_KEY}/sendMessage" \
  -d "chat_id=${TELEGRAM_CHAT_ID}" \
  --data-urlencode "text=${message}"

