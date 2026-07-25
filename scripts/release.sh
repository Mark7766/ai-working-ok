#!/usr/bin/env bash
# ai-working-ok: v1.0.0
# Release 打包脚本 — 将 templates/zh/ 打包为可分发的 tar.gz
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
TEMPLATES_DIR="$PROJECT_ROOT/templates/zh"

# 版本号：从 git tag 获取，或手动指定
VERSION="${1:-$(git -C "$PROJECT_ROOT" describe --tags --abbrev=0 2>/dev/null || echo "v1.0.0")}"
# 去掉前缀 v（如果有）
VERSION_NUM="${VERSION#v}"

OUTPUT_DIR="${2:-$PROJECT_ROOT/dist}"
PACKAGE_NAME="ai-working-ok-${VERSION}.tar.gz"
PACKAGE_PATH="$OUTPUT_DIR/$PACKAGE_NAME"

echo "╔══════════════════════════════════════╗"
echo "║   ai-working-ok Release 打包        ║"
echo "╚══════════════════════════════════════╝"
echo ""
echo "版本:     $VERSION"
echo "模板目录: $TEMPLATES_DIR"
echo "输出文件: $PACKAGE_PATH"
echo ""

# 检查模板目录
if [ ! -d "$TEMPLATES_DIR" ]; then
    echo "❌ 错误: 模板目录不存在: $TEMPLATES_DIR"
    exit 1
fi

# 创建输出目录
mkdir -p "$OUTPUT_DIR"

# 创建临时目录用于打包
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

# 将模板复制到临时目录
echo "📋 复制模板文件..."
cp -r "$TEMPLATES_DIR"/. "$TMP_DIR/"

# 移除模板中的 .claude 目录（Claude Code 专用 hooks，不需要在 release 包中）
# 保留 .codex 和 .github
rm -rf "$TMP_DIR/.claude" 2>/dev/null || true

# 添加版本文件
echo "$VERSION" > "$TMP_DIR/.ai-working-ok-version"
echo "release-date: $(date +%Y-%m-%d)" >> "$TMP_DIR/.ai-working-ok-version"
echo "templates-source: https://github.com/Mark7766/ai-working-ok" >> "$TMP_DIR/.ai-working-ok-version"

# 打包
echo "📦 打包中..."
cd "$TMP_DIR"
tar czf "$PACKAGE_PATH" .

# 计算 checksum
if command -v shasum &>/dev/null; then
    SHA256=$(shasum -a 256 "$PACKAGE_PATH" | awk '{print $1}')
elif command -v sha256sum &>/dev/null; then
    SHA256=$(sha256sum "$PACKAGE_PATH" | awk '{print $1}')
else
    SHA256="(shasum not available)"
fi

PACKAGE_SIZE=$(du -h "$PACKAGE_PATH" | cut -f1)

echo ""
echo "╔══════════════════════════════════════╗"
echo "║   ✅ 打包完成                       ║"
echo "╚══════════════════════════════════════╝"
echo ""
echo "文件:   $PACKAGE_PATH"
echo "大小:   $PACKAGE_SIZE"
echo "SHA256: $SHA256"
echo ""
echo "包含文件:"
tar tzf "$PACKAGE_PATH" | sort | while read -r f; do
    echo "  $f"
done
echo ""
echo "安装方式（在 Codex Desktop 对话框中粘贴）:"
echo ""
echo "  安装 https://github.com/Mark7766/ai-working-ok/releases/download/$VERSION/ai-working-ok-${VERSION}.tar.gz"
echo ""
echo "手动安装:"
echo ""
echo "  curl -L https://github.com/Mark7766/ai-working-ok/releases/download/$VERSION/ai-working-ok-${VERSION}.tar.gz | tar xz -C /path/to/your/project"
echo ""
echo "下一步:"
echo "  1. 上传 $PACKAGE_NAME 到 GitHub Release"
echo "  2. 或者提交 tag 触发 GitHub Actions 自动发布："
echo "     git tag $VERSION && git push origin $VERSION"
