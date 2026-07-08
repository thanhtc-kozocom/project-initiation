#!/usr/bin/env bash
#
# Build index.md — an at-a-glance table of every sprint (goal, dates, points, outcome).
#
# Usage (run from management/scrum/sprints/):
#   ./sprint-index.sh
#
# Reads each sprint-NN/planning.md and regenerates index.md. Safe to re-run anytime;
# new-sprint.sh calls it automatically. Placeholders (unfilled fields) show as "—".
#
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT="$DIR/index.md"

# blank out placeholder / template values
clean() {
  case "$1" in
    *"<"* | *" / "* | "") printf -- "—" ;;
    *) printf "%s" "$1" ;;
  esac
}

rows=""
count=0
for d in "$DIR"/sprint-*/; do
  [[ -d "$d" ]] || continue
  f="$d/planning.md"
  [[ -f "$f" ]] || continue
  count=$((count + 1))

  num="$(basename "$d" | sed 's/^sprint-0*//')"
  dates="$(grep -m1 '^\*\*Dates:\*\*' "$f" | sed 's/^\*\*Dates:\*\* *//' || true)"
  goal="$(awk '/^## Sprint goal/{f=1;next} f&&NF{print;exit}' "$f")"
  outcome="$(grep -m1 '^- \*\*Completed:\*\*' "$f" || true)"
  committed="$(printf '%s' "$outcome" | sed -n 's/.*Committed:\*\* `\([^`]*\)`.*/\1/p')"
  completed="$(printf '%s' "$outcome" | sed -n 's/.*Completed:\*\* `\([^`]*\)`.*/\1/p')"
  met="$(grep -m1 '^- \*\*Goal met?\*\*' "$f" | sed 's/^- \*\*Goal met?\*\* *//; s/ *—.*//' || true)"

  goal="$(clean "$goal")"; dates="$(clean "$dates")"
  committed="$(clean "$committed")"; completed="$(clean "$completed")"; met="$(clean "$met")"

  rows="${rows}| [Sprint ${num}](sprint-$(printf '%02d' "$num")/planning.md) | ${dates} | ${goal} | ${committed} | ${completed} | ${met} |
"
done

{
  echo "# Sprint index — auto-generated"
  echo
  echo "> Regenerate with \`./sprint-index.sh\` (new-sprint.sh runs it for you). Do not edit by hand."
  echo
  if [[ $count -eq 0 ]]; then
    echo "_No sprints yet. Create one with \`./new-sprint.sh <n>\`._"
  else
    echo "| Sprint | Dates | Goal | Committed | Completed | Goal met |"
    echo "| ------ | ----- | ---- | --------- | --------- | -------- |"
    printf '%s' "$rows"
    echo
    echo "_${count} sprint(s). Velocity trend: \`../velocity-and-metrics.md\`._"
  fi
} > "$OUT"

echo "Wrote $OUT ($count sprint(s))."
