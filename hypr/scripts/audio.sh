#!/bin/sh
# PipeWire / WirePlumber / pipewire-pulse supervisor for the Hyprland session.
# Starts the stack in dependency order and restarts any component that dies,
# so clients such as Chromium stay on the PulseAudio/PipeWire path instead of
# falling back to raw ALSA and locking /dev/snd/pcmC0D0p.

RUNTIME="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
LOG="${TMPDIR:-/tmp}/opencode/audio-watchdog.log"
mkdir -p "$(dirname "$LOG")" 2>/dev/null

log() { printf '%s %s\n' "$(date '+%H:%M:%S')" "$*" >>"$LOG"; }

wait_for_socket() {
    i=0
    while [ ! -S "$RUNTIME/pipewire-0" ] && [ "$i" -lt 50 ]; do
        sleep 0.1
        i=$((i + 1))
    done
}

start_pipewire() {
    if ! pgrep -x pipewire >/dev/null 2>&1; then
        log "starting pipewire"
        setsid -f pipewire >>"$LOG" 2>&1
        wait_for_socket
    fi
}

start_wireplumber() {
    start_pipewire
    if ! pgrep -x wireplumber >/dev/null 2>&1; then
        log "starting wireplumber"
        setsid -f wireplumber >>"$LOG" 2>&1
    fi
}

start_pulse() {
    start_pipewire
    if ! pgrep -x pipewire-pulse >/dev/null 2>&1; then
        log "starting pipewire-pulse"
        setsid -f pipewire-pulse >>"$LOG" 2>&1
    fi
}

# First-run setup: bring the stack up in order, then pick the real sink.
start_pipewire
start_wireplumber
start_pulse

sleep 1
if wpctl status >/dev/null 2>&1; then
    sink=$(wpctl status 2>/dev/null | awk -F. '/Analog Stereo/ {gsub(/[^0-9]/, "", $1); print $1; exit}')
    if [ -n "$sink" ]; then
        wpctl set-default "$sink" >/dev/null 2>&1 || true
    fi
fi

# Supervision loop.
while :; do
    sleep 5
    if ! pgrep -x pipewire >/dev/null 2>&1; then
        log "pipewire died, restarting"
        start_pipewire
        start_wireplumber
        start_pulse
    elif ! pgrep -x wireplumber >/dev/null 2>&1; then
        log "wireplumber died, restarting"
        start_wireplumber
    elif ! pgrep -x pipewire-pulse >/dev/null 2>&1; then
        log "pipewire-pulse died, restarting"
        start_pulse
    fi
done
