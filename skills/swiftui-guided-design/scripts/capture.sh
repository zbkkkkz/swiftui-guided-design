#!/usr/bin/env bash
# capture.sh: reproducible simulator screenshot of one screen.
#
# Usage: capture.sh <simulator-udid> <bundle-id> <out.png> [appearance] [content-size] [-- app launch args...]
#   appearance:   light (default) | dark
#   content-size: large (default) | extra-small ... accessibility-extra-extra-extra-large
# Example:
#   capture.sh "$UDID" com.example.App home.png light large -- -screen home
#
# The app should open the requested screen with fixture data when given its launch arguments.
set -euo pipefail

udid="$1"; bundle="$2"; out="$3"; shift 3
appearance="light"; size="large"
if [[ $# -gt 0 && "$1" != "--" ]]; then appearance="$1"; shift; fi
if [[ $# -gt 0 && "$1" != "--" ]]; then size="$1"; shift; fi
if [[ $# -gt 0 && "$1" == "--" ]]; then shift; fi

xcrun simctl bootstatus "$udid" -b >/dev/null
xcrun simctl status_bar "$udid" override --time 9:41 --dataNetwork wifi --wifiMode active --wifiBars 3 \
  --cellularMode active --cellularBars 4 --batteryState charged --batteryLevel 100
xcrun simctl ui "$udid" appearance "$appearance"
xcrun simctl ui "$udid" content_size "$size"
xcrun simctl launch --terminate-running-process "$udid" "$bundle" "$@" >/dev/null
sleep "${CAPTURE_SETTLE_SECONDS:-2.5}"   # let launch animations finish
xcrun simctl io "$udid" screenshot "$out" >/dev/null
echo "$out ($appearance, $size)"
