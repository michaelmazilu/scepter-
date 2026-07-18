#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/_common.sh"
require_cmd lerobot-find-port

echo "Unplug the MotorsBus USB when prompted, then press Enter."
lerobot-find-port
echo ""
echo "Update config/env.sh (FOLLOWER_PORT / LEADER_PORT) and"
echo "vendor/reBotArm_control_py/config/rebotarm_dm.yaml → channel"
