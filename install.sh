#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$SCRIPT_DIR/skills"

usage() {
  cat <<EOF
Usage: $(basename "$0") [--global | --project <path>]

Install PM Agent Skills for your AI agent.

Options:
  --global            Symlink all skills into ~/.claude/skills/
  --project <path>    Copy all skills into <path>/.claude/skills/

Examples:
  $(basename "$0") --global
  $(basename "$0") --project /path/to/your/project
EOF
  exit 1
}

install_global() {
  local target_dir="$HOME/.claude/skills"
  mkdir -p "$target_dir"

  echo "Installing skills globally to $target_dir..."

  for skill_dir in "$SKILLS_DIR"/*/; do
    local skill_name
    skill_name="$(basename "$skill_dir")"
    local link_path="$target_dir/$skill_name"

    if [ -L "$link_path" ]; then
      rm "$link_path"
    elif [ -d "$link_path" ]; then
      echo "  Warning: $link_path exists and is not a symlink. Skipping."
      continue
    fi

    ln -s "$skill_dir" "$link_path"
    echo "  Linked: $skill_name -> $skill_dir"
  done

  # Also link shared references
  local shared_link="$target_dir/_shared"
  if [ -L "$shared_link" ]; then
    rm "$shared_link"
  fi
  ln -s "$SCRIPT_DIR/_shared" "$shared_link"
  echo "  Linked: _shared -> $SCRIPT_DIR/_shared"

  echo ""
  echo "Done. Skills are available globally."
}

install_project() {
  local project_path="$1"
  local target_dir="$project_path/.claude/skills"
  mkdir -p "$target_dir"

  echo "Installing skills to $target_dir..."

  for skill_dir in "$SKILLS_DIR"/*/; do
    local skill_name
    skill_name="$(basename "$skill_dir")"
    local dest="$target_dir/$skill_name"

    if [ -d "$dest" ]; then
      rm -rf "$dest"
    fi

    cp -r "$skill_dir" "$dest"
    echo "  Copied: $skill_name"
  done

  # Also copy shared references
  local shared_dest="$target_dir/_shared"
  if [ -d "$shared_dest" ]; then
    rm -rf "$shared_dest"
  fi
  cp -r "$SCRIPT_DIR/_shared" "$shared_dest"
  echo "  Copied: _shared"

  echo ""
  echo "Done. Skills installed in project."
}

if [ $# -eq 0 ]; then
  usage
fi

case "$1" in
  --global)
    install_global
    ;;
  --project)
    if [ $# -lt 2 ]; then
      echo "Error: --project requires a path argument."
      usage
    fi
    install_project "$2"
    ;;
  *)
    usage
    ;;
esac
