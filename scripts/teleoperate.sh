#!/usr/bin/env bash
# Live teleop with camera preview (no dataset write).
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/_common.sh"
load_env
require_cmd lerobot-teleoperate

EXTRA_ARGS=()
if [[ "${1:-}" == "--with-joint-directions" ]]; then
  EXTRA_ARGS+=(--teleop.joint_directions="${JOINT_DIRECTIONS}")
fi

lerobot-teleoperate \
  --robot.type="${ROBOT_TYPE}" \
  --robot.port="${FOLLOWER_PORT}" \
  --robot.id="${FOLLOWER_ID}" \
  --robot.can_adapter="${FOLLOWER_CAN_ADAPTER}" \
  --robot.cameras="${ROBOT_CAMERAS}" \
  --teleop.type="${TELEOP_TYPE}" \
  --teleop.port="${LEADER_PORT}" \
  --teleop.id="${LEADER_ID}" \
  --display_data="${DISPLAY_DATA}" \
  "${EXTRA_ARGS[@]}"
