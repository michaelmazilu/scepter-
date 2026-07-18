# Copy to config/env.sh (gitignored) and edit for this machine.
# Sourced by scripts under scripts/.

# --- Paths ---
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VENDOR_DIR="${REPO_ROOT}/vendor"
SDK_DIR="${VENDOR_DIR}/reBotArm_control_py"
LEROBOT_DIR="${VENDOR_DIR}/lerobot"

# --- Ports (from lerobot-find-port) ---
FOLLOWER_PORT="/dev/ttyACM0"
FOLLOWER_ID="follower1"
FOLLOWER_CAN_ADAPTER="damiao"
LEADER_PORT="/dev/ttyUSB0"
LEADER_ID="rebot_arm_102_leader"

# --- Cameras ---
CAMERA_INDEX=0
CAMERA_WIDTH=640
CAMERA_HEIGHT=480
CAMERA_FPS=30
CAMERA_FOURCC="MJPG"

# LeRobot cameras CLI fragment (edit indices after lerobot-find-cameras)
ROBOT_CAMERAS="{ front: {type: opencv, index_or_path: ${CAMERA_INDEX}, width: ${CAMERA_WIDTH}, height: ${CAMERA_HEIGHT}, fps: ${CAMERA_FPS}, fourcc: \"${CAMERA_FOURCC}\"}}"

# --- Teleop ---
ROBOT_TYPE="seeed_b601_dm_follower"
TELEOP_TYPE="rebot_arm_102_leader"
DISPLAY_DATA="true"
JOINT_DIRECTIONS='{"shoulder_pan":-1,"shoulder_lift":-1,"elbow_flex":1,"wrist_flex":1,"wrist_yaw":1,"wrist_roll":-1,"gripper":-4}'

# --- Dataset ---
DATASET_REPO_ID="seeed_rebot_b601_dm/test"
DATASET_SINGLE_TASK="Grab the black cube"
DATASET_NUM_EPISODES=5
DATASET_EPISODE_TIME_S=30
DATASET_RESET_TIME_S=30
DATASET_PUSH_TO_HUB="false"
