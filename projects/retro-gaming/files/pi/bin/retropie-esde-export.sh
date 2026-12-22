#!/usr/bin/env bash
# Build ES-DE gamelists + media from the Skyscraper cache (no ScreenScraper requests) and publish them
# one-way to OneDrive Gaming/ES-DE. Pi-owned folder: do not edit on Windows.
# Incremental: a system is rebuilt and uploaded only when its Skyscraper cache changed since its last
# successful export (cache checksum in $OUT/.stamps, not uploaded; db.xml is rewritten nightly, so mtime is useless). An interrupted run resumes where it stopped.
#   --full   rebuild and upload every system.
# CONTRACT:
#   system names fixed: coleco->colecovision; fba stays fba (NOT fbneo: ES-DE built-in fba cannot be suppressed on Windows), others unchanged. Windows depends on them.
#   no <alternativeEmulator> needed; Windows sets emulator defaults in custom_systems.
set -uo pipefail
OUT="${HOME}/esde-export"
STAMPS="$OUT/.stamps"
ROMS="${HOME}/RetroPie/roms"
REMOTE="onedrive:Gaming/ES-DE"
# --checksum: Skyscraper rewrites media with new mtimes on every export; compare content so unchanged files are not re-uploaded.
RCLONE=(/usr/local/bin/rclone --checksum --transfers 4 --retries 3 --stats-one-line)
LOCK="/tmp/retropie-esde-export.lock"
exec 9>"$LOCK"; flock -n 9 || { echo "Already running; exiting."; exit 0; }
FULL=0; [ "${1:-}" = "--full" ] && FULL=1
mkdir -p "$STAMPS"
declare -A MAP=([coleco]=colecovision)
updated=0
for d in "$ROMS"/*/; do
  dir="${d%/}"; s="$(basename "$dir")"
  [ -L "$dir" ] && continue
  case "$s" in pc|scummvm|zmachine|love|arcade|neogeo|ports) continue ;; esac
  [ -n "$(find "$dir" -maxdepth 2 -type f ! -name gamelist.xml ! -path "*/media/*" -print -quit)" ] || continue
  db="${HOME}/.skyscraper/cache/$s/db.xml"; st="$STAMPS/$s"
  cur=$( [ -f "$db" ] && md5sum < "$db" | cut -d' ' -f1 )
  if [ "$FULL" -eq 0 ] && [ -f "$st" ] && [ "$cur" = "$(cat "$st")" ]; then continue; fi
  e="${MAP[$s]:-$s}"
  echo "=== $s -> $e"
  if Skyscraper -p "$s" -f esde -i "$dir" -g "$OUT/gamelists/$e" -o "$OUT/downloaded_media/$e" --flags unattend,relative >/dev/null 2>&1 \
     && "${RCLONE[@]}" sync "$OUT/gamelists/$e" "$REMOTE/gamelists/$e" \
     && "${RCLONE[@]}" sync "$OUT/downloaded_media/$e" "$REMOTE/downloaded_media/$e"; then
    echo "$cur" > "$st"; updated=$((updated + 1))
  else
    echo "  export failed: $s"
  fi
done
echo "ES-DE export complete. ($updated systems updated)"
