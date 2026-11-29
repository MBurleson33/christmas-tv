#!/usr/bin/env bash
# Starts the Christmas display full screen. Called from ~/.config/labwc/autostart
DIR="$(cd "$(dirname "$0")/.." && pwd)"
sleep 8                                   # give Wi-Fi a moment to connect
bash "$DIR/tools/pi-update.sh"            # pull latest code + rebuild the playlist
BROWSER="$(command -v chromium || command -v chromium-browser)"
exec "$BROWSER" --kiosk --noerrdialogs --disable-infobars --incognito \
  --password-store=basic --autoplay-policy=no-user-gesture-required \
  --check-for-update-interval=31536000 "file://$DIR/index.html"
