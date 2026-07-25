#!/usr/bin/env bash
# ai-working-ok: v1.0.0
# 验证脚本 — 检查 ai-working-ok 安装完整性
set -euo pipefail

TARGET_DIR="${1:-$(pwd)}"

echo "🔍 验证 ai-working-ok 安装..."
echo "   目标目录: $TARGET_DIR"
echo ""

PASS=0
FAIL=0

check_file() {
    local file="$1"
    local description="$2"
    if [ -f "$TARGET_DIR/$file" ]; then
        echo "  ✅ $file — $description"
        PASS=$((PASS + 1))
    else
        echo "  ❌ $file — 缺失 ($description)"
        FAIL=$((FAIL + 1))
    fi
}

check_dir() {
    local dir="$1"
    local description="$2"
    if [ -d "$TARGET_DIR/$dir" ]; then
        echo "  ✅ $dir/ — $description"
        PASS=$((PASS + 1))
    else
        echo "  ❌ $dir/ — 缺失 ($description)"
        FAIL=$((FAIL + 1))
    fi
}

check_no_placeholders() {
    local file="$1"
    if [ -f "$TARGET_DIR/$file" ]; then
        if grep -q "{{" "$TARGET_DIR/$file" 2>/dev/null; then
            echo "  ⚠️  $file — 含未填充占位符 {{...}}"
            FAIL=$((FAIL + 1))
        else
            echo "  ✅ $file — 占位符已填充"
            PASS=$((PASS + 1))
        fi
    fi
}

echo "📋 检查核心文件..."
check_file "AGENTS.md" "项目工作方法论"
check_file "CLAUDE.md" "Claude Code shim"
check_file ".github/copilot-instructions.md" "Copilot 指令"

echo ""
echo "📋 检查 agent 配置..."
check_file ".github/agent/system-prompt.md" "Agent 人格定义"
check_file ".github/agent/workflows.md" "场景工作流"
check_file ".github/agent/work-standards.md" "工作规范"
check_file ".github/agent/prompt-templates.md" "Prompt 模板"

echo ""
echo "📋 检查记忆文件..."
check_file ".github/agent/memory/project-memory.md" "长期记忆"
check_file ".github/agent/memory/decisions-log.md" "决策日志"
check_file ".github/agent/memory/task-history.md" "任务历史"

echo ""
echo "📋 检查 Codex 支持..."
check_file ".codex/skills/ai-working-ok/SKILL.md" "Codex Skill"
check_file ".codex/skills/ai-working-ok/verification.md" "验证清单"

echo ""
echo "📋 检查占位符填充状态..."
check_no_placeholders "AGENTS.md"
check_no_placeholders ".github/copilot-instructions.md"
check_no_placeholders ".github/agent/system-prompt.md"
check_no_placeholders ".github/agent/memory/project-memory.md"
check_no_placeholders ".github/agent/memory/decisions-log.md"
check_no_placeholders ".github/agent/memory/task-history.md"

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  结果: $PASS 通过, $FAIL 失败"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if [ "$FAIL" -gt 0 ]; then
    echo ""
    echo "💡 修复建议："
    echo "   - 缺失文件：重新运行安装或从 templates/zh/ 手动复制"
    echo "   - 占位符未填充：对 AI 说 '请根据项目定制 AGENTS.md 中的占位符'"
    exit 1
else
    echo ""
    echo "✅ 安装完整，一切就绪！"
fi
