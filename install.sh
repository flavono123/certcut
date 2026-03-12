#!/usr/bin/env bash
set -euo pipefail

# certcut installer — copies skills to ~/.claude/skills/

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="${SCRIPT_DIR}/skills"
SKILLS_DST="${HOME}/.claude/skills"

echo "⚡ certcut installer"
echo "━━━━━━━━━━━━━━━━━━━━"

# Verify source exists
if [[ ! -d "${SKILLS_SRC}" ]]; then
  echo "Error: skills directory not found at ${SKILLS_SRC}"
  exit 1
fi

# Create destination if needed
mkdir -p "${SKILLS_DST}"

# Install each skill
for skill_dir in "${SKILLS_SRC}"/certcut*; do
  skill_name="$(basename "${skill_dir}")"
  dest="${SKILLS_DST}/${skill_name}"

  if [[ -d "${dest}" ]]; then
    echo "  Updating ${skill_name}..."
    rm -rf "${dest}"
  else
    echo "  Installing ${skill_name}..."
  fi

  cp -r "${skill_dir}" "${dest}"
done

# Create certcut data directory
mkdir -p "${HOME}/.claude/certcut"

echo ""
echo "✅ Installed skills:"
for skill_dir in "${SKILLS_SRC}"/certcut*; do
  echo "  - $(basename "${skill_dir}")"
done
echo ""
echo "Usage:"
echo "  /certcut-init    — Select exam & initialize"
echo "  /certcut         — Drill session (main loop)"
echo "  /certcut-status  — View dashboard"
echo ""
echo "Get started: run /certcut-init in Claude Code"
