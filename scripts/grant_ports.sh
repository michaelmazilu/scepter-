#!/usr/bin/env bash
# Grant read/write on common serial device nodes (needs sudo).
set -euo pipefail

echo "Granting 666 on /dev/ttyACM* and /dev/ttyUSB* (and broad /dev/tty* as workshop fallback)..."
sudo chmod 666 /dev/ttyACM* 2>/dev/null || true
sudo chmod 666 /dev/ttyUSB* 2>/dev/null || true
sudo chmod 666 /dev/tty* 2>/dev/null || true
ls -l /dev/ttyACM* /dev/ttyUSB* 2>/dev/null || echo "No ACM/USB serial devices currently present."
