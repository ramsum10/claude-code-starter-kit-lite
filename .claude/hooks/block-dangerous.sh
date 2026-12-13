#!/usr/bin/env bash
# PreToolUse hook (matcher: Bash). Blocks destructive shell commands. Exit 2 = block.
INPUT=$(cat)
CMD=$(echo "$INPUT" | jq -er '.tool_input.command // ""') || { echo "Blocked: can't read hook input" >&2; exit 2; }
# Edit this list to fit your team. Extended regex, matched case-insensitively.
PATTERNS=(
  'rm[[:space:]]+-[a-z]*r[a-z]*f?[[:space:]]+(/|~|\$HOME)([[:space:]]|$)'
  'rm[[:space:]]+-[a-z]*f[a-z]*r[[:space:]]+(/|~|\$HOME)([[:space:]]|$)'
  'git[[:space:]]+push[^|;&]*(--force|-f)([[:space:]]|$)[^|;&]*(main|master)'
  'git[[:space:]]+push[^|;&]*(main|master)[^|;&]*(--force|-f)([[:space:]]|$)'
  'git[[:space:]]+reset[[:space:]]+--hard'
  'git[[:space:]]+clean[[:space:]]+-[a-z]*f'
  '(curl|wget)[^|]*\|[[:space:]]*(sudo[[:space:]]+)?(ba|z)?sh'
  'chmod[[:space:]]+-R[[:space:]]+777'
  'drop[[:space:]]+(database|table)'
  'mkfs\.|dd[[:space:]]+if=.*of=/dev/'
)
for p in "${PATTERNS[@]}"; do
  if echo "$CMD" | grep -Eiq "$p"; then
    echo "Blocked by block-dangerous.sh: command matches '$p'. Ask the user to run it themselves if it's really needed." >&2
    exit 2
  fi
done
exit 0
