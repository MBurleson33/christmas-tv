# christmas-tv

Full-screen Christmas display for the living room TV, run on a Raspberry Pi in Chromium kiosk mode.

Shows a snowy-night countdown to Christmas full time. Two more scenes are built in and can be switched on via `CONFIG.scenes`: a candlelit Advent wreath with a daily verse (WEB), and a fireplace with stockings.

Edit the `CONFIG` block near the top of the script in `index.html` (family name, backdrops and how often they change, stocking names, location for weather, photos). Ten backdrops rotate hourly (cabin, cozy, wisemen, barn, shepherds, train, cocoa, mainstreet, frosty, nativity); the nativity shows all day Dec 24–25. Preview one with `?bg=NAME`.

Keyboard: ← / → switch scenes, P pauses rotation. The page reloads itself at 3am daily. On the Pi, `tools/self-heal.sh` (run automatically at boot) turns on the hardware watchdog and reboots the Pi nightly at 3am, logging power/heat status to `/var/log/christmas-tv-health.log`.
