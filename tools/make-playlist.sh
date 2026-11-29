#!/usr/bin/env bash
# Lists every audio file in music/ into music/playlist.js
cd "$(dirname "$0")/../music" || exit 1
{
  echo "// Auto-generated list of songs in this folder. Regenerate with tools/make-playlist.sh"
  echo "window.PLAYLIST = ["
  find . -maxdepth 1 -type f \( -iname '*.mp3' -o -iname '*.m4a' -o -iname '*.ogg' -o -iname '*.wav' -o -iname '*.flac' \) \
    -printf '%f\n' | sort | sed 's/\\/\\\\/g; s/"/\\"/g; s/.*/  "&",/'
  echo "];"
} > playlist.js
echo "playlist.js: $(grep -c '",' playlist.js) songs"
