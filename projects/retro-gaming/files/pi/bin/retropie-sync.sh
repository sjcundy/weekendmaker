#!/usr/bin/env bash
# Bidirectional sync between OneDrive and the Pi's ROM tree.
# First run must be:  retropie-sync.sh --resync
set -euo pipefail

LOGDIR="$HOME/rom-tools/logs"
mkdir -p "$LOGDIR"
exec >> "$LOGDIR/retropie-sync.log" 2>&1
echo "=== $(date -Iseconds) run started ==="

PATH1="onedrive:Gaming/RetroPie/roms"
PATH2="${HOME}/RetroPie/roms"

LOCK="/tmp/retropie-sync.lock"
exec 9>"$LOCK"
flock -n 9 || { echo "Already running; exiting."; exit 0; }

ARGS=(
  --create-empty-src-dirs
  --conflict-resolve newer
  --conflict-loser num
  --max-delete 25
  --check-access
  --resilient --recover
  --transfers 4 --checkers 8
  --retries 3
  --stats-one-line
)

case "${1:-}" in
  --resync)  ARGS+=(--resync --resync-mode newer) ;;
  --dry-run) ARGS+=(--dry-run) ;;
esac

rclone bisync "$PATH1" "$PATH2" "${ARGS[@]}"
echo "Sync complete."
