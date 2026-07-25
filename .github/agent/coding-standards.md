<!-- ai-coding-ok: v4.1.0 -->
# 📏 ai-working-ok — 编码规范

> 所有人类和 AI 提交的代码（Markdown / Shell / Python / YAML）都应遵守本文件中的规范。

---

## 1. 项目技术栈

| 语言 | 用途 | 版本要求 |
|------|------|---------|
| Markdown | 模板、文档、规范文件 | — |
| Shell (Bash) | 安装/验证脚本 | Bash 3.2+ |
| Python 3 | 安装脚本 | Python 3.8+ |
| YAML | CI 配置、元数据 | — |

---

## 2. Markdown 规范

### 2.1 文件结构

```markdown
<!-- ai-working-ok: vX.Y.Z -->
# 一级标题 — 文件名

> 引导语/概述（可选）

## 二级章节（##）

### 三级小节（###）

正文段落，不超过 5 行。

- 列表项
- 列表项
```

### 2.2 版本标记

- 每个已安装文件第一行必须含版本标记：`<!-- ai-working-ok: vX.Y.Z -->`
- 框架源码文件（templates/zh/ 下）保留 `{{占位符}}`
- 项目文件不含占位符

### 2.3 命名规范

| 类型 | 规范 | 示例 |
|------|------|------|
| 文档/模板 | kebab-case | `coding-standards.md` |
| 目录 | kebab-case 或 单数名词 | `templates/zh/`, `docs/` |
| 记忆文件 | kebab-case | `project-memory.md` |

---

## 3. Shell 规范

### 3.1 Shebang 和初始设置

```bash
#!/usr/bin/env bash
# ai-working-ok: vX.Y.Z
# 脚本用途简述
set -euo pipefail
```

- `set -e`: 命令失败立即退出
- `set -u`: 引用未定义变量视为错误
- `set -o pipefail`: 管道中任一命令失败则管道失败

### 3.2 变量命名

```bash
# ✅ 正确 — 大写下划线
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATES_DIR="$PROJECT_ROOT/templates/zh"
TARGET_DIR="${1:-$(pwd)}"

# ❌ 错误 — 小写或无引号
target_dir=$1
```

### 3.3 错误处理

```bash
# ✅ 检查关键操作
if [ ! -d "$TEMPLATES_DIR" ]; then
    echo "❌ 错误: 模板目录不存在: $TEMPLATES_DIR" >&2
    exit 1
fi

# ✅ 清理临时文件
trap 'rm -rf "$TMP_DIR"' EXIT
```

### 3.4 用户交互

```bash
# 使用 echo 输出信息，带 emoji 前缀
echo "✅ 安装完成"
echo "⚠️  检测到冲突"
echo "❌ 操作失败"
echo "📋 正在复制文件..."
```

---

## 4. Python 规范

### 4.1 导入（仅标准库）

```python
# 标准库（按字母序）
from __future__ import annotations

from pathlib import Path
import shutil
import sys
```

- ai-working-ok 零外部依赖，仅使用 Python 3 标准库
- 导入分一组（仅标准库），按字母序排列

### 4.2 函数签名

```python
def copy_templates(src: Path, dst: Path, *, no_clobber: bool = True) -> int:
    """Copy template files from src to dst.

    Args:
        src: Source template directory.
        dst: Destination project directory.
        no_clobber: If True, skip existing files.

    Returns:
        Number of files copied.
    """
    ...
```

### 4.3 错误处理

```python
# ✅ 具体异常
try:
    result = subprocess.run(cmd, capture_output=True, text=True)
except FileNotFoundError:
    print(f"❌ 命令未找到: {cmd[0]}", file=sys.stderr)
    sys.exit(1)

# ❌ 裸 except
try:
    ...
except:
    pass
```

---

## 5. YAML 规范

- 使用 2 空格缩进
- 列表项使用 `- ` 前缀
- 字符串不需要引号（除非含特殊字符）
- 注释使用 `# ` 前缀

---

## 6. Git 规范

### 6.1 Commit Message

- 遵循 [Conventional Commits](https://www.conventionalcommits.org/)
- 格式：`<type>(<scope>): <subject>`
- 类型：`feat` / `fix` / `docs` / `style` / `refactor` / `test` / `chore`
- scope 可选：`templates`, `scripts`, `docs`, `skill`, `memory`

### 6.2 示例

```
feat(templates): 新增 AI for Work 场景模板
fix(install): 修复占位符替换遗漏问题
docs: 更新 Codex 快速上手文档
chore: 升级 ai-coding-ok 到 v4.2.0
```

---

## 7. 目录约定

```
ai-working-ok/
├── AGENTS.md              # 项目方法论（开发用）
├── SKILL.md               # Skill 入口（Mode A/B/C/D）
├── CLAUDE.md              # Claude Code shim
├── README.md              # 用户文档
├── CHANGELOG.md           # 版本日志
├── .gitignore
├── .github/agent/         # Agent 规范 + 记忆
├── .codex/skills/         # Codex skill 定义
├── .cursor/rules/         # Cursor 规则
├── templates/zh/          # 🚫 安装模板源（修改必须从此开始）
├── docs/                  # 文档
├── scripts/               # 安装/验证脚本
└── skills/                # Claude Code skill 文件
```

---

## 8. 重要约束

- **零外部依赖** — Shell 脚本仅依赖 bash，Python 脚本仅依赖标准库
- **模板优先** — 对安装内容的修改必须先在 `templates/zh/` 中完成
- **跨平台路径** — 所有路径使用 `/`，不依赖 OS 特定分隔符
- **非破坏性安装** — 安装脚本默认 no-clobber，绝不静默覆盖
