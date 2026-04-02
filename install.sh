#!/bin/bash
# dotfiles install script
# 새 컴퓨터에서 실행: bash install.sh

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=== dotfiles 설치 시작 ==="

# ~/.claude 디렉토리 생성
mkdir -p ~/.claude

# CLAUDE.md 심볼릭 링크
if [ -f ~/.claude/CLAUDE.md ] && [ ! -L ~/.claude/CLAUDE.md ]; then
  echo "[백업] 기존 ~/.claude/CLAUDE.md → ~/.claude/CLAUDE.md.bak"
  mv ~/.claude/CLAUDE.md ~/.claude/CLAUDE.md.bak
fi

ln -sf "$DOTFILES_DIR/.claude/CLAUDE.md" ~/.claude/CLAUDE.md
echo "[완료] ~/.claude/CLAUDE.md → $DOTFILES_DIR/.claude/CLAUDE.md"

echo "=== dotfiles 설치 완료 ==="
