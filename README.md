# CH552 Text Macropad Firmware

Custom firmware for the common 3-key + 1-knob CH552 USB macropad.

This build stores the behavior directly in the device, so the macropad can be moved between computers without any host-side helper software.

![CH552 macropad](img/keyboard.jpeg)

## Features

- Button 1 types `Tak`
- Button 2 types `Nie`
- Button 3 types `Make no mistakes`
- Encoder counter-clockwise sends `Volume Down`
- Encoder press sends `Mute`
- Encoder clockwise sends `Volume Up`

The board also has three addressable RGB LEDs. This firmware keeps LED support from the base project.

## Why This Exists

The stock Windows software for these pads is poor, and the stock device firmware has a short macro length limit on the `1189:8890` variant. This firmware removes that limitation by replacing the device firmware entirely.

Compared with the original open-source firmware this repo is based on, this version:

- removes the on-device configuration menu
- fixes the profile to one purpose-built layout
- adds HID `Consumer Control` support so the knob can send `volume up`, `volume down`, and `mute`

## Hardware

This firmware targets the CH552 3-button macropad variant shown above.

Pin mapping used by the project:

- Button 1: `P16`
- Button 2: `P17`
- Button 3: `P11`
- Encoder button: `P33`
- Encoder A: `P31`
- Encoder B: `P30`
- LED data: `P34`

## Bootloader Entry

### First flash

Short `R12` while plugging the board into USB.

Reference photo:

![R12 bootloader short](img/short.jpeg)

### Later reflashes

After this firmware is installed, you can enter bootloader again by:

- holding the encoder button while plugging in USB
- or pressing all buttons at the same time while the firmware is running

## Build

Install `arduino-cli` and the CH55xDuino board package:

```sh
arduino-cli config init --overwrite
arduino-cli config set board_manager.additional_urls https://raw.githubusercontent.com/DeqingSun/ch55xduino/ch55xduino/package_ch55xduino_mcs51_index.json
arduino-cli core update-index
arduino-cli core install CH55xDuino:mcs51@0.0.25
```

Compile:

```sh
./scripts/compile.sh
```

Board settings used by this repo:

- Board: `CH552 Board`
- FQBN: `CH55xDuino:mcs51:ch552:bootloader_pin=p36,clock=16internal,upload_method=usb,usb_settings=user148`
- Bootloader pin: `P3.6 (D+) pull-up`
- Clock: `16 MHz (internal)`
- Upload method: `USB`
- USB setting: `USER CODE w/148B USB RAM`

## Flash

Once the device is in USB bootloader mode:

```sh
./scripts/flash.sh
```

This script uses the `vnproch55x` tool from CH55xDuino and flashes the hex built into `build/`.

A prebuilt artifact from the last successful local build is also included here:

- [`dist/ch552-text-macropad-firmware.hex`](dist/ch552-text-macropad-firmware.hex)

## Repository Layout

- `ch552-text-macropad-firmware.ino`: Arduino entry point
- `configuration.cpp`: fixed user-facing key layout
- `src/userUsbHidKeyboardMouse/USBconstant.c`: HID report descriptor with keyboard, mouse and consumer-control reports
- `src/userUsbHidKeyboardMouse/USBHIDKeyboardMouse.c`: HID send logic
- `scripts/compile.sh`: reproducible local build command
- `scripts/flash.sh`: reproducible local flash command

## Attribution

This repository is a derivative of:

- [`eccherda/ch552g_mini_keyboard`](https://github.com/eccherda/ch552g_mini_keyboard)

The original project provided the base firmware structure, board support, LED behavior, and bootloader flow. This repo adapts it into a fixed-function text/macropad firmware.

## License

The upstream project ships with a Creative Commons Attribution-ShareAlike 3.0 license file, which is preserved in this repository as [`LICENCE`](LICENCE).
