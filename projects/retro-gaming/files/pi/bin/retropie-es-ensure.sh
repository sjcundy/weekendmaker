#!/usr/bin/env bash
# Make sure EmulationStation is running on tty1 (RetroPie autostart: getty@tty1 autologin -> /etc/profile.d/10-retropie.sh).
# Runs as root. Usage: retropie-es-ensure.sh [--force] [--check]
#   --force  ignore the "scrape in progress" and "just booted" guards (used by ExecStopPost and the scrape script)
#   --check  report state only, change nothing (exit 0 = running, 1 = not running)
# Opt out (e.g. to sit at the shell on purpose): touch /home/pi/.es-watchdog-disable
set -u
LOG=/home/pi/rom-tools/logs/retropie-es-watchdog.log
DISABLE=/home/pi/.es-watchdog-disable
FORCE=0; CHECK=0
for a in "$@"; do case "$a" in --force) FORCE=1 ;; --check) CHECK=1 ;; esac; done

log() { echo "$(date -Iseconds) $*" >> "$LOG"; }
es_running() { pgrep -f '/usr/bin/emulationstation|supplementary/emulationstation/emulationstation' >/dev/null; }

if es_running; then
    [ "$CHECK" -eq 1 ] && echo "EmulationStation running"
    exit 0
fi
if [ "$CHECK" -eq 1 ]; then echo "EmulationStation NOT running"; exit 1; fi

[ -e "$DISABLE" ] && exit 0
# Never kill a game in progress.
if pgrep -x retroarch >/dev/null || pgrep -f runcommand.sh >/dev/null; then exit 0; fi
if [ "$FORCE" -eq 0 ]; then
    # Nightly scrape stops ES on purpose; it (and its ExecStopPost) restarts it afterwards.
    case "$(systemctl is-active retropie-scrape.service 2>/dev/null)" in activating|active|deactivating) exit 0 ;; esac
    # Autostart is still coming up after boot.
    awk '{exit !($1 < 180)}' /proc/uptime && exit 0
fi

log "EmulationStation not running (force=$FORCE); restarting getty@tty1"
systemctl restart getty@tty1
sleep 25
if es_running; then
    log "EmulationStation is running"
else
    log "WARNING: EmulationStation did not start after getty restart"
    exit 1
fi
