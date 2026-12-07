#!/bin/zsh
# Opens an implementing session for one ticket in a new macOS Terminal window.
# Usage: launch.sh <repo path> <ticket number> <model> <session name> [allowed tools]
set -e
REPO="$1"; TICKET="$2"; MODEL="$3"; NAME="$4"; ALLOWED="${5:-}"
[ -d "$REPO" ] && [ -n "$TICKET" ] && [ -n "$MODEL" ] && [ -n "$NAME" ] || {
  echo "usage: launch.sh <repo path> <ticket number> <model> <session name> [allowed tools]" >&2; exit 64; }

CLAUDE="${DEV_WORKFLOW_CLAUDE:-claude}"
PROMPT="Implement ticket #$TICKET under dev-workflow, using the dev-workflow:implement skill."

# The command goes into a file so that nothing has to be quoted through AppleScript.
RUNNER="$(mktemp -t dev-workflow-launch)"
{
  echo "cd ${(q)REPO} || exit 1"
  echo "rm -f ${(q)RUNNER}"
  # Anything outside the allowed tools still asks in that window.
  if [ -n "$ALLOWED" ]; then
    echo "exec ${(q)CLAUDE} ${(q)PROMPT} --model ${(q)MODEL} --name ${(q)NAME} --permission-mode acceptEdits --allowedTools ${(q)ALLOWED}"
  else
    echo "exec ${(q)CLAUDE} ${(q)PROMPT} --model ${(q)MODEL} --name ${(q)NAME}"
  fi
} > "$RUNNER"

# Remembered on this machine only, so close.sh can find the window after the session has ended.
STATE="${XDG_STATE_HOME:-$HOME/.local/state}/dev-workflow"
mkdir -p "$STATE"

WINDOW=$(osascript - "$RUNNER" <<'APPLESCRIPT'
on run argv
  tell application "Terminal"
    set newTab to do script "zsh " & quoted form of (item 1 of argv)
    set newTty to tty of newTab
    repeat with w in windows
      repeat with t in tabs of w
        if tty of t is newTty then return id of w
      end repeat
    end repeat
  end tell
end run
APPLESCRIPT
)
echo "$WINDOW" > "$STATE/$NAME.window"
echo "LAUNCHED session=$NAME ticket=$TICKET window=$WINDOW"
