#!/usr/bin/env bash
#
# Records the walkthrough attached to App Review Information.
#
# Not an App Preview. That one is capped at 30 seconds, has to be exactly
# 886x1920 for the 6.9" slot, and Apple expects footage captured on a real
# device — a simulator recording risks a rejection of its own. This is the
# attachment a reviewer opens beside the app, and it has no such rules, so it
# runs long enough to actually show the features the 4.2 reply claims.
#
# The tour is driven by an integration test rather than tapped by hand, so
# re-recording after a copy change is this command again rather than a careful
# afternoon. See packages/app/integration_test/review_walkthrough.dart.
#
# Production data and no debug banner: a reviewer looking at local prices
# behind a red ribbon learns nothing about the shipped app.
#
# Usage: tool/video.sh [device-udid]
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
# shellcheck source=tool/defines.sh
source "$ROOT/tool/defines.sh"

# The 6.9" simulator, which is the size the store screenshots use. Any booted
# device works; passing a udid is for recording a second size.
DEVICE="${1:-$(xcrun simctl list devices booted -j |
  /usr/bin/python3 -c 'import json,sys
devices = [d for v in json.load(sys.stdin)["devices"].values() for d in v]
print(devices[0]["udid"] if devices else "")')}"

if [[ -z "$DEVICE" ]]; then
  echo "no booted simulator. Start one, or pass a udid:" >&2
  echo "  xcrun simctl boot 'iPhone 17 Pro Max' && tool/video.sh" >&2
  exit 1
fi

BUNDLE=ni.devotion.powerbill
OUT="$ROOT/store/video"
mkdir -p "$OUT"
RAW="$OUT/review-walkthrough.mp4"

# The backstop, not the plan. Recording normally stops when the tour does; this
# is only what keeps a stalled run from recording until the disk notices.
TOUR_SECONDS="${TOUR_SECONDS:-240}"
DONE="$OUT/.tour-finished"
rm -f "$DONE"

# Recording starts when the app does, not when this script does. `flutter test`
# builds first, and on a cold build that is a minute of somebody's home screen
# at the head of the video.
#
# It stops on whichever comes first, the tour finishing or the clock, and the
# clock is why. The tour ends by switching a price alert on, which asks iOS for
# notification permission, and that alert cannot be answered from a driven
# test: `simctl privacy` has no notifications service, and the alert is the
# app's own modal rather than anything in the Flutter view, so the driver
# behind it can stall instead of exiting. Tied to the driver alone, the
# recorder would then be killed mid-write and leave a zero-byte file.
#
# The app is stopped first in case it is still up from a previous run: the
# watcher tests for a running process, and one already running would start the
# recorder during the build.
#
# Restarted rather than just terminated, and this is not belt and braces. The
# previous run ends with the iOS permission alert on screen, and that alert
# belongs to SpringBoard rather than to the app: killing the app leaves it up,
# nothing here can answer it, and it then covers the whole of the next
# recording. A recorder left over from an interrupted run is stuck the same
# way, and the next one fails with "Host recording is already in progress" and
# writes nothing. A fresh boot clears both.
pkill -INT -f "simctl io .* recordVideo" >/dev/null 2>&1 || true
echo "==> restarting $DEVICE"
xcrun simctl shutdown "$DEVICE" >/dev/null 2>&1 || true
xcrun simctl boot "$DEVICE" >/dev/null 2>&1 || true
xcrun simctl bootstatus "$DEVICE" >/dev/null 2>&1 || true

echo "==> waiting for the app to launch on $DEVICE"
(
  # A running process, not a registered job: `launchctl list` reports installed
  # apps that are not running with `-` where the pid goes, and matching those
  # starts the recorder during the build.
  until xcrun simctl spawn "$DEVICE" launchctl list 2>/dev/null |
    awk -v app="$BUNDLE" '$1 ~ /^[0-9]+$/ && $3 ~ app {found=1} END {exit !found}'
  do sleep 0.5; done
  echo "==> recording, up to ${TOUR_SECONDS}s"
  xcrun simctl io "$DEVICE" recordVideo --codec h264 --force "$RAW" &
  inner=$!
  for _ in $(seq 1 $((TOUR_SECONDS * 2))); do
    [[ -e "$DONE" ]] && break
    sleep 0.5
  done
  # SIGINT rather than SIGTERM: simctl finalises the container on an interrupt
  # and truncates the file on anything harsher.
  kill -INT $inner 2>/dev/null || true
  wait $inner 2>/dev/null || true
) &
RECORDER=$!
trap 'kill -INT $RECORDER 2>/dev/null || true' EXIT

cd "$ROOT/packages/app"
# Not fatal. A tour that stalls on the permission alert has already recorded
# everything worth recording, and the file is finalised by the clock above.
flutter test integration_test/review_walkthrough.dart \
  -d "$DEVICE" --flavor development \
  --dart-define debug=false "${DEFINES[@]}" ||
  echo "==> the tour did not exit cleanly; the recording is still complete" >&2

echo "==> finishing the recording"
touch "$DONE"
wait $RECORDER 2>/dev/null || true
trap - EXIT
rm -f "$DONE"
# The permission alert is left on screen otherwise, and the next run starts
# behind it.
xcrun simctl terminate "$DEVICE" "$BUNDLE" >/dev/null 2>&1 || true

# The head of the file is the integration harness's black "Test starting..."
# screen, which is nobody's idea of an opening shot. Cut by looking for it
# rather than by guessing a number of seconds: how long it lasts depends on how
# fast the app boots, and it is the only pure black in the recording.
if command -v ffmpeg >/dev/null && command -v ffprobe >/dev/null; then
  START="$(ffmpeg -hide_banner -i "$RAW" -vf blackdetect=d=0.4:pix_th=0.06 \
    -f null - 2>&1 | sed -n 's/.*black_start:0 .*black_end:\([0-9.]*\).*/\1/p' |
    head -1)"
  if [[ -n "$START" ]]; then
    ffmpeg -hide_banner -loglevel error -y -ss "$START" -i "$RAW" \
      -c:v libx264 -crf 20 -preset medium -pix_fmt yuv420p -an "$RAW.trimmed" &&
      mv "$RAW.trimmed" "$RAW"
    echo "==> trimmed ${START}s of harness screen from the head"
  fi
else
  echo "ffmpeg is not installed, so the harness screen is still at the head" >&2
fi

echo
echo "recorded  $RAW ($(ffprobe -v error -show_entries format=duration \
  -of csv=p=0 "$RAW" 2>/dev/null | cut -d. -f1)s)"
echo "upload it under App Store Connect > App Review Information > Attachment"
echo
echo "It ends on the iOS permission prompt, which is where it has to end: no"
echo "tool can answer that alert, so tap Allow yourself if you want the"
echo "notification arriving on camera too."
