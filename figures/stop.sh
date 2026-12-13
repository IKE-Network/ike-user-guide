#!/bin/zsh
# Quit the figures Komet started by launch.sh, and remove its copy of the knowledge base.
#
#   figures/stop.sh <work folder> [--keep-store]
#
# Only the Komet listening on KOMET_DRIVER_PORT whose pid launch.sh recorded is stopped:
# another Komet on this computer may be someone's own.
set -eu
WORK=${1:?usage: stop.sh <work folder> [--keep-store]}
PORT=${KOMET_DRIVER_PORT:-48741}
STORE=$HOME/Solor/${KOMET_FIGURES_STORE:-help-figures}
D=${0:A:h}/drive.sh

recorded=$(cat $WORK/komet.pid 2>/dev/null || true)
listener=$(lsof -nP -t -iTCP:$PORT -sTCP:LISTEN 2>/dev/null || true)
if [[ -n $listener ]]; then
    # launchKomet execs java, so the recorded pid is the listener's.
    if [[ -n $recorded && $listener != $recorded ]]; then
        print -u2 "The listener on port $PORT is pid $listener, not $recorded: not stopping it."
        exit 1
    fi
    for w in $(KOMET_DRIVER_PORT=$PORT $D windows | grep -o "^[0-9]*: Stage 'Journal" | cut -d: -f1 | sort -rn); do
        KOMET_DRIVER_PORT=$PORT $D close $w >/dev/null || true
    done
    KOMET_DRIVER_PORT=$PORT $D quit || true
    for i in {1..30}; do
        kill -0 $listener 2>/dev/null || break
        sleep 1
    done
    if kill -0 $listener 2>/dev/null; then
        print -u2 "Komet (pid $listener) is still running."
        exit 1
    fi
    print "Komet (pid $listener) has quit."
fi
if [[ ${2:-} != --keep-store && -d $STORE ]]; then
    rm -rf $STORE
    print "Removed $STORE."
fi
