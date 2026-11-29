#!/usr/bin/env bash
# Run on the Pi: pulls the latest display code and rebuilds the playlist
# from whatever songs are sitting in music/ on the Pi.
cd "$(dirname "$0")/.." || exit 1
# wait (up to ~60s) for the network so the pull doesn't fail right after boot
for i in $(seq 30); do getent hosts github.com >/dev/null 2>&1 && break; sleep 2; done
git checkout -- music/playlist.js 2>/dev/null
git pull --ff-only -q
bash tools/make-playlist.sh
