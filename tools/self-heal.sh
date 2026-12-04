#!/usr/bin/env bash
# Keeps the display from staying frozen. Run as root (pi-update.sh calls it
# with `sudo -n` at every boot). Safe to run again and again: it only changes
# things that aren't already set up.
#
#   1. Hardware watchdog: if the whole Pi locks up, it restarts by itself
#      within about 15 seconds.
#   2. Nightly reboot at 3:00 AM, so a hung browser never lasts past one night.
#      Before each reboot it logs the Pi's power/heat status to
#      /var/log/christmas-tv-health.log so we can see why it froze.
set -u
[ "$(id -u)" -eq 0 ] || { echo "self-heal: needs root, skipping"; exit 0; }

changed=0
put(){ # put <path> <content>: write only if different
  if [ "$(cat "$1" 2>/dev/null)" != "$2" ]; then
    mkdir -p "$(dirname "$1")"; printf '%s\n' "$2" > "$1"; changed=1
    echo "self-heal: wrote $1"
  fi
}

# 1. Watchdog ----------------------------------------------------------------
CFG=/boot/firmware/config.txt; [ -f "$CFG" ] || CFG=/boot/config.txt
if [ -f "$CFG" ] && ! grep -q '^dtparam=watchdog=on' "$CFG"; then
  printf '\n# christmas-tv: hardware watchdog\ndtparam=watchdog=on\n' >> "$CFG"
  echo "self-heal: enabled watchdog in $CFG"
fi
put /etc/systemd/system.conf.d/christmas-tv-watchdog.conf "[Manager]
RuntimeWatchdogSec=15
RebootWatchdogSec=2min"

# 2. Nightly reboot ----------------------------------------------------------
put /usr/local/bin/christmas-tv-health '#!/bin/sh
# Logs power/heat/memory, then trims the log to the last 200 lines
LOG=/var/log/christmas-tv-health.log
echo "$(date "+%F %T") $(vcgencmd get_throttled 2>/dev/null) $(vcgencmd measure_temp 2>/dev/null) mem_used_mb=$(free -m | awk "/Mem:/{print \$3}")" >> "$LOG"
tail -n 200 "$LOG" > "$LOG.tmp" && mv "$LOG.tmp" "$LOG"'
chmod 755 /usr/local/bin/christmas-tv-health
put /etc/systemd/system/christmas-tv-reboot.service "[Unit]
Description=Nightly reboot for the Christmas TV display

[Service]
Type=oneshot
ExecStartPre=-/usr/local/bin/christmas-tv-health
ExecStart=/bin/systemctl reboot"
put /etc/systemd/system/christmas-tv-reboot.timer "[Unit]
Description=Reboot the Christmas TV display every night at 3:00 AM

[Timer]
OnCalendar=*-*-* 03:00:00

[Install]
WantedBy=timers.target"

if [ "$changed" -eq 1 ]; then
  systemctl daemon-reload
  systemctl daemon-reexec          # picks up the watchdog setting
fi
systemctl is-enabled --quiet christmas-tv-reboot.timer || systemctl enable --now christmas-tv-reboot.timer
exit 0
