#!/usr/bin/env bash
# retropie-scrape.sh - Skyscraper pipeline. Runs as root (restarts the tty session); Skyscraper runs as the game user.
#
#   (no args)            Nightly (retropie-scrape.timer): stop EmulationStation, gather new titles into the
#                        Skyscraper cache within a time budget, regenerate gamelists/media for systems whose
#                        cache changed, export ES-DE data for Windows, push ROM-tree changes, restart ES.
#   --bulk [system ...]  Gather only: no time budget, ES left running, no generate/export/push. For new systems
#                        and large ingests; run inside screen. Default: every populated system. The next nightly
#                        run generates and exports whatever bulk gathered.
#
# Gamelists and media go to the EmulationStation config tree ($GL/<system>), never into the bisynced ROM tree
# (library policy: roms holds games plus Translations/ and Homebrew/ only).
set -uo pipefail

GAME_USER="pi"
UHOME="/home/${GAME_USER}"
ROMS="${UHOME}/RetroPie/roms"
GL="/opt/retropie/configs/all/emulationstation/gamelists"
SOURCE="screenscraper"
NF="${UHOME}/.skyscraper/notfound"
LOGDIR="${UHOME}/rom-tools/logs"
LOG="$LOGDIR/retropie-scrape.log"

MODE=nightly
[ "${1:-}" = "--bulk" ] && { MODE=bulk; shift; }

mkdir -p "$LOGDIR"
# Skyscraper output is verbose: rotate at 20 MB, one previous generation kept.
if [ -f "$LOG" ] && [ "$(stat -c %s "$LOG")" -gt 20000000 ]; then mv -f "$LOG" "$LOG.1"; fi
exec >> "$LOG" 2>&1
echo "=== $(date -Iseconds) run started ($MODE) ==="

exec 9>/tmp/retropie-scrape.lock
flock -n 9 || { echo "Already running; exiting."; exit 0; }

T0=$(date +%s)
elapsed() { echo "$(( $(date +%s) - T0 ))s"; }

# as_user <timeout-s> "<cmd>": run as the game user inside timeout's process group. On timeout SIGINT reaches
# Skyscraper, which stops cleanly and saves its cache; SIGKILL follows after 120 s. (runuser -l swallowed the
# signal and killed Skyscraper, so an interrupted gather lost all progress - verified 2026-10-07.)
as_user() {
    timeout -s INT -k 120 "$1" setpriv --reuid="$GAME_USER" --regid="$GAME_USER" --init-groups \
        env -i HOME="$UHOME" USER="$GAME_USER" LOGNAME="$GAME_USER" PATH=/usr/local/bin:/usr/bin:/bin LANG=C.UTF-8 \
        bash -c "cd ~ && $2"
}

rom_count() { find "$ROMS/$1" -maxdepth 2 -type f ! -name gamelist.xml ! -path '*/media/*' | wc -l; }

