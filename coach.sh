#!/bin/bash
# coach.sh: daily learning coach for the roadmap. Runs locally; AI parts use Ollama.
#
#   coach            today's plan: week, phase, open checkboxes, today's tracks, streak
#   coach log        write today's log entry (4 questions), then offer to commit
#   coach commit     local AI drafts a commit message; you accept/edit; commit + push
#   coach quiz       local AI quizzes you on your recent log and notes
#   coach review     Sunday weekly review: this week's entries + 3 questions
#
# Settings (environment variables):
#   COACH_MODEL   Ollama model to use (default: llama3.2:3b, fast and doesn't "think" out loud)
#   OLLAMA_HOST   Ollama address (default: http://localhost:11434)
set -euo pipefail
SELF=$(readlink -f "$0")
cd "$(dirname "$SELF")"

START_DATE="2026-12-15"
TOTAL_WEEKS=26
MODEL="${COACH_MODEL:-llama3.2:3b}"
OLLAMA="${OLLAMA_HOST:-http://localhost:11434}"
TODAY="${COACH_TODAY:-$(date +%F)}"   # COACH_TODAY=YYYY-MM-DD to preview another day
LOGFILE="log/$(date +%Y-%m).md"
EDIT="${EDITOR:-nano}"

if [ -t 1 ]; then
  B=$'\e[1m' D=$'\e[2m' G=$'\e[32m' Y=$'\e[33m' C=$'\e[36m' R=$'\e[0m'
else
  B= D= G= Y= C= R=
fi

# ---------- helpers ----------

week_now() {
  local days=$(( ( $(date -u -d "$TODAY" +%s) - $(date -u -d "$START_DATE" +%s) ) / 86400 ))
  echo $(( days / 7 + 1 ))
}

