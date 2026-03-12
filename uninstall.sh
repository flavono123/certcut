#!/usr/bin/env bash
set -euo pipefail

# certcut uninstaller — removes skills from ~/.claude/skills/

SKILLS_DST="${HOME}/.claude/skills"
DATA_DIR="${HOME}/.claude/certcut"

echo "⚡ certcut uninstaller"
echo "━━━━━━━━━━━━━━━━━━━━━━"

# Remove skills
removed=0
for skill in certcut certcut-init certcut-status; do
  if [[ -d "${SKILLS_DST}/${skill}" ]]; then
    echo "  Removing ${skill}..."
    rm -rf "${SKILLS_DST}/${skill}"
    ((removed++))
  fi
done

if [[ ${removed} -eq 0 ]]; then
  echo "  No certcut skills found in ${SKILLS_DST}"
else
  echo "  Removed ${removed} skill(s)"
fi

# Ask about data
if [[ -d "${DATA_DIR}" ]]; then
  echo ""
  read -rp "Remove progress data at ${DATA_DIR}? [y/N] " answer
  if [[ "${answer}" =~ ^[Yy]$ ]]; then
    rm -rf "${DATA_DIR}"
    echo "  Progress data removed."
  else
    echo "  Progress data preserved at ${DATA_DIR}"
  fi
fi

echo ""
echo "✅ certcut uninstalled."
