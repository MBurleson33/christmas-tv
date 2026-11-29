Put .mp3 / .m4a / .ogg files here. They play shuffled in the background.

On the Pi: copy songs into ~/christmas-tv/music/ and run tools/pi-update.sh
(it rebuilds playlist.js). Songs uploaded to GitHub instead get their
playlist rebuilt automatically by the "Update music playlist" action.

File names become the "Now playing" text: "Silent Night - Pentatonix.mp3"
shows as "Silent Night - Pentatonix" (a leading track number is dropped).
