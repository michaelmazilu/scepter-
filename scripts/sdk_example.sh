#!/usr/bin/env bash
# Run an SDK example from vendor/reBotArm_control_py via uv.
# Usage: ./scripts/sdk_example.sh 2_zero_and_read.py
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/_common.sh"
load_env

EXAMPLE="${1:-}"
if [[ -z "${EXAMPLE}" ]]; then
  cat <<'EOF'
Usage: ./scripts/sdk_example.sh <example_file>

Common examples (under vendor/reBotArm_control_py/example/):
  0x01damiao_test.py          Single Damiao motor console
  2_zero_and_read.py          Zero all joints + angle monitor
  5_fk_test.py                Forward kinematics
  6_ik_test.py                Inverse kinematics
  7_arm_ik_control.py         Real-time IK control
  8_arm_traj_control.py       SE(3) trajectory
  9_gravity_compensation.py   Gravity feedforward
EOF
  exit 1
fi

if [[ ! -d "${SDK_DIR}" ]]; then
  echo "error: SDK not found at ${SDK_DIR} — run ./scripts/bootstrap_deps.sh first" >&2
  exit 1
fi

EXAMPLE_PATH="${SDK_DIR}/example/${EXAMPLE}"
if [[ ! -f "${EXAMPLE_PATH}" ]]; then
  echo "error: example not found: ${EXAMPLE_PATH}" >&2
  exit 1
fi

require_cmd uv
cd "${SDK_DIR}"
uv run python "example/${EXAMPLE}"
