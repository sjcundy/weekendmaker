#!/usr/bin/env bash
# retropie-backup.sh - archive RetroPie config, gamelists and saves to OneDrive.
# Retention (2026-09-22): newest 7 nightlies on OneDrive; gamelist media excluded (regenerable from Skyscraper cache).
# Baseline lives in Backups/pinned/ - the prune below lists only the top level, so pinned/ is never touched.
set -euo pipefail

LOGDIR="$HOME/rom-tools/logs"
mkdir -p "$LOGDIR"
exec >> "$LOGDIR/retropie-backup.log" 2>&1
echo "=== $(date -Iseconds) run started ==="

REMOTE="onedrive"
REMOTE_PATH="Gaming/RetroPie/Backups"
STAGE="${HOME}/.cache/retropie-backup"
KEEP_LOCAL=2
KEEP_REMOTE=7
INCLUDE_BIOS=0

LOCK="/tmp/retropie-backup.lock"
exec 9>"$LOCK"
if ! flock -n 9; then echo "A backup is already running; exiting."; exit 0; fi

command -v rclone >/dev/null 2>&1 || { echo "ERROR: rclone not installed." >&2; exit 1; }
rclone listremotes | grep -qx "${REMOTE}:" || { echo "ERROR: remote '${REMOTE}:' not configured. Run: rclone config" >&2; exit 1; }

HOST="$(hostname -s)"
STAMP="$(date +%Y-%m-%d-%H%M)"
ARCHIVE="${HOST}-retropie-${STAMP}.tar.gz"
mkdir -p "$STAGE"

LIST="$(mktemp)"; trap 'rm -f "$LIST"' EXIT
add() { [ -e "$1" ] && printf '%s\n' "$1" >> "$LIST"; return 0; }

add /opt/retropie/configs
add "${HOME}/.emulationstation/es_settings.cfg"
add "${HOME}/.emulationstation/es_input.cfg"
add "${HOME}/.emulationstation/es_systems.cfg"
add "${HOME}/.emulationstation/collections"
add "${HOME}/.skyscraper/config.ini"
add "${HOME}/.skyscraper/artwork.xml"
add /etc/samba/smb.conf
add /boot/firmware/config.txt
add "${HOME}/bin"
add /etc/default/fluidsynth
for f in /etc/systemd/system/retropie-*; do add "$f"; done
while IFS= read -r -d "" f; do add "$f"; done < <(find "${HOME}/.skyscraper/cache" -maxdepth 2 -type f \( -name "db.xml" -o -name "quickid.xml" -o -name "priorities.xml" \) -print0 2>/dev/null)

while IFS= read -r -d '' f; do printf '%s\n' "$f" >> "$LIST"; done < <(
  find "${HOME}/RetroPie/roms" -maxdepth 3 -type f \
    \( -name 'gamelist.xml' \
    -o -name '*.srm' -o -name '*.sav' -o -name '*.state' \
    -o -name '*.state[0-9]' -o -name '*.auto' \
    -o -name '*.mcr' -o -name '*.rtc' -o -name '*.eep' \
    -o -name '*.fla' -o -name '*.mpk' \) -print0 2>/dev/null
)

[ "$INCLUDE_BIOS" -eq 1 ] && add "${HOME}/RetroPie/BIOS"

COUNT="$(wc -l < "$LIST")"
[ "$COUNT" -gt 0 ] || { echo "ERROR: nothing matched - refusing to upload an empty archive." >&2; exit 1; }
echo "Archiving ${COUNT} paths..."

tar -czf "${STAGE}/${ARCHIVE}" --ignore-failed-read \
  --exclude="opt/retropie/configs/all/skyscraper/cache" \
  --exclude="opt/retropie/configs/all/retroarch/shaders/.git" \
  --exclude="opt/retropie/configs/all/emulationstation/gamelists/*/media" \
  -T "$LIST" 2>/dev/null
echo "Created ${ARCHIVE} ($(du -h "${STAGE}/${ARCHIVE}" | cut -f1))"

rclone copy "${STAGE}/${ARCHIVE}" "${REMOTE}:${REMOTE_PATH}/" \
  --transfers=1 --retries=3 --low-level-retries=10 --stats-one-line
echo "Uploaded to ${REMOTE}:${REMOTE_PATH}/${ARCHIVE}"

echo "Mirroring Skyscraper cache (copy, never deletes)..."
rclone copy "${HOME}/.skyscraper/cache" "${REMOTE}:${REMOTE_PATH}/skyscraper-cache" \
  --transfers=4 --retries=3 --stats-one-line || echo "WARN: cache mirror failed"

REMOTE_OLD="$(rclone lsf --files-only "${REMOTE}:${REMOTE_PATH}/" --include "${HOST}-retropie-*.tar.gz" | sort | head -n "-${KEEP_REMOTE}" || true)"
if [ -n "$REMOTE_OLD" ]; then
  while IFS= read -r f; do
    [ -n "$f" ] || continue
    rclone deletefile "${REMOTE}:${REMOTE_PATH}/${f}" && echo "Pruned remote ${f}"
  done <<< "$REMOTE_OLD"
fi

find "$STAGE" -maxdepth 1 -name "${HOST}-retropie-*.tar.gz" -printf '%T@ %p\n' \
  | sort -rn | tail -n "+$((KEEP_LOCAL + 1))" | cut -d' ' -f2- \
  | while IFS= read -r f; do rm -f "$f"; echo "Pruned local $(basename "$f")"; done

echo "Backup complete."
