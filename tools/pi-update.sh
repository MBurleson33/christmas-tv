#!/usr/bin/env bash
# Run on the Pi: pulls the latest display code and rebuilds the playlist
# from whatever songs are sitting in music/ on the Pi.
cd "$(dirname "$0")/.." || exit 1
git checkout -- music/playlist.js 2>/dev/null
git pull --ff-only -q
bash tools/make-playlist.sh
