#!/usr/bin/env bash
#
# Create the docs folder for a new sprint from _TEMPLATE.
#
# Usage (run from management/scrum/sprints/):
#   ./new-sprint.sh <number> [--start YYYY-MM-DD] [--end YYYY-MM-DD]
#
# Examples:
#   ./new-sprint.sh 3
#   ./new-sprint.sh 3 --start 2026-07-14 --end 2026-07-25
#
# Creates sprint-NN/ (zero-padded) from _TEMPLATE with the number and dates filled in.
#
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE="$DIR/_TEMPLATE"

NUMBER="" ; START="<YYYY-MM-DD>" ; END="<YYYY-MM-DD>"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --start) START="${2:-}"; shift 2 ;;
    --end)   END="${2:-}"; shift 2 ;;
    -h|--help) grep '^#' "$0" | sed 's/^# \{0,1\}//' | sed '1d'; exit 0 ;;
    -*) echo "Unknown option: $1" >&2; exit 1 ;;
    *) NUMBER="$1"; shift ;;
  esac
done

[[ -n "$NUMBER" ]] || { echo "Error: sprint number is required, e.g. ./new-sprint.sh 3" >&2; exit 1; }
[[ "$NUMBER" =~ ^[0-9]+$ ]] || { echo "Error: sprint number must be an integer." >&2; exit 1; }
[[ -d "$TEMPLATE" ]] || { echo "Error: _TEMPLATE not found at $TEMPLATE" >&2; exit 1; }

PADDED=$(printf "%02d" "$NUMBER")
DEST="$DIR/sprint-$PADDED"
[[ -e "$DEST" ]] && { echo "Error: $DEST already exists." >&2; exit 1; }

cp -R "$TEMPLATE" "$DEST"
for f in "$DEST"/*.md; do
  sed -e "s/{{SPRINT_NUMBER}}/${NUMBER}/g" \
      -e "s/{{START_DATE}}/${START}/g" \
      -e "s/{{END_DATE}}/${END}/g" \
      "$f" > "$f.tmp" && mv "$f.tmp" "$f"
done

echo "Created sprint-$PADDED/ :"
ls -1 "$DEST" | sed 's/^/  - /'

# refresh the sprint index if the generator is present
[[ -x "$DIR/sprint-index.sh" ]] && "$DIR/sprint-index.sh" >/dev/null && echo "Updated index.md."

echo ""
echo "Next: fill sprint-$PADDED/planning.md (goal + committed items), then run /plan-sprint."
