#!/usr/bin/env bash
# ai-working-ok: v1.0.0
# 安装脚本 — 将 ai-working-ok 模板复制到目标项目中
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
TEMPLATES_DIR="$PROJECT_ROOT/templates/zh"

# 确定目标目录
TARGET_DIR="${1:-$(pwd)}"

echo "╔══════════════════════════════════════╗"
echo "║   ai-working-ok v1.0.0 安装         ║"
echo "╚══════════════════════════════════════╝"
echo ""
echo "模板目录: $TEMPLATES_DIR"
echo "目标目录: $TARGET_DIR"
echo ""

# 检查模板目录是否存在
if [ ! -d "$TEMPLATES_DIR" ]; then
    echo "❌ 错误: 模板目录不存在: $TEMPLATES_DIR"
    echo "   请确保从 ai-working-ok 仓库根目录或 scripts/ 目录运行此脚本。"
    exit 1
fi

# 检查目标目录
if [ ! -d "$TARGET_DIR" ]; then
    echo "📁 目标目录不存在，创建中..."
    mkdir -p "$TARGET_DIR"
fi

# 冲突检查
CONFLICTS=()
for file in "AGENTS.md" "CLAUDE.md" ".github/copilot-instructions.md"; do
    if [ -f "$TARGET_DIR/$file" ]; then
        CONFLICTS+=("$file")
    fi
done

if [ -d "$TARGET_DIR/.github/agent" ]; then
    CONFLICTS+=(".github/agent/ (目录)")
fi

if [ ${#CONFLICTS[@]} -gt 0 ]; then
    echo "⚠️  检测到以下文件/目录已存在："
    for conflict in "${CONFLICTS[@]}"; do
        echo "   - $conflict"
    done
    echo ""
    echo "请选择处理方式："
    echo "  1) 覆盖（有风险）"
    echo "  2) 仅复制缺失文件（推荐）"
    echo "  3) 放弃"
    read -r -p "请输入选项 (1/2/3): " choice

    case "$choice" in
        1) echo "⚠️  将覆盖已有文件..." ;;
        2) echo "📋 仅复制缺失文件..." ;;
        3) echo "🚫 已放弃安装。"; exit 0 ;;
        *) echo "❌ 无效选项，已放弃。"; exit 1 ;;
    esac
fi

# 复制模板
echo ""
echo "📋 正在复制模板文件..."

if [ "$choice" = "2" ]; then
    # 仅复制缺失文件
    cp -rn "$TEMPLATES_DIR"/. "$TARGET_DIR"/
else
    # 覆盖
    cp -rf "$TEMPLATES_DIR"/. "$TARGET_DIR"/
fi

echo ""
echo "✅ 模板文件已复制到目标目录。"

# 检查是否有占位符需要填充
HAS_PLACEHOLDERS=$(grep -r "{{" "$TARGET_DIR/AGENTS.md" 2>/dev/null | head -1 || true)

if [ -n "$HAS_PLACEHOLDERS" ]; then
    echo ""
    echo "⚠️  检测到未填充的占位符 {{...}}"
    echo ""
    echo "   ▸ 如果你使用的是 Claude Code，对 AI 说："
    echo "     '请根据我的项目定制 AGENTS.md 等文件中的占位符'"
    echo ""
    echo "   ▸ 或者将 scripts/customize-prompt.md 的内容粘贴到 AI 对话中"
    echo ""
    echo "   ▸ 也可以手动编辑 AGENTS.md 和 .github/agent/ 中的文件"
fi

echo ""
echo "╔══════════════════════════════════════╗"
echo "║   ✅ 安装完成                       ║"
echo "╚══════════════════════════════════════╝"
echo ""
echo "已安装的文件结构："
find "$TARGET_DIR" -type f -not -path '*/.git/*' | sort | while read -r f; do
    echo "  ${f#$TARGET_DIR/}"
done

echo ""
echo "下一步："
echo "  1. 如果占位符未填充，运行 AI 定制流程"
echo "  2. 打开 AGENTS.md 查看项目工作方法论"
echo "  3. 从现在起，AI 会在每次任务前后执行 PDCA"
