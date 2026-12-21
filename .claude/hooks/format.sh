#!/usr/bin/env bash
# PostToolUse hook: format a file right after Claude edits or writes it.
# Claude Code passes the tool call as JSON on stdin.
file=$(jq -r '.tool_input.file_path // empty')
[ -f "$file" ] || exit 0
root="$CLAUDE_PROJECT_DIR"

case "$file" in
  "$root"/frontend/*.vue | "$root"/frontend/*.ts | "$root"/frontend/*.css | "$root"/frontend/*.json)
    cd "$root/frontend" && npx --no-install prettier --write "$file" >/dev/null 2>&1
    ;;
  "$root"/backend/*.java)
    cd "$root/backend" && ./mvnw -q -o spotless:apply -DspotlessFiles="$(printf '%s' "$file" | sed 's/[.[\*^$]/\\&/g')" >/dev/null 2>&1
    ;;
esac
exit 0
