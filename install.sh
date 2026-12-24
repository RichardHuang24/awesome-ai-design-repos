#!/usr/bin/env bash
# Installs the three starter design skills from this list into the current project:
#   1. taste-skill   (Leonxlnx/taste-skill)   - art direction before building
#   2. emil's skills (emilkowalski/skills)    - motion: easing and duration
#   3. impeccable    (pbakaus/impeccable)     - critique and polish existing pages
#
# Usage:
#   ./install.sh                 # Claude Code, current project
#   ./install.sh codex           # another agent: codex, cursor, opencode, github-copilot
#   ./install.sh --global        # install for every project instead of this one
#
# Run it from your project root. Needs Node.js 18 or later.
set -euo pipefail

AGENT="claude-code"
SKILLS_SCOPE=""
IMPECCABLE_SCOPE="--project"

for arg in "$@"; do
  case "$arg" in
    -g|--global)
      SKILLS_SCOPE="--global"
      IMPECCABLE_SCOPE="--global"
      ;;
    -h|--help)
      sed -n '2,13p' "$0" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    -*)
      echo "Unknown option: $arg" >&2
      exit 1
      ;;
    *)
      AGENT="$arg"
      ;;
  esac
done

if ! command -v npx >/dev/null 2>&1; then
  echo "npx not found. Install Node.js 18 or later first: https://nodejs.org" >&2
  exit 1
fi

echo "==> [1/3] taste-skill (agent: $AGENT)"
# shellcheck disable=SC2086
npx -y skills@latest add Leonxlnx/taste-skill --skill design-taste-frontend --agent "$AGENT" --yes $SKILLS_SCOPE </dev/null

echo "==> [2/3] emilkowalski/skills (agent: $AGENT)"
# shellcheck disable=SC2086
npx -y skills@latest add emilkowalski/skills --agent "$AGENT" --yes $SKILLS_SCOPE </dev/null

echo "==> [3/3] impeccable"
npx -y impeccable install --yes "$IMPECCABLE_SCOPE" </dev/null

cat <<'EOF'

Done. Reload your coding agent, then:
  1. Run /impeccable init once in this project.
  2. Ask for a page and tell the agent to use the taste skill.
  3. Run /impeccable critique on the result.

These skills run with your agent's full permissions. Read them before you rely on them.
EOF
