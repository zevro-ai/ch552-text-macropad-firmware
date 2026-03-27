#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FQBN="CH55xDuino:mcs51:ch552:bootloader_pin=p36,clock=16internal,upload_method=usb,usb_settings=user148"

mkdir -p "$ROOT_DIR/build"

arduino-cli compile \
  --fqbn "$FQBN" \
  --output-dir "$ROOT_DIR/build" \
  "$ROOT_DIR"

echo "Built firmware:"
echo "  $ROOT_DIR/build/ch552-text-macropad-firmware.ino.hex"
