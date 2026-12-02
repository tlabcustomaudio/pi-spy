#!/usr/bin/env bash
# Capture 8 channels: capture.sh [seconds] [sample rate] [file.sr]
# Default 1 MHz: at 24 MHz the software often hangs (lygte-info review).
set -euo pipefail
S=${1:-10}; R=${2:-1m}; F=${3:-capture-$(date +%F_%H%M%S).sr}
sigrok-cli -d fx2lafw --config samplerate="$R" --time "${S}s" -o "$F"
echo "Saved $F (open it in PulseView; decode e.g.:  sigrok-cli -i $F -P uart:baudrate=9600:rx=D0)"
