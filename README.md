# christmas-tv

Full-screen Christmas display for the living room TV, run on a Raspberry Pi in Chromium kiosk mode.

Shows a snowy-night countdown to Christmas full time. Two more scenes are built in and can be switched on via `CONFIG.scenes`: a candlelit Advent wreath with a daily verse (WEB), and a fireplace with stockings.

Edit the `CONFIG` block near the top of the script in `index.html` (family name, backdrops and how often they change, stocking names, location for weather, photos). Preview a backdrop with `?bg=cabin`, `?bg=bethlehem`, `?bg=candles` or `?bg=twilight`.

Keyboard: ← / → switch scenes, P pauses rotation. The page reloads itself at 3am daily.
