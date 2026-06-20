#!/usr/bin/env bash
# indie-maker-skills installer (macOS/Linux)
# Usage: ./install.sh
#        ./install.sh --claude
#        ./install.sh --agents   # Codex / ~/.agents/skills
#        ./install.sh --all

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")" && pwd)"
SKILLS_SOURCE="$REPO_ROOT/skills"
TARGET="${1:-cursor}"

install_to_dir() {
  local dest="$1"
  mkdir -p "$dest"

  for legacy in "$dest"/skills-*; do
    if [ -d "$legacy" ]; then
      echo "  [cleanup] removing legacy $(basename "$legacy")"
      rm -rf "$legacy"
    fi
  done

  local count=0

  while IFS= read -r skill_file; do
    skill_dir="$(dirname "$skill_file")"
    skill_name="$(basename "$skill_dir")"
    category="$(basename "$(dirname "$skill_dir")")"
    target_name="${category}-${skill_name}"
    target_path="$dest/$target_name"

    rm -rf "$target_path"
    cp -r "$skill_dir" "$target_path"
    echo "  [ok] $category/$skill_name -> $target_name"
    count=$((count + 1))
  done < <(find "$SKILLS_SOURCE" -name "SKILL.md")

  echo "  -> $count skills installed"
}

echo ""
echo "indie-maker-skills installer"
echo "============================"
echo ""

case "$TARGET" in
  --claude)
    echo "Installing to Claude Code: ~/.claude/skills"
    install_to_dir "$HOME/.claude/skills"
    ;;
  --agents)
    echo "Installing to Codex / cross-agent: ~/.agents/skills"
    install_to_dir "$HOME/.agents/skills"
    ;;
  --all)
    echo "Installing to Cursor: ~/.cursor/skills"
    install_to_dir "$HOME/.cursor/skills"
    echo ""
    echo "Installing to Claude Code: ~/.claude/skills"
    install_to_dir "$HOME/.claude/skills"
    echo ""
    echo "Installing to Codex / cross-agent: ~/.agents/skills"
    install_to_dir "$HOME/.agents/skills"
    ;;
  *)
    echo "Installing to Cursor: ~/.cursor/skills"
    install_to_dir "$HOME/.cursor/skills"
    ;;
esac

echo ""
echo "Done!"
echo ""
echo "Next steps:"
echo "  1. Restart Cursor (or reload window)"
echo "  2. Run /setup-indie-skills (Cursor/Claude) or \$setup-indie-skills (Codex)"
echo "  3. Start with /product-grill for new projects"
echo ""
