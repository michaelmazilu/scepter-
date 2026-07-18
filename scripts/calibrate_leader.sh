#!/usr/bin/env bash
# Manual calibration for reBot 102 leader. Place arm in zero pose first.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/_common.sh"
load_env
require_cmd lerobot-calibrate

echo "Leader port: ${LEADER_PORT}"
echo "Place reBot 102 in zero position, then hold still when prompted."
lerobot-calibrate \
  --teleop.type="${TELEOP_TYPE}" \
  --teleop.port="${LEADER_PORT}" \
  --teleop.id="${LEADER_ID}"
