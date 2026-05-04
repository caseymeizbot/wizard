#!/usr/bin/env bash
set -euo pipefail

repo="${1}"
dest="${2:-}"

if command -v gh >/dev/null 2>&1; then
  if [[ -n "${dest}" ]]; then
    gh repo clone "${repo}" "${dest}"
  else
    gh repo clone "${repo}"
  fi
else
  if [[ -n "${dest}" ]]; then
    git clone "https://github.com/${repo}.git" "${dest}"
  else
    git clone "https://github.com/${repo}.git"
  fi
fi

