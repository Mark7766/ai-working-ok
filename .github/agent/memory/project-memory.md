<!-- ai-working-ok: v1.0.0 -->
# 🧠 ai-working-ok — 项目长期记忆

> **用途**：存储 ai-working-ok 框架本身的稳定事实、设计决策、关键约束。
> AI Agent 在每次修改框架时应阅读此文件获取上下文。

---

## 📋 项目基本信息

| 属性 | 值 |
|------|---|
| 项目名称 | ai-working-ok |
| 项目类型 | AI 工作护栏 Skill 框架 |
| 业务场景 | 为知识工作者提供三层记忆系统 + PDCA 工作流，确保 AI Agent 在每次任务前后读取和更新项目记忆 |
| 目标用户 | 所有使用 Codex Desktop、Claude Cowork 进行知识工作的人群（运营、市场、教学、工程、财务等各行各业） |
| 当前阶段 | v1.0.0 初始版本 |
| 设计原则 | 通用性优先 > 易用性 > 可扩展性；拒绝过度设计；中文优先 |
| 主语言 | Markdown + Shell + Python 3 |
| 核心依赖 | 无（仅 Python 3 标准库 / Bash） |

---

## 🏗️ 架构概述

```
用户工作项目/
├── AGENTS.md                          # 项目工作方法论（AI 首先读取）
├── CLAUDE.md                          # Claude Code shim → @AGENTS.md
├── .codex/skills/ai-working-ok/       # Codex skill 定义
│   ├── SKILL.md                       # PDCA 工作流 + 安装/升级逻辑
│   └── verification.md                # 任务完成验证清单
└── .github/
    ├── copilot-instructions.md        # 全局行为规则
    ├── project-metadata.yml           # 机器可读的项目事实
    └── agent/
        ├── system-prompt.md           # Agent 人格 + PDCA 工作流
        ├── workflows.md               # 场景工作流（7 种工作场景）
        ├── work-standards.md          # 工作规范与输出标准
        ├── prompt-templates.md        # Prompt 模板库
        └── memory/
            ├── project-memory.md      # 🧠 长期记忆
            ├── decisions-log.md       # 📝 中期记忆 (WDR)
            └── task-history.md        # 📜 短期记忆
```

### 核心特征
- **三层记忆** — project-memory（长期）+ decisions-log（中期）+ task-history（短期）
- **PDCA 闭环** — Plan → Do → Check → Act，每项任务强制执行
- **场景工作流** — 调研/报告/方案/内容/复盘/分析/投标 7 种标准工作流
- **跨平台** — Codex Desktop 优先，同时支持 Claude Cowork、Claude Code、Copilot
- **零依赖** — 纯 Markdown + Shell 脚本，无需安装任何第三方工具

---

## 🔄 核心工作流程

```
知识工作者发起任务
      │
      ▼
AI Agent 被激活（Codex/Claude Cowork）
      │
      ├── Plan: 读取 7 个规范文件 + 3 个记忆文件
      ├── Do:   执行具体工作任务
      ├── Check: 按 work-standards.md 自检验证
      └── Act:   更新记忆文件，产出记忆更新摘要
```

---

## 📦 核心模块

| 模块 | 说明 | 状态 |
|------|------|------|
| AGENTS.md | 项目工作方法论 + PDCA 强制指令 | ✅ 完成 |
| SKILL.md | Skill 定义（Mode A/B/C/D） | ✅ 完成 |
| system-prompt.md | Agent 人格与角色定义 | ✅ 完成 |
| workflows.md | 7 种标准工作场景流 | ✅ 完成 |
| work-standards.md | 工作规范与输出标准 | ✅ 完成 |
| prompt-templates.md | 标准 Prompt 模板库 | ✅ 完成 |
| project-memory.md | 长期记忆模板 | ✅ 完成 |
| decisions-log.md | 决策日志模板 | ✅ 完成 |
| task-history.md | 任务历史模板 | ✅ 完成 |
| install.sh | 自动化安装脚本 | 🔨 待实现 |
| verify.sh | 安装验证脚本 | 🔨 待实现 |
| Codex Skill | .codex/skills/ai-working-ok/ | ✅ 完成 |
| 文档 | docs/ 快速上手和 FAQ | 🔨 待实现 |

---

## ⚠️ 关键约束

1. **零依赖** — 安装和使用不依赖任何第三方框架或服务
2. **Markdown 优先** — 所有配置文件使用 Markdown，人机可读
3. **中文生态** — 模板和文档以中文为主，面向中文知识工作者
4. **通用性** — 不预设特定行业，模板通过占位符适配各行业
5. **版本可追溯** — 所有文件包含版本标记，支持升级 diff
6. **非破坏性安装** — 安装时检查冲突，绝不静默覆盖已有文件

---

## 🐛 已知问题 & 常见坑

| 编号 | 问题描述 | 解决方案 | 日期 |
|------|---------|---------|------|
| 1 | 知识工作项目类型差异大，难以用统一模板覆盖 | 通过占位符 + 安装时定制实现适配 | 2026-07-26 |

---

## 🔧 开发环境

### 项目结构
```bash
# 克隆仓库
git clone https://github.com/Mark7766/ai-working-ok.git
cd ai-working-ok

# 查看所有文件
find . -type f -not -path './.git/*' | sort

# 在目标项目中安装
bash scripts/install.sh <目标项目路径>
```
