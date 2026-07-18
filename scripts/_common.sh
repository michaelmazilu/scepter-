#!/usr/bin/env bash
# Shared helpers for Scepter ReBot scripts.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
ENV_FILE="${REPO_ROOT}/config/env.sh"
ENV_EXAMPLE="${REPO_ROOT}/config/env.example.sh"

load_env() {
  if [[ -f "${ENV_FILE}" ]]; then
    # shellcheck disable=SC1090
    source "${ENV_FILE}"
  elif [[ -f "${ENV_EXAMPLE}" ]]; then
    echo "warn: config/env.sh missing — using config/env.example.sh defaults" >&2
    # shellcheck disable=SC1090
    source "${ENV_EXAMPLE}"
  else
    echo "error: no config/env.sh or config/env.example.sh found" >&2
    exit 1
  fi
}

require_cmd() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "error: required command not found: $1" >&2
    exit 1
  fi
}
