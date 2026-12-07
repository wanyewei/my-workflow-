#!/bin/zsh
# Ends an implementing session and closes the macOS Terminal window launch.sh opened for it.
# Usage: close.sh <session name>
# Prints CLOSED window=<id>, or NOT_FOUND when launch.sh left no record for that name.
NAME="$1"
[ -n "$NAME" ] || { echo "usage: close.sh <session name>" >&2; exit 64; }
RECORD="${XDG_STATE_HOME:-$HOME/.local/state}/dev-workflow/$NAME.window"
[ -f "$RECORD" ] || { echo "NOT_FOUND session=$NAME"; exit 2; }
WINDOW="$(cat "$RECORD")"

pkill -f -- "--name $NAME( |\$)" 2>/dev/null
sleep 2

osascript - "$WINDOW" <<'APPLESCRIPT'
on run argv
  set wanted to (item 1 of argv) as integer
  tell application "Terminal"
    if not (exists window id wanted) then return "ALREADY_CLOSED window=" & wanted
    close window id wanted
  end tell
  return "CLOSED window=" & wanted
end run
APPLESCRIPT
rm -f "$RECORD"
