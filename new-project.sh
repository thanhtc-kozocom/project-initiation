#!/usr/bin/env bash
#
# Scaffold a new project workspace from the template.
#
# Usage:
#   ./new-project.sh <project-name> [target-directory] [--tool <backlog|jira|github|none>]
#
# Examples:
#   ./new-project.sh acme-shop
#   ./new-project.sh acme-shop ~/Projects --tool jira
#   ./new-project.sh acme-shop --tool backlog
#
# Creates <name>-workspace with management/, backend/, frontend/ each as its own git repo,
# and (optionally) activates an external tracker integration.
#
set -euo pipefail

usage() {
  grep '^#' "$0" | sed 's/^# \{0,1\}//' | sed '1d'
  exit "${1:-0}"
}

# --- parse args ---------------------------------------------------------------
POSITIONAL=()
TOOL="none"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --tool)   TOOL="${2:-}"; shift 2 ;;
    --tool=*) TOOL="${1#*=}"; shift ;;
    -h|--help) usage 0 ;;
    -*) echo "Unknown option: $1" >&2; usage 1 ;;
    *) POSITIONAL+=("$1"); shift ;;
  esac
done

PROJECT_NAME="${POSITIONAL[0]:-}"
TARGET_DIR="${POSITIONAL[1]:-$PWD}"

if [[ -z "$PROJECT_NAME" ]]; then
  echo "Error: project name is required." >&2
  usage 1
fi

# normalize tool aliases
case "$TOOL" in
  backlog|nulab)            TOOL="backlog" ;;
  jira)                     TOOL="jira" ;;
  github|github-projects|gh) TOOL="github" ;;
  none|"")                  TOOL="none" ;;
  *) echo "Error: --tool must be one of: backlog, jira, github, none (got '$TOOL')." >&2; exit 1 ;;
esac

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_SRC="$SCRIPT_DIR/template/workspace"
DEST="$TARGET_DIR/${PROJECT_NAME}-workspace"

[[ -d "$TEMPLATE_SRC" ]] || { echo "Template not found at: $TEMPLATE_SRC" >&2; exit 1; }
[[ -e "$DEST" ]] && { echo "Destination already exists: $DEST" >&2; exit 1; }

# --- copy ---------------------------------------------------------------------
echo "Creating workspace: $DEST"
mkdir -p "$TARGET_DIR"
cp -R "$TEMPLATE_SRC" "$DEST"

# --- replace placeholders -----------------------------------------------------
echo "Filling in project name: $PROJECT_NAME"
find "$DEST" -type f ! -name '*.png' ! -name '*.jpg' ! -name '*.ico' -print0 \
  | while IFS= read -r -d '' f; do
      if grep -q '{{PROJECT_NAME}}' "$f" 2>/dev/null; then
        sed "s/{{PROJECT_NAME}}/${PROJECT_NAME}/g" "$f" > "$f.tmp" && mv "$f.tmp" "$f"
      fi
    done

# --- activate tracker integration --------------------------------------------
ACTIVE_FILE="$DEST/management/scrum/integrations/ACTIVE.md"
if [[ "$TOOL" != "none" ]]; then
  echo "Activating tracker: $TOOL"
  case "$TOOL" in
    backlog) TOOL_GUIDE="backlog.md";        TOOL_LABEL="Nulab Backlog" ;;
    jira)    TOOL_GUIDE="jira.md";            TOOL_LABEL="Jira" ;;
    github)  TOOL_GUIDE="github-projects.md"; TOOL_LABEL="GitHub Projects" ;;
  esac
  cat > "$ACTIVE_FILE" <<EOF
# Active tracker: $TOOL

$TOOL_LABEL is the active tracker for $PROJECT_NAME.

Setup: follow \`$TOOL_GUIDE\` in this folder, then copy \`.env.example\` → \`.env\` and fill
in the $TOOL_LABEL block. Seed the tracker with: \`/sync-backlog push\`.

The first line must read exactly \`# Active tracker: <name>\` — \`/sync-backlog\` parses it.
EOF
fi

# --- git init each repo -------------------------------------------------------
init_repo() {
  local repo_path="$1" repo_label="$2"
  ( cd "$repo_path"
    git init -q
    git add -A
    git commit -q -m "chore: scaffold ${repo_label} for ${PROJECT_NAME} from template"
  )
  echo "  ✓ git repo initialized: $repo_label"
}

echo "Initializing git repositories..."
init_repo "$DEST/management" "management"
init_repo "$DEST/backend"    "backend"
init_repo "$DEST/frontend"   "frontend"

# --- done ---------------------------------------------------------------------
cat <<EOF

Done. Workspace ready at:
  $DEST

Three independent git repos were created: management/, backend/, frontend/
(the workspace folder itself is just a container, not a repo).

Next steps:
  1. cd "$DEST"
  2. Fill in management/charter.md, then project-plan.md and team-raci.md.
  3. Choose the BE/FE stack, record it in management/decisions/, update the CLAUDE.md files.
EOF

if [[ "$TOOL" != "none" ]]; then
cat <<EOF
  4. Tracker = $TOOL_LABEL:
       - Read management/scrum/integrations/$TOOL_GUIDE
       - cp management/scrum/integrations/.env.example management/scrum/integrations/.env
         and fill in credentials (never commit .env).
       - Open the workspace in Claude Code and run:  /sync-backlog push
EOF
else
cat <<EOF
  4. (Optional) Pick a tracker: set management/scrum/integrations/ACTIVE.md to
     backlog | jira | github, or re-scaffold with --tool <name>.
EOF
fi

cat <<EOF
  5. Try the Scrum commands:  /refine-backlog , /plan-sprint , /standup , /sprint-review , /retro
EOF
