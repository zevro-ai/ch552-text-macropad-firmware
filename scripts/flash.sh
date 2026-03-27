#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
HEX_PATH="${1:-$ROOT_DIR/build/ch552-text-macropad-firmware.ino.hex}"
PROGRAMMER="${PROGRAMMER:-$HOME/.arduino15/packages/CH55xDuino/tools/MCS51Tools/2023.10.10/linux/vnproch55x}"

if [[ ! -f "$HEX_PATH" ]]; then
  echo "Firmware hex not found: $HEX_PATH" >&2
  echo "Run scripts/compile.sh first or pass a path to a .hex file." >&2
  exit 1
fi

echo "Flashing $HEX_PATH"
echo "Expected target: CH552 in USB bootloader mode"

sudo "$PROGRAMMER" -r 2 -t CH552 -c 3 "$HEX_PATH"
