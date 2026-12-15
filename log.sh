#!/bin/bash
# Daily log helper.
#   ./log.sh          add today's entry (if missing) and open the log in your editor
#   ./log.sh commit   commit today's log + roadmap changes and push (if a remote exists)
set -euo pipefail
cd "$(dirname "$0")"

TODAY=$(date +%F)
FILE="log/$(date +%Y-%m).md"

if [ "${1:-}" = "commit" ]; then
  git add -A
  if git diff --cached --quiet; then echo "Nothing to commit."; exit 0; fi
  git commit -m "log: $TODAY"
  if git remote | grep -q .; then git push; else echo "(no remote yet, committed locally only)"; fi
  exit 0
fi

mkdir -p log
[ -f "$FILE" ] || printf '# Log: %s\n' "$(date +'%B %Y')" > "$FILE"

if ! grep -q "^## $TODAY" "$FILE"; then
  cat >> "$FILE" <<EOF

## $TODAY ($(date +%a))
**Did:**
**Learned:**
**Stuck on:**
**Next:**
EOF
fi

"${EDITOR:-nano}" "$FILE"
echo "When done: ./log.sh commit"
