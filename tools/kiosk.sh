#!/usr/bin/env bash
# Starts the Christmas display full screen. Called from ~/.config/labwc/autostart
DIR="$(cd "$(dirname "$0")/.." && pwd)"
sleep 8                                   # give Wi-Fi a moment to connect
bash "$DIR/tools/pi-update.sh"            # pull latest code + rebuild the playlist
BROWSER="$(command -v chromium || command -v chromium-browser)"
# hide the mouse pointer (labwc keybind Alt+Super+H → HideCursor), once Chromium is up
if command -v wtype >/dev/null; then
  ( for t in 20 60; do sleep $t; wtype -M alt -M logo h -m alt -m logo; done ) &
fi
# if Chromium ever crashes or is closed, start it again
while true; do
  "$BROWSER" --kiosk --noerrdialogs --disable-infobars --incognito \
  --password-store=basic --autoplay-policy=no-user-gesture-required \
  --check-for-update-interval=31536000 "file://$DIR/index.html"
  sleep 5
done
