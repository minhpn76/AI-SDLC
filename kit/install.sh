#!/usr/bin/env bash
# Install the AI-SDLC kit into a target repo.
# Usage: ./install.sh <target-repo-path> [--force]
#   --force  overwrite existing kit commands/agents/templates (never touches constitution or modules)
set -euo pipefail

KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${1:-}"
FORCE="${2:-}"

if [[ -z "$TARGET" ]]; then
  echo "Usage: $0 <target-repo-path> [--force]" >&2
  exit 1
fi
if [[ ! -d "$TARGET" ]]; then
  echo "Target not found: $TARGET" >&2
  exit 1
fi
TARGET="$(cd "$TARGET" && pwd)"

copy_file() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [[ -e "$dst" && "$FORCE" != "--force" ]]; then
    echo "  skip   ${dst#$TARGET/} (exists, use --force to overwrite)"
  else
    cp "$src" "$dst"
    echo "  write  ${dst#$TARGET/}"
  fi
}

KIT_VERSION="$(cat "$KIT_DIR/../VERSION" 2>/dev/null || echo unknown)"
echo "Installing AI-SDLC kit v$KIT_VERSION into $TARGET"

# Copy commands
for f in "$KIT_DIR"/.claude/commands/sdlc-*.md; do
  [[ -e "$f" ]] && copy_file "$f" "$TARGET/${f#$KIT_DIR/}"
done

# Copy agents
for f in "$KIT_DIR"/.claude/agents/sdlc-*.md; do
  [[ -e "$f" ]] && copy_file "$f" "$TARGET/${f#$KIT_DIR/}"
done

# Copy skills (new)
if [[ -d "$KIT_DIR/.claude/skills" ]]; then
  for skill_dir in "$KIT_DIR"/.claude/skills/sdlc-*; do
    [[ -d "$skill_dir" ]] && {
      skill_name="$(basename "$skill_dir")"
      mkdir -p "$TARGET/.claude/skills/$skill_name"
      copy_file "$skill_dir/SKILL.md" "$TARGET/.claude/skills/$skill_name/SKILL.md"
    }
  done
fi

# Copy templates
for f in "$KIT_DIR"/docs/sdlc/_templates/*.md; do
  [[ -e "$f" ]] && copy_file "$f" "$TARGET/${f#$KIT_DIR/}"
done

mkdir -p "$TARGET/docs/sdlc/modules"

# Append workflow section to CLAUDE.md once (marker-guarded)
CLAUDE_MD="$TARGET/CLAUDE.md"
if [[ -f "$CLAUDE_MD" ]] && grep -q "AI-SDLC:BEGIN" "$CLAUDE_MD"; then
  echo "  skip   CLAUDE.md (AI-SDLC section already present)"
else
  { [[ -f "$CLAUDE_MD" ]] && echo ""; cat "$KIT_DIR/CLAUDE.sdlc.md"; } >> "$CLAUDE_MD"
  echo "  append CLAUDE.md"
fi

echo
echo "Done. Next: open Claude Code in $TARGET and run /sdlc-init"