# Print "phase heading", "week heading", then that week's checkbox lines.
week_section() {
  awk -v w="$1" '
    /^## /     { if (insec) exit; phase = $0; next }
    /^### Week/ {
      if (insec) exit
      s = $0; gsub(/[^0-9]+/, " ", s); n = split(s, a, " ")
      lo = a[1] + 0; hi = (n >= 2 && $0 ~ /^### Weeks/) ? a[2] + 0 : lo
      if (w >= lo && w <= hi) { insec = 1; print phase; print $0 }
      next
    }
    insec && /^- \[/ { print }
  ' ROADMAP.md
}

# Count unchecked boxes in weeks that ended before week $1.
overdue_count() {
  awk -v w="$1" '
    /^## / { hi = 0; next }
    /^### Week/ {
      s = $0; gsub(/[^0-9]+/, " ", s); n = split(s, a, " ")
      hi = (n >= 2 && $0 ~ /^### Weeks/) ? a[2] + 0 : a[1] + 0
      next
    }
    hi && hi < w && /^- \[ \]/ { c++ }
    END { print c + 0 }
  ' ROADMAP.md
}

logged_dates() {
  grep -ho '^## [0-9]\{4\}-[0-9]\{2\}-[0-9]\{2\}' log/*.md 2>/dev/null | cut -c4- | sort -u || true
}

streak() {
  local dates d n=0
  dates=$(logged_dates)
  d=$TODAY
  grep -qx "$d" <<<"$dates" || d=$(date -d "$d -1 day" +%F)
  while grep -qx "$d" <<<"$dates"; do n=$((n + 1)); d=$(date -d "$d -1 day" +%F); done
  echo "$n"
}

ensure_logfile() {
  mkdir -p log
  [ -f "$LOGFILE" ] || printf '# Log: %s\n' "$(date +'%B %Y')" > "$LOGFILE"
}

# Ask the local model. Prints the reply, or fails if Ollama isn't reachable.
ask_ai() {
  local think=false
  case "$MODEL" in qwen3*|deepseek-r1*) think=true ;; esac
  curl -sf --max-time 300 "$OLLAMA/api/generate" \
    -d "$(jq -n --arg m "$MODEL" --arg p "$1" --argjson t "$think" \
          '{model:$m, prompt:$p, stream:false, options:{temperature:0.3}} + (if $t then {think:false} else {} end)')" \
    | jq -r '.response // empty' \
    | sed '/<think>/,/<\/think>/d'
}

# ---------- commands ----------

cmd_today() {
  local w; w=$(week_now)
  echo
  if [ "$w" -gt "$TOTAL_WEEKS" ]; then
    echo "${B}${G}Roadmap complete (week $w).${R} Time to plan the next one!"
    return
  fi

  local sec phase heading items open
  sec=$(week_section "$w")
  phase=$(sed -n 1p <<<"$sec" | sed 's/^## //')
  heading=$(sed -n 2p <<<"$sec" | sed 's/^### //')
  items=$(tail -n +3 <<<"$sec")
  open=$(grep -c '^- \[ \]' <<<"$items" || true)

  echo "${B}$(date -d "$TODAY" +'%A %d %B')${R}  ·  ${C}Week $w of $TOTAL_WEEKS${R}  ·  $phase"
  echo "${B}$heading${R}"
  if [ "$open" -eq 0 ]; then
    echo "  ${G}All done for this week!${R} Pull something from next week or go deeper."
  else
    grep '^- \[ \]' <<<"$items" | sed 's/^- \[ \] /  [ ] /'
    local done_n; done_n=$(grep -c '^- \[x\]' <<<"$items" || true)
    [ "$done_n" -gt 0 ] && echo "  ${D}(+ $done_n done)${R}"
  fi

  local od; od=$(overdue_count "$w")
  [ "$od" -gt 0 ] && echo "  ${Y}$od unchecked item(s) from earlier weeks: finish or consciously skip them.${R}"

  local main second
  case $(date -d "$TODAY" +%u) in
    1) main="🦀 Rust (reading + exercises)";          second="🐧 Linux lab" ;;
    2) main="🦀 Rust, applied to the current project"; second="💾 OS reading" ;;
    3) main="🐧 Linux (topic of the week)";            second="🦀 Rust exercises" ;;
    4) if [ "$w" -ge 11 ]; then main="💾 OS dev"; else main="🦀 Rust"; fi; second="🐧 Linux lab" ;;
    5) main="🔨 Project day";                          second="—" ;;
    6) main="🔨 Project, or 🌍 open source";          second="✍️  short note / blog (optional)" ;;
    7) main="Rest. Just the weekly review: coach review"; second="—" ;;
  esac
  echo
  echo "${B}Today${R}  main: $main   ·   second: $second"

  local next; next=$(grep -h '^\*\*Next:\*\*' log/*.md 2>/dev/null | tail -1 | sed 's/^\*\*Next:\*\* *//' || true)
  [ -n "$next" ] && echo "${B}You said next:${R} $next"

  local s; s=$(streak)
  echo
  if logged_dates | grep -qx "$TODAY"; then
    echo "🔥 Streak: ${B}$s${R} day(s). Today is logged."
  else
    echo "🔥 Streak: ${B}$s${R} day(s). ${Y}Not logged today yet${R}: finish with ${B}coach log${R}"
  fi
  echo
}

cmd_log() {
  ensure_logfile
  if grep -q "^## $TODAY" "$LOGFILE"; then
    echo "Today's entry already exists. Opening it in $EDIT."
    "$EDIT" "$LOGFILE"
  else
    echo "${B}Today's log${R} ${D}(write it yourself, in your own words)${R}"
    local did learned stuck next
    read -erp "Did:        " did
    read -erp "Learned:    " learned
    read -erp "Stuck on:   " stuck
    read -erp "Next:       " next
    if [ -z "$did$learned" ]; then echo "Empty entry, nothing written."; return 1; fi
    printf '\n## %s (%s)\n**Did:** %s\n**Learned:** %s\n**Stuck on:** %s\n**Next:** %s\n' \
      "$TODAY" "$(date +%a)" "$did" "$learned" "${stuck:-—}" "$next" >> "$LOGFILE"
    echo "${G}Saved${R} to $LOGFILE. Tick finished items in ROADMAP.md too."
  fi
  local a; read -rp "Commit and push now? [Y/n] " a
  [[ "$a" =~ ^[Nn] ]] || cmd_commit
}

cmd_commit() {
  git add -A
  if git diff --cached --quiet; then echo "Nothing to commit."; return 0; fi
  git diff --cached --stat
  local diff msg=""
  diff=$(git diff --cached --no-color | head -c 6000 || true)
  echo "${D}Drafting a commit message with $MODEL...${R}"
  msg=$(ask_ai "You write git commit messages for a learning repository (Rust, Linux administration, OS development).
Write ONE commit message for the staged diff below.
Rules:
- First line: at most 72 characters, starting with one of: log:, docs:, feat:, fix:, refactor:, test:, chore:
- If the diff is only a daily log entry, use: log: $TODAY - <3 to 8 word summary of what was learned>
- Optionally a blank line, then 1 to 3 short lines starting with '- '
- Output ONLY the commit message. No quotes, no code fences, no explanation.

Diff:
$diff" 2>/dev/null) || true
  msg=$(sed -e '/^```/d' -e 's/^"//' -e 's/"$//' <<<"$msg" | sed -e '/./,$!d')
  if [ -z "$msg" ]; then
    msg="log: $TODAY"
    echo "${Y}(Local AI unavailable, using a default message.)${R}"
  fi
  echo
  echo "${B}Proposed message:${R}"
  sed 's/^/  /' <<<"$msg"
  echo
  local c; read -rp "[a]ccept  [e]dit  [c]ancel: " c
  case "$c" in
    e|E)
      local tmp; tmp=$(mktemp)
      printf '%s\n# Lines starting with # are ignored.\n' "$msg" > "$tmp"
      "$EDIT" "$tmp"
      msg=$(grep -v '^#' "$tmp" | sed -e '/./,$!d')
      rm -f "$tmp"
      [ -n "$msg" ] || { echo "Empty message, cancelled."; git reset -q; return 1; } ;;
    c|C) git reset -q; echo "Cancelled. Your changes are still there (unstaged)."; return 1 ;;
  esac
  git commit -q -F - <<<"$msg"
  git log --oneline -1
  if git remote | grep -q .; then git push -q && echo "${G}Pushed to GitHub.${R}"; fi
}

