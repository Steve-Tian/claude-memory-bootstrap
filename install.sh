#!/usr/bin/env bash
# Install claude-memory-bootstrap as a user-level Claude Code Skill.
# 把 claude-memory-bootstrap 安装为 Claude Code 用户级 Skill。
set -euo pipefail

SKILL_NAME="claude-memory-bootstrap"
SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${HOME}/.claude/skills/${SKILL_NAME}"

echo "==> claude-memory-bootstrap installer"
echo "    Source:  ${SOURCE_DIR}"
echo "    Target:  ${TARGET_DIR}"
echo ""

if [[ -d "${TARGET_DIR}" ]]; then
  echo "==> ${TARGET_DIR} already exists."
  read -r -p "    Overwrite? [y/N] " reply
  case "${reply}" in
    [yY]|[yY][eE][sS])
      rm -rf "${TARGET_DIR}"
      ;;
    *)
      echo "    Aborted. No changes made."
      exit 0
      ;;
  esac
fi

mkdir -p "${HOME}/.claude/skills"
mkdir -p "${TARGET_DIR}/references"
mkdir -p "${TARGET_DIR}/examples"

# Copy files (English versions are loaded by Claude; .zh-CN.md kept as human reference)
cp "${SOURCE_DIR}/SKILL.md" "${TARGET_DIR}/"
cp "${SOURCE_DIR}/SKILL.zh-CN.md" "${TARGET_DIR}/"
cp "${SOURCE_DIR}/references/"*.md "${TARGET_DIR}/references/"
cp "${SOURCE_DIR}/examples/"*.md "${TARGET_DIR}/examples/"

echo ""
echo "==> Installed to ${TARGET_DIR}"
echo ""
echo "Try it in any Claude Code session:"
echo "  > Set up a memory system for this project."
echo "  > 帮我建记忆系统"
echo ""
echo "To uninstall:  rm -rf ${TARGET_DIR}"
