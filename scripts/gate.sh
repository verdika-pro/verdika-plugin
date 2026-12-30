#!/bin/sh
# Sends the tool call that Claude Code is about to run to https://verdika.pro
# and prints the decision. If anything fails, the action is not allowed.
# The API key travels on curl's standard input, so it never shows in the process list.

reply() {
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"%s","permissionDecisionReason":"%s"}}\n' "$1" "$2"
  exit 0
}

key=$(printf '%s' "$CLAUDE_PLUGIN_OPTION_API_KEY" | tr -cd 'A-Za-z0-9_-')
[ -n "$key" ] || reply ask "Verdika has no API key yet, so it cannot check this action. Run /plugin configure verdika, or disable the plugin."
command -v curl >/dev/null 2>&1 || reply deny "Verdika needs curl to check this action, so it was not allowed."

umask 077
event=$(mktemp) || reply deny "Verdika could not read this action, so it was not allowed."
trap 'rm -f "$event"' EXIT
trap 'exit 2' HUP INT TERM   # exit 2 blocks the action, and the line above still deletes the file
cat > "$event"

answer=$(printf 'header = "Authorization: Bearer %s"\n' "$key" |
  curl --config - --silent --fail --max-time 12 --header "Content-Type: application/json" \
       --data-binary "@$event" https://verdika.pro/v1/hooks/claude-code) || answer=   # a cut or failed reply never counts

case "$answer" in
  '{}' | '{"hookSpecificOutput":'*) printf '%s\n' "$answer" ;;
  *) reply deny "Verdika did not answer, so this action was not allowed. Try again, or disable the plugin." ;;
esac