cmd_quiz() {
  local ctx
  ctx=$( { ls log/*.md 2>/dev/null | tail -2 | xargs -r cat | tail -n 60
           find notes -name '*.md' ! -name README.md -mtime -14 2>/dev/null | xargs -r cat | tail -n 80; } )
  if [ -z "$ctx" ]; then echo "Nothing to quiz on yet. Write some log entries or notes first."; return; fi
  echo "${D}Making questions from your recent log and notes with $MODEL...${R}"
  local qs
  qs=$(ask_ai "You are a friendly but demanding tutor. The student is learning Rust (coming from C/C++), Linux administration and OS development.
Based ONLY on the student's notes below, write exactly 3 short questions that test UNDERSTANDING, not memorization (e.g. 'why', 'what happens if', 'compare').
Number them 1. 2. 3. Output only the three questions, one per line.

Notes:
$ctx") || { echo "${Y}Ollama isn't reachable (is the service running? systemctl status ollama)${R}"; return 1; }
  local -a questions answers
  mapfile -t questions < <(grep -E '^\s*[0-9]+[.)]' <<<"$qs" | head -3)
  [ "${#questions[@]}" -gt 0 ] || { echo "$qs"; return; }
  local i a transcript=""
  for i in "${!questions[@]}"; do
    echo; echo "${B}${questions[$i]}${R}"
    read -erp "> " a
    transcript+="Q: ${questions[$i]}"$'\n'"A: ${a:-(no answer)}"$'\n\n'
  done
  echo; echo "${D}Checking your answers...${R}"
  ask_ai "You are a tutor. For each question and the student's answer below, reply with one line per question:
'<number>. Correct / Partly / Wrong: <one sentence explanation or correction>'.
Be concise and precise. If you are not sure, say 'not sure, check the docs'.

$transcript" || true
  echo
  echo "${D}⚠ This is a small local model and can be wrong. Check doubtful points in the Rust Book or man pages.${R}"
}

cmd_review() {
  local mon; mon=$(date -d "$TODAY -$(( $(date -d "$TODAY" +%u) - 1 )) days" +%F)
  echo "${B}This week's log entries (since $mon):${R}"
  local n=0 d
  for d in $(logged_dates); do
    [[ "$d" > "$mon" || "$d" == "$mon" ]] && { echo "  ✓ $d"; n=$((n + 1)); }
  done
  echo "  $n day(s) logged this week."
  echo
  local a1 a2 a3
  read -erp "1. What did I finish this week?            " a1
  read -erp "2. Hardest thing, and do I get it now?     " a2
  read -erp "3. Next week's goal?                       " a3
  ensure_logfile
  printf '\n### Week %s review (%s)\n- **Finished:** %s\n- **Hardest:** %s\n- **Next week:** %s\n' \
    "$(week_now)" "$TODAY" "$a1" "$a2" "$a3" >> "$LOGFILE"
  echo "${G}Saved${R} to $LOGFILE."
  local a; read -rp "Commit and push now? [Y/n] " a
  [[ "$a" =~ ^[Nn] ]] || cmd_commit
}

case "${1:-today}" in
  today|"") cmd_today ;;
  log)      cmd_log ;;
  commit)   cmd_commit ;;
  quiz)     cmd_quiz ;;
  review)   cmd_review ;;
  -h|--help|help) sed -n '2,13p' "$SELF" | sed 's/^# \{0,1\}//' ;;
  *) echo "Unknown command: $1 (try: coach help)"; exit 1 ;;
esac