# Populated, non-symlinked system folders (genesis -> megadrive is skipped), or the systems given.
systems() {
    if [ $# -gt 0 ]; then printf '%s\n' "$@"; return; fi
    local d
    for d in "$ROMS"/*/; do
        d="${d%/}"
        [ -L "$d" ] && continue
        [ -n "$(find "$d" -maxdepth 2 -type f ! -name gamelist.xml ! -path '*/media/*' -print -quit)" ] && basename "$d"
    done
}

# Titles ScreenScraper has no match for are excluded from later gathers (each retry costs ~45 s). Lists are
# cleared on the 1st of each month. A gather where more than half the system "is not found" is treated as an
# API outage and not recorded (2026-10-05: request timeouts put all 374 gamegear titles on the list).
record_notfound() {
    local s="$1" skipped="$2" marker="$3" n total
    [ "$skipped" -nt "$marker" ] || return 0
    n=$(grep -c . "$skipped" || true)
    [ "$n" -gt 0 ] || return 0
    total=$(rom_count "$s")
    if [ "$n" -gt 20 ] && [ $(( n * 2 )) -gt "$total" ]; then
        echo "  $n of $total not found: treated as a ScreenScraper outage, not recorded"
        return 0
    fi
    sort -u <(cat "$NF/$s.txt" 2>/dev/null) <(grep . "$skipped") > "$NF/$s.txt.new"
    mv -f "$NF/$s.txt.new" "$NF/$s.txt"
    chown "$GAME_USER": "$NF/$s.txt"
}

gather() {  # gather <system> <timeout-s>
    local s="$1" excl="" marker
    [ -s "$NF/$s.txt" ] && excl="--excludefrom '$NF/$s.txt'"
    marker="$(mktemp)"
    as_user "$2" "Skyscraper -p '$s' -s $SOURCE --flags unattend,onlymissing $excl" \
        || echo "  gather stopped at its time limit, or failed: $s"
    record_notfound "$s" "${UHOME}/.skyscraper/skipped-$s-$SOURCE.txt" "$marker"
    rm -f "$marker"
}

generate() {  # generate <system> <timeout-s>
    install -d -o "$GAME_USER" -g "$GAME_USER" "$GL/$1"
    as_user "$2" "Skyscraper -p '$1' -g '$GL/$1' -o '$GL/$1/media' --flags unattend" \
        || { echo "  generate failed or stopped: $1"; return 1; }
}

install -d -o "$GAME_USER" -g "$GAME_USER" "$NF"
rm -f "$NF"/*.txt.new
mapfile -t SYSTEMS < <(systems "$@")

if [ "$MODE" = bulk ]; then
    for s in "${SYSTEMS[@]}"; do
        echo "=== $s === (+$(elapsed))"
        gather "$s" 86400
        echo "  gather done (+$(elapsed))"
    done
    echo "Bulk gather complete. (+$(elapsed) total)"
    exit 0
fi

[ "$(date +%d)" = "01" ] && rm -f "$NF"/*.txt

if pgrep -f emulationstation >/dev/null; then
    echo "Stopping EmulationStation..."
    pkill -f emulationstation || true
    sleep 5
fi

# Always leave EmulationStation running when the script ends (success, failure or timeout).
restart_es() {
    trap - EXIT TERM INT
    echo "Ensuring EmulationStation is running..."
    "${UHOME}/bin/retropie-es-ensure.sh" --force
    "${UHOME}/bin/retropie-es-ensure.sh" --check
}
trap restart_es EXIT
trap 'echo "Terminated (timeout or signal)."; exit 143' TERM INT

# Budget inside the unit's 1 h TimeoutStartSec: gather 15 min, generate 10, export 15, push 10, leaving ~10 min
# for ES stop/restart. Each gather gets only what is left of its phase, so one slow system cannot starve the
# rest; an interrupted gather resumes next night from the saved cache. The start system rotates daily.
n=${#SYSTEMS[@]}
off=$(( 10#$(date +%j) % (n > 0 ? n : 1) ))
ORDER=("${SYSTEMS[@]:$off}" "${SYSTEMS[@]:0:$off}")

END=$(( $(date +%s) + 900 ))
for s in "${ORDER[@]}"; do
    left=$(( END - $(date +%s) ))
    [ "$left" -lt 60 ] && { echo "--- $s (gather budget used; resumes next run)"; continue; }
    echo "=== $s === (+$(elapsed))"
    gather "$s" "$left"
    echo "  gather done (+$(elapsed))"
done

# Regenerate only systems whose cache content changed since their last generate. Compared by checksum: a gather
# rewrites db.xml every night even when nothing was added, so its timestamp says nothing.
END=$(( $(date +%s) + 600 ))
for s in "${SYSTEMS[@]}"; do
    db="${UHOME}/.skyscraper/cache/$s/db.xml"
    gl="$GL/$s/gamelist.xml"
    sum="$GL/$s/.cache-md5"
    [ -f "$db" ] || continue
    cur=$(md5sum < "$db" | cut -d' ' -f1)
    [ -f "$gl" ] && [ "$cur" = "$(cat "$sum" 2>/dev/null)" ] && continue
    left=$(( END - $(date +%s) ))
    [ "$left" -lt 30 ] && { echo "--- generate $s (budget used; next run)"; continue; }
    echo "  generate $s (+$(elapsed))"
    generate "$s" "$left" && { echo "$cur" > "$sum"; chown "$GAME_USER": "$sum"; }
done

echo "Exporting ES-DE gamelists/media... (+$(elapsed))"
as_user 900 "${UHOME}/bin/retropie-esde-export.sh" || echo "  ES-DE export stopped at its time limit, or failed"

echo "Pushing ROM-tree changes to OneDrive... (+$(elapsed))"
as_user 600 "${UHOME}/bin/retropie-sync.sh" || echo "  post-scrape sync stopped at its time limit, or failed"

restart_es

echo "Scrape complete. (+$(elapsed) total)"
