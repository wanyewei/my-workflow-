#!/bin/zsh
# Waits until a new comment carrying a marker appears.
# Usage: wait.sh <minutes> <session name or -> <marker> <command that prints the comments...>
# Prints one line and exits: REPORTED (0), SESSION_GONE (2: the session ended without it) or TIMEOUT (3).
LIMIT="$1"; NAME="$2"; MARKER="$3"; shift 3
[ -n "$LIMIT" ] && [ -n "$MARKER" ] && [ $# -gt 0 ] || {
  echo "usage: wait.sh <minutes> <session name or -> <marker> <command...>" >&2; exit 64; }
INTERVAL="${DEV_WORKFLOW_POLL_SECONDS:-60}"

count() { "$@" 2>/dev/null | grep -F -c -- "$MARKER"; }
START=$(count "$@")
for minute in $(seq 1 "$LIMIT"); do
  sleep "$INTERVAL"
  NOW=$(count "$@")
  if [ "${NOW:-0}" -gt "${START:-0}" ]; then echo "REPORTED marker=\"$MARKER\" after ${minute} checks"; exit 0; fi
  if [ "$NAME" != "-" ] && [ "$minute" -ge 3 ] && ! pgrep -f -- "--name $NAME( |\$)" >/dev/null; then
    echo "SESSION_GONE session=$NAME after ${minute} checks"; exit 2
  fi
done
echo "TIMEOUT marker=\"$MARKER\" after ${LIMIT} checks"; exit 3
