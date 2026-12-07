#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
用法:
  install-skill.sh [--target <dir>] [--sync-tools] [--uninstall]

参数:
  --target <dir>   指定全局技能安装目录（默认: ~/.agents/skills）
  --sync-tools     额外为已存在的 ~/.claude/skills 与 ~/.codex/skills 创建相对软链
  --uninstall      安全移除软链（不会删除非软链的真实目录）
  -h, --help       显示此帮助信息
EOF
}

SCRIPT_DIR="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd -P "$SCRIPT_DIR/.." && pwd)"
SKILL_NAME="project-inception"
SOURCE_DIR="$REPO_ROOT/skills/$SKILL_NAME"

TARGET_BASE="${HOME}/.agents/skills"
SYNC_TOOLS=0
UNINSTALL=0

while [ $# -gt 0 ]; do
  case "$1" in
    -h|--help)
      usage
      exit 0
      ;;
    --target)
      if [ $# -lt 2 ]; then
        echo "错误: --target 需要提供目录路径。" >&2
        exit 1
      fi
      TARGET_BASE="$2"
      shift 2
      ;;
    --target=*)
      TARGET_BASE="${1#*=}"
      shift
      ;;
    --sync-tools)
      SYNC_TOOLS=1
      shift
      ;;
    --uninstall)
      UNINSTALL=1
      shift
      ;;
    *)
      echo "错误: 未知参数 '$1'。" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [ ! -f "$SOURCE_DIR/SKILL.md" ]; then
  echo "错误: 未找到 Skill 源目录 ($SOURCE_DIR/SKILL.md)。" >&2
  exit 1
fi

link_safely() {
  local src="$1"
  local dst="$2"
  local parent
  parent="$(dirname "$dst")"
  mkdir -p "$parent"

  if [ -L "$dst" ]; then
    local current
    current="$(readlink "$dst")"
    if [ "$current" = "$src" ]; then
      echo "[已存在] $dst -> $src"
      return 0
    fi
    ln -sfn "$src" "$dst"
    echo "[已更新] $dst -> $src"
  elif [ -e "$dst" ]; then
    echo "错误: 目标路径已存在且不是软链，已中止以防误删: $dst" >&2
    exit 1
  else
    ln -s "$src" "$dst"
    echo "[已安装] $dst -> $src"
  fi
}

unlink_safely() {
  local dst="$1"
  if [ -L "$dst" ]; then
    rm "$dst"
    echo "[已卸载] $dst"
  elif [ -e "$dst" ]; then
    echo "错误: 目标路径不是软链，拒绝删除: $dst" >&2
    exit 1
  else
    echo "[未安装] $dst"
  fi
}

PRIMARY_DST="$TARGET_BASE/$SKILL_NAME"

if [ "$UNINSTALL" -eq 1 ]; then
  unlink_safely "$PRIMARY_DST"
  if [ "$SYNC_TOOLS" -eq 1 ]; then
    for tool_dir in "${HOME}/.claude/skills" "${HOME}/.codex/skills"; do
      if [ -d "$tool_dir" ]; then
        unlink_safely "$tool_dir/$SKILL_NAME"
      fi
    done
  fi
  exit 0
fi

link_safely "$SOURCE_DIR" "$PRIMARY_DST"

if [ "$SYNC_TOOLS" -eq 1 ]; then
  for tool_dir in "${HOME}/.claude/skills" "${HOME}/.codex/skills"; do
    if [ -d "$tool_dir" ]; then
      link_safely "../../.agents/skills/$SKILL_NAME" "$tool_dir/$SKILL_NAME"
    fi
  done
fi
