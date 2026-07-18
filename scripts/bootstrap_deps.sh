#!/usr/bin/env bash
# Clone SDK + LeRobot plugins into vendor/ and install them.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/_common.sh"
load_env

mkdir -p "${VENDOR_DIR}"
cd "${VENDOR_DIR}"

if [[ ! -d reBotArm_control_py/.git ]]; then
  git clone https://github.com/vectorBH6/reBotArm_control_py.git
else
  echo "reBotArm_control_py already present"
fi

if [[ ! -d lerobot/.git ]]; then
  git clone https://github.com/Seeed-Projects/lerobot.git
else
  echo "lerobot already present"
fi

if [[ ! -d lerobot-teleoperator-rebot-arm-102/.git ]]; then
  git clone https://github.com/Seeed-Projects/lerobot-teleoperator-rebot-arm-102.git
else
  echo "lerobot-teleoperator-rebot-arm-102 already present"
fi

if [[ ! -d lerobot-robot-seeed-b601/.git ]]; then
  git clone https://github.com/Seeed-Projects/lerobot-robot-seeed-b601.git
else
  echo "lerobot-robot-seeed-b601 already present"
fi

echo ""
echo "==> Syncing reBotArm_control_py with uv"
if command -v uv >/dev/null 2>&1; then
  (cd reBotArm_control_py && uv sync)
else
  echo "warn: uv not found — install from https://astral.sh/uv then run: cd vendor/reBotArm_control_py && uv sync"
fi

echo ""
echo "==> Installing LeRobot editable packages"
pip install -e ./lerobot
pip install -e ./lerobot-teleoperator-rebot-arm-102
pip install -e ./lerobot-robot-seeed-b601
pip install motorbridge

echo ""
echo "Next:"
echo "  1. cp config/env.example.sh config/env.sh   # edit ports/cameras"
echo "  2. Set channel in vendor/reBotArm_control_py/config/rebotarm_dm.yaml"
echo "  3. Confirm hardware_yaml: rebotarm_dm.yaml in vendor/.../config/rebotarm.yaml"
echo "  4. ./scripts/grant_ports.sh && ./scripts/find_ports.sh"
