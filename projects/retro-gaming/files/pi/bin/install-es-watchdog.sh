#!/usr/bin/env bash
# One-time installer (run with sudo). Makes EmulationStation self-healing:
#  1. retropie-scrape.service: ExecStopPost always runs the ensure script, even after a timeout/kill/failure.
#  2. retropie-es-watchdog.timer: every 5 min (and 3 min after boot) starts ES if it is not running.
set -euo pipefail
[ "$(id -u)" -eq 0 ] || { echo "Run with: sudo bash $0"; exit 1; }
E=/home/pi/bin/retropie-es-ensure.sh
chmod +x "$E"
mkdir -p /etc/systemd/system/retropie-scrape.service.d
cat > /etc/systemd/system/retropie-scrape.service.d/es-ensure.conf <<UNIT
[Service]
ExecStopPost=$E --force
UNIT
cat > /etc/systemd/system/retropie-es-watchdog.service <<UNIT
[Unit]
Description=Ensure EmulationStation is running

[Service]
Type=oneshot
ExecStart=$E
UNIT
cat > /etc/systemd/system/retropie-es-watchdog.timer <<UNIT
[Unit]
Description=Ensure EmulationStation is running (every 5 min)

[Timer]
OnBootSec=3min
OnUnitActiveSec=5min
AccuracySec=15s

[Install]
WantedBy=timers.target
UNIT
systemctl daemon-reload
systemctl enable --now retropie-es-watchdog.timer
systemctl list-timers retropie-es-watchdog.timer --no-pager
systemctl show retropie-scrape.service -p ExecStopPost | cut -c1-200
echo "Installed. ES will be started within 5 minutes if it is not running."
