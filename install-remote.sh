#!/usr/bin/env bash
set -euo pipefail

REPO="${INFRA_AUDITOR_REPO:-YOUR_ORG/infrastructure-development-auditor}"
REF="${INFRA_AUDITOR_REF:-main}"
SKILL_NAME="infrastructure-development-auditor"
TARGET_BASE="${PWD}/.agent/skills"
TARGET="${TARGET_BASE}/${SKILL_NAME}"
FORCE="${INFRA_AUDITOR_FORCE:-false}"

if [[ "$REPO" == "YOUR_ORG/"* ]]; then
  echo "Set INFRA_AUDITOR_REPO=owner/repository after publishing the repository." >&2
  exit 2
fi

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

URL="https://github.com/${REPO}/archive/refs/heads/${REF}.tar.gz"
if command -v curl >/dev/null 2>&1; then
  curl -fsSL "$URL" -o "$TMP/repo.tar.gz"
elif command -v wget >/dev/null 2>&1; then
  wget -q "$URL" -O "$TMP/repo.tar.gz"
else
  echo "Install curl or wget first." >&2
  exit 1
fi

mkdir "$TMP/unpacked"
tar -xzf "$TMP/repo.tar.gz" -C "$TMP/unpacked" --strip-components=1
SOURCE="$TMP/unpacked/.agent/skills/${SKILL_NAME}"
if [[ ! -f "$SOURCE/SKILL.md" ]]; then
  echo "Skill not found in downloaded repository archive." >&2
  exit 1
fi

mkdir -p "$TARGET_BASE"
if [[ -e "$TARGET" ]]; then
  if [[ "$FORCE" != "true" ]]; then
    echo "Already exists: $TARGET. Set INFRA_AUDITOR_FORCE=true to replace." >&2
    exit 1
  fi
  mv "$TARGET" "${TARGET}.backup-$(date +%Y%m%d-%H%M%S)"
fi
cp -R "$SOURCE" "$TARGET"
echo "Installed ${SKILL_NAME} to: ${TARGET}"
echo "Next: Use the infrastructure-development-auditor skill. ##initialize"
