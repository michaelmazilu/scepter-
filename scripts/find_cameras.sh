#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/_common.sh"

BACKEND="${1:-opencv}"  # opencv | realsense
require_cmd lerobot-find-cameras

lerobot-find-cameras "${BACKEND}"
echo ""
echo "Set CAMERA_INDEX / ROBOT_CAMERAS in config/env.sh from the Id values above."
echo "Preview frames (if written): ~/lerobot/outputs/captured_images/"
