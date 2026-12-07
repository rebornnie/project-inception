#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
用法:
  init_inception.sh <target-project-dir> [--addons <list>] [--force]

参数:
  <target-project-dir>  目标项目根目录（将在其下创建 docs/inception/）
  --addons <list>       逗号分隔的专项检查单名称，或 all
                        可选值: ai-cost, overseas, content, b2b, all
  --force               覆盖已存在的立项模板文件（默认跳过已有文件）
  -h, --help            显示此帮助信息

示例:
  init_inception.sh /path/to/my-project
  init_inception.sh /path/to/my-project --addons ai-cost,overseas,content
  init_inception.sh /path/to/my-project --addons all --force
EOF
}

resolve_script_dir() {
  local src="${BASH_SOURCE[0]}"
  while [ -L "$src" ]; do
    local dir
    dir="$(cd -P "$(dirname "$src")" && pwd)"
    src="$(readlink "$src")"
    [[ "$src" != /* ]] && src="$dir/$src"
  done
  cd -P "$(dirname "$src")" && pwd
}

SCRIPT_DIR="$(resolve_script_dir)"
SKILL_DIR="$(cd -P "$SCRIPT_DIR/.." && pwd)"
TEMPLATES_DIR="$SKILL_DIR/assets/templates"
ADDONS_DIR="$SKILL_DIR/assets/addons"
ALL_ADDONS=("ai-cost" "overseas" "content" "b2b")

TARGET_DIR=""
ADDONS_ARG=""
FORCE=0

while [ $# -gt 0 ]; do
  case "$1" in
    -h|--help)
      usage
      exit 0
      ;;
    --addons)
      if [ $# -lt 2 ]; then
        echo "错误: --addons 需要提供参数值。" >&2
        exit 1
      fi
      ADDONS_ARG="$2"
      shift 2
      ;;
    --addons=*)
      ADDONS_ARG="${1#*=}"
      shift
      ;;
    --force)
      FORCE=1
      shift
      ;;
    -*)
      echo "错误: 未知选项 '$1'。" >&2
      usage >&2
      exit 1
      ;;
    *)
      if [ -n "$TARGET_DIR" ]; then
        echo "错误: 只能指定一个目标项目目录，收到多余参数 '$1'。" >&2
        exit 1
      fi
      TARGET_DIR="$1"
      shift
      ;;
  esac
done

if [ -z "$TARGET_DIR" ]; then
  echo "错误: 缺少目标项目目录参数。" >&2
  usage >&2
  exit 1
fi

if [ ! -d "$TEMPLATES_DIR" ] || [ ! -d "$ADDONS_DIR" ]; then
  echo "错误: 未找到 Skill 模板或 Addons 目录 ($SKILL_DIR/assets)。" >&2
  exit 1
fi

SELECTED_ADDONS=()
if [ -n "$ADDONS_ARG" ]; then
  if [ "$ADDONS_ARG" = "all" ]; then
    SELECTED_ADDONS=("${ALL_ADDONS[@]}")
  else
    IFS=',' read -r -a RAW_ADDONS <<< "$ADDONS_ARG"
    for item in "${RAW_ADDONS[@]}"; do
      item="$(echo "$item" | tr -d '[:space:]')"
      [ -z "$item" ] && continue
      if [ "$item" = "all" ]; then
        SELECTED_ADDONS=("${ALL_ADDONS[@]}")
        break
      fi
      if [ ! -f "$ADDONS_DIR/addon-${item}.md" ]; then
        echo "错误: 无效的 addon '$item'。可选值: ${ALL_ADDONS[*]} 或 all。" >&2
        exit 1
      fi
      # 去重追加
      duplicate=0
      for existing in "${SELECTED_ADDONS[@]:-}"; do
        if [ "$existing" = "$item" ]; then
          duplicate=1
          break
        fi
      done
      if [ "$duplicate" -eq 0 ]; then
        SELECTED_ADDONS+=("$item")
      fi
    done
  fi
fi

mkdir -p "$TARGET_DIR"
TARGET_ABS="$(cd -P "$TARGET_DIR" && pwd)"
OUT_DIR="$TARGET_ABS/docs/inception"
mkdir -p "$OUT_DIR"

created=0
skipped=0
overwritten=0

copy_file() {
  local src="$1"
  local dst="$2"
  if [ -e "$dst" ]; then
    if [ "$FORCE" -eq 1 ]; then
      cp "$src" "$dst"
      overwritten=$((overwritten + 1))
      echo "  [覆盖] $dst"
    else
      skipped=$((skipped + 1))
      echo "  [跳过] $dst (已存在)"
    fi
  else
    cp "$src" "$dst"
    created=$((created + 1))
    echo "  [新建] $dst"
  fi
}

echo "初始化立项文档目录: $OUT_DIR"

for tpl in "$TEMPLATES_DIR"/*.md; do
  base="$(basename "$tpl")"
  copy_file "$tpl" "$OUT_DIR/$base"
done

if [ "${#SELECTED_ADDONS[@]}" -gt 0 ]; then
  mkdir -p "$OUT_DIR/addons"
  for addon in "${SELECTED_ADDONS[@]}"; do
    src="$ADDONS_DIR/addon-${addon}.md"
    dst="$OUT_DIR/addons/addon-${addon}.md"
    copy_file "$src" "$dst"
  done
fi

INDEX_FILE="$OUT_DIR/README.md"
if [ ! -e "$INDEX_FILE" ] || [ "$FORCE" -eq 1 ]; then
  NOW_TS="$(TZ=Asia/Shanghai date "+%Y-%m-%d %H:%M")"
  ADDON_SUMMARY="无"
  if [ "${#SELECTED_ADDONS[@]}" -gt 0 ]; then
    ADDON_SUMMARY="${SELECTED_ADDONS[*]}"
  fi
  INDEX_ACTION="新建"
  if [ -e "$INDEX_FILE" ]; then
    INDEX_ACTION="覆盖"
    overwritten=$((overwritten + 1))
  else
    created=$((created + 1))
  fi
  cat > "$INDEX_FILE" <<EOF
# 项目立项包（Project Inception）

- **初始化时间**：${NOW_TS} (Asia/Shanghai)
- **已挂载 Addons**：${ADDON_SUMMARY}

## 立项关卡进度

- [ ] **Gate 0**：[00-brief.md](./00-brief.md) -- 想法、约束预算、止损线与 Addons
- [ ] **Gate 1**：[01-pain-points.md](./01-pain-points.md) + [02-competitors.md](./02-competitors.md) -- 一手痛点与三类竞品拆解
- [ ] **Gate 2**：[03-business-gtm.md](./03-business-gtm.md) + [04-compliance-risk.md](./04-compliance-risk.md) -- 商业模式、冷启动获客与合规红线
- [ ] **Gate 3**：[05-tech-cost-poc.md](./05-tech-cost-poc.md) -- 核心技术壁垒与单位经济模型 PoC
- [ ] **Gate 4**：[06-mvp-prd.md](./06-mvp-prd.md) + [07-validation-plan.md](./07-validation-plan.md) -- 极简 MVP、埋点实验与工程交接
EOF
  if [ "${#SELECTED_ADDONS[@]}" -gt 0 ]; then
    {
      echo ""
      echo "## 已挂载专项检查单"
      echo ""
      for addon in "${SELECTED_ADDONS[@]}"; do
        echo "- [ ] [addons/addon-${addon}.md](./addons/addon-${addon}.md)"
      done
    } >> "$INDEX_FILE"
  fi
  echo "  [${INDEX_ACTION}] $INDEX_FILE"
else
  skipped=$((skipped + 1))
  echo "  [跳过] $INDEX_FILE (已存在)"
fi

echo "完成: 新建 ${created} 个，覆盖 ${overwritten} 个，跳过 ${skipped} 个。"
