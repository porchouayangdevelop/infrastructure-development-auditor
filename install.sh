#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="infrastructure-development-auditor"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="${SCRIPT_DIR}/.agent/skills/${SKILL_NAME}"
GLOBAL=false
FORCE=false

for arg in "$@"; do
  case "$arg" in
    --global) GLOBAL=true ;;
    --force) FORCE=true ;;
    --help|-h)
      echo "Usage: ./install.sh [--global] [--force]"
      echo "Default installs into .agent/skills/ in the current directory."
      exit 0
      ;;
  esac
done

if [[ ! -f "${SOURCE_DIR}/SKILL.md" ]]; then
  echo "Cannot find bundled SKILL.md. Run this script from the cloned repository." >&2
  exit 1
fi

if [[ "$GLOBAL" == true ]]; then
  TARGET_BASE="${HOME}/.gemini/antigravity/skills"
else
  TARGET_BASE="${PWD}/.agent/skills"
fi
TARGET="${TARGET_BASE}/${SKILL_NAME}"

mkdir -p "$TARGET_BASE"
if [[ -e "$TARGET" ]]; then
  if [[ "$FORCE" != true ]]; then
    echo "Already exists: $TARGET" >&2
    echo "Use --force to replace it (a backup will be created)." >&2
    exit 1
  fi
  BACKUP="${TARGET}.backup-$(date +%Y%m%d-%H%M%S)"
  mv "$TARGET" "$BACKUP"
  echo "Backup created: $BACKUP"
fi

cp -R "$SOURCE_DIR" "$TARGET"
echo "Installed ${SKILL_NAME} to: ${TARGET}"
echo "Next: open the project in Antigravity and ask Gemini:"
echo "Use the infrastructure-development-auditor skill. ##initialize"
