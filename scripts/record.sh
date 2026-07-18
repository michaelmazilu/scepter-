#!/usr/bin/env bash
# Record LeRobot demonstration episodes.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/_common.sh"
load_env
require_cmd lerobot-record

EXTRA_ARGS=()
if [[ "${1:-}" == "--with-joint-directions" ]]; then
  EXTRA_ARGS+=(--teleop.joint_directions="${JOINT_DIRECTIONS}")
  shift
fi
if [[ "${1:-}" == "--resume" ]]; then
  EXTRA_ARGS+=(--dataset.resume=true)
fi

lerobot-record \
  --robot.type="${ROBOT_TYPE}" \
  --robot.port="${FOLLOWER_PORT}" \
  --robot.id="${FOLLOWER_ID}" \
  --robot.can_adapter="${FOLLOWER_CAN_ADAPTER}" \
  --robot.cameras="${ROBOT_CAMERAS}" \
  --teleop.type="${TELEOP_TYPE}" \
  --teleop.port="${LEADER_PORT}" \
  --teleop.id="${LEADER_ID}" \
  --display_data="${DISPLAY_DATA}" \
  --dataset.repo_id="${DATASET_REPO_ID}" \
  --dataset.num_episodes="${DATASET_NUM_EPISODES}" \
  --dataset.single_task="${DATASET_SINGLE_TASK}" \
  --dataset.push_to_hub="${DATASET_PUSH_TO_HUB}" \
  --dataset.episode_time_s="${DATASET_EPISODE_TIME_S}" \
  --dataset.reset_time_s="${DATASET_RESET_TIME_S}" \
  "${EXTRA_ARGS[@]}"

echo "Keyboard: → next episode · ← re-record · ESC stop & upload"
echo "Saved under ~/.cache/huggingface/lerobot/"
