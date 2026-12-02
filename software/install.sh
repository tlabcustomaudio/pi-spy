#!/usr/bin/env bash
# PI SPY: software for the Raspberry Pi (Raspberry Pi OS / Debian). NOT yet tried on a Pi.
set -euo pipefail
sudo apt update
sudo apt install -y sigrok-cli pulseview sigrok-firmware-fx2lafw   # fx2lafw firmware for the 8-channel Saleae clones
sudo usermod -aG plugdev "$USER"                                   # USB access without sudo (log in again)
echo "Done. Plug in the analyzer and try:  sigrok-cli --scan"
