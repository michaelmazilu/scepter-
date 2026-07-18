# Scepter — ReBot Arm (B601-DM)

Workspace for the **ReBot Arm B601-DM**: SDK control, teleoperation with a reBot 102 leader, cameras, and LeRobot dataset recording.

**Requirements:** Python 3.10+ · Ubuntu 22.04+ · USB2CAN / CAN interface

**References:**
- [reBotArm_control_py](https://github.com/vectorBH6/reBotArm_control_py)
- [Seeed ReBot Arm B601-DM + LeRobot wiki](https://wiki.seeedstudio.com/rebot_arm_b601_dm_lerobot)

---

## Repository layout

```text
scepter-/
├── config/                  # Local machine settings (examples committed)
│   ├── env.example.sh       # → copy to env.sh (sourced by scripts)
│   ├── ports.example.yaml
│   ├── cameras.example.yaml
│   ├── teleop.example.yaml
│   ├── dataset.example.yaml
│   └── rebotarm.example.yaml
├── scripts/                 # Bootstrap + teleop / record helpers
├── vendor/                  # Cloned SDKs (gitignored; created by bootstrap)
├── data/                    # Optional local artifacts (gitignored)
├── .gitignore
└── README.md
```

Machine-specific files (`config/env.sh`, `config/ports.yaml`, etc.) are gitignored. Commit only the `*.example.*` stubs.

---

## Quick start

```bash
# 1. Local config
cp config/env.example.sh config/env.sh
# edit FOLLOWER_PORT, LEADER_PORT, CAMERA_INDEX, DATASET_* …

# 2. Install uv (once)
curl -LsSf https://astral.sh/uv/install.sh | sh

# 3. Clone + install deps into vendor/
chmod +x scripts/*.sh
./scripts/bootstrap_deps.sh

# 4. Point SDK at your serial port (B601-DM)
#    vendor/reBotArm_control_py/config/rebotarm.yaml
#      hardware_yaml: "rebotarm_dm.yaml"
#    vendor/reBotArm_control_py/config/rebotarm_dm.yaml
#      channel: /dev/ttyACM0   # from find_ports

# 5. Discover hardware
./scripts/grant_ports.sh
./scripts/find_ports.sh
./scripts/find_cameras.sh opencv

# 6. Zero / calibrate, then teleop or record
./scripts/sdk_example.sh 2_zero_and_read.py
./scripts/calibrate_leader.sh
./scripts/teleoperate.sh
./scripts/record.sh
```

---

## Configuration stubs

| File | Purpose |
|------|---------|
| `config/env.example.sh` | Ports, cameras, teleop, dataset vars for shell scripts |
| `config/ports.example.yaml` | Document follower / leader serial mapping |
| `config/cameras.example.yaml` | OpenCV / RealSense indices and MJPG settings |
| `config/teleop.example.yaml` | Robot / teleop types and joint direction signs |
| `config/dataset.example.yaml` | `repo_id`, episode counts, task string |
| `config/rebotarm.example.yaml` | Reminder: SDK `hardware_yaml` for DM vs RS |

After `bootstrap_deps.sh`, edit the **vendor** SDK configs for real control:

| SDK file | What to set |
|----------|-------------|
| `vendor/reBotArm_control_py/config/rebotarm.yaml` | `hardware_yaml: "rebotarm_dm.yaml"` |
| `vendor/reBotArm_control_py/config/rebotarm_dm.yaml` | `channel: /dev/ttyACM0` (your port) |

---

## Scripts

| Script | Action |
|--------|--------|
| `scripts/bootstrap_deps.sh` | Clone SDK + LeRobot plugins into `vendor/`, install |
| `scripts/grant_ports.sh` | `chmod 666` on `/dev/ttyACM*` / `/dev/ttyUSB*` |
| `scripts/find_ports.sh` | `lerobot-find-port` |
| `scripts/find_cameras.sh [opencv\|realsense]` | Enumerate cameras |
| `scripts/calibrate_leader.sh` | Calibrate reBot 102 leader |
| `scripts/teleoperate.sh [--with-joint-directions]` | Preview teleop + cameras |
| `scripts/record.sh [--with-joint-directions] [--resume]` | Record demos |
| `scripts/sdk_example.sh <file.py>` | Run SDK example via `uv` |

---

## Installation (manual)

If you prefer not to use `bootstrap_deps.sh`:

### 1. Install `uv`

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

### 2. ReBot SDK

```bash
git clone https://github.com/vectorBH6/reBotArm_control_py vendor/reBotArm_control_py
cd vendor/reBotArm_control_py && uv sync
```

### 3. LeRobot + plugins

```bash
cd vendor
git clone https://github.com/Seeed-Projects/lerobot.git
git clone https://github.com/Seeed-Projects/lerobot-teleoperator-rebot-arm-102.git
git clone https://github.com/Seeed-Projects/lerobot-robot-seeed-b601.git

pip install -e ./lerobot
pip install -e ./lerobot-teleoperator-rebot-arm-102
pip install -e ./lerobot-robot-seeed-b601
pip install motorbridge
```

### SDK modules (inside `vendor/reBotArm_control_py`)

| Path | Role |
|------|------|
| `reBotArm_control_py/actuator/` | Damiao / RobStride motor drivers |
| `reBotArm_control_py/kinematics/` | Pinocchio FK/IK, URDF, SE(3) |
| `reBotArm_control_py/controllers/` | Joint / task space loops |
| `reBotArm_control_py/trajectory/` | SE(3) geodesic + CLIK |
| `config/rebotarm.yaml` | Selects DM vs RS hardware YAML |
| `urdf/` | Robot models |

---

## Find ports and cameras

```bash
./scripts/grant_ports.sh
./scripts/find_ports.sh
./scripts/find_cameras.sh opencv
```

1. Unplug MotorsBus when `lerobot-find-port` asks, then press Enter
2. Put ports into `config/env.sh` and SDK `channel`
3. Use camera `Id` as `CAMERA_INDEX` / `index_or_path`

Typical mapping:
- **Follower (B601-DM):** `/dev/ttyACM*`
- **Leader (reBot 102):** `/dev/ttyUSB*`

Preview frames may appear under `~/lerobot/outputs/captured_images/`. Prefer direct USB ports (not hubs).

---

## Part 1 — SDK debug, kinematics, and control

From this repo (after bootstrap):

```bash
./scripts/sdk_example.sh 0x01damiao_test.py
./scripts/sdk_example.sh 2_zero_and_read.py
./scripts/sdk_example.sh 5_fk_test.py
./scripts/sdk_example.sh 6_ik_test.py
./scripts/sdk_example.sh 7_arm_ik_control.py
./scripts/sdk_example.sh 8_arm_traj_control.py
./scripts/sdk_example.sh 9_gravity_compensation.py
```

Or directly:

```bash
cd vendor/reBotArm_control_py
uv run python example/2_zero_and_read.py
```

### Single-motor console (`0x01damiao_test.py`)

| Command | Description |
|---------|-------------|
| `mit <pos> [vel kp kd tau]` | MIT position-velocity mode |
| `posvel <pos_deg> [vlim]` | Velocity-limited position |
| `vel <vel_rad_s>` | Pure velocity (rad/s) |
| `enable` / `disable` | Enable or disable motor |
| `set_zero` | Set current position as zero |
| `state` | Print current motor state |

### Zero calibration (`2_zero_and_read.py`)

Zeros all joints and streams live angles. Run after reconfiguration or drift.

### Forward / inverse kinematics

```text
# FK — six joint angles (degrees)
> 0 0 0 0 0 0
> 45 -30 15 -60 90 180

# IK — position (m) or position + orientation (deg)
> 0.25 0.0 0.15
> 0.25 0.0 0.15 0 0 0
```

### Real-time IK (`7_arm_ik_control.py`)

| Input | Action |
|-------|--------|
| `x y z [roll pitch yaw]` | Move to Cartesian target |
| `state` | Current and target state |
| `pos` | End-effector position |
| `q` / `quit` / `exit` | Stop and disconnect |

### Trajectory (`8_arm_traj_control.py`)

`x y z [roll pitch yaw] [duration]` — position in meters, orientation in **radians**, default duration `2.0` s.

### Gravity compensation (`9_gravity_compensation.py`)

Applies τ = g(q). Arm holds posture and feels compliant. Ctrl+C to stop.

---

## Part 2 — Teleoperation and datasets

### Calibrate

**Follower (B601-DM)** auto-calibrates each LeRobot run. Place it in zero pose with gripper closed first.

- Permissions: `./scripts/grant_ports.sh`
- Cache: `~/.cache/huggingface/lerobot/calibration/robots/`
- Recalibrate: delete that folder’s robot files and rerun

**Leader (reBot 102):**

```bash
./scripts/calibrate_leader.sh
```

Hold still at zero, press Enter. See zero pose on the [wiki](https://wiki.seeedstudio.com/rebot_arm_b601_dm_lerobot).

### Teleoperate

```bash
./scripts/teleoperate.sh
# if axes feel inverted:
./scripts/teleoperate.sh --with-joint-directions
```

### Record

```bash
./scripts/record.sh
./scripts/record.sh --with-joint-directions
./scripts/record.sh --resume
```

| `config/env.sh` var | Meaning |
|---------------------|---------|
| `DATASET_NUM_EPISODES` | Episodes to record |
| `DATASET_EPISODE_TIME_S` | Seconds per episode |
| `DATASET_RESET_TIME_S` | Reset window between episodes |
| `DATASET_PUSH_TO_HUB` | Upload to Hugging Face |
| `DATASET_SINGLE_TASK` | Task description |
| `DATASET_REPO_ID` | Local / hub dataset id |

Keyboard: **→** next episode · **←** re-record · **ESC** stop & upload.

### Recording best practices

**Do:** ≥50 episodes; fixed cameras; consistent grasps; objects always visible; one scene before variants.

**Don't:** Move cameras mid-run; mix behaviors; use USB hubs; pause mid-collection; change lighting abruptly.

Rule of thumb: you should be able to do the task using only the on-screen camera views.

---

## Suggested workflow

```text
bootstrap_deps + env.sh          →  deps + local ports
grant_ports + find_ports/cameras →  I/O mapped
sdk_example 0x01 / 2_zero        →  motors OK
sdk_example 5 / 6 / 7 / 8 / 9    →  kinematics + control OK
calibrate_leader                 →  teleop ready
teleoperate                      →  preview OK
record (≥50 episodes)            →  demos for IL
```

---

## Troubleshooting

| Issue | Fix |
|-------|-----|
| Permission denied on `/dev/tty*` | `./scripts/grant_ports.sh` |
| Wrong port | `./scripts/find_ports.sh` → update `config/env.sh` + SDK `channel` |
| Joints drift / wrong zero | `./scripts/sdk_example.sh 2_zero_and_read.py`; recalibrate leader; clear follower calibration cache |
| Camera not found | Direct USB; `./scripts/find_cameras.sh`; fix `CAMERA_INDEX` |
| Inverted leader axes | `./scripts/teleoperate.sh --with-joint-directions` |
| SDK / lerobot missing | `./scripts/bootstrap_deps.sh` |

---

*Based on the ReBot Arm B601-DM Developer Workshop (SDK, teleoperation, cameras, dataset recording).*
