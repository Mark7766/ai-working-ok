<!-- ai-working-ok: v1.0.0 -->
# AGENTS.md — ai-working-ok

## 🇨🇳 语言要求

> **请始终用中文回复。所有回复默认使用中文。**
> 即使用户用英文提问，也请尽量用中文回复，除非用户明确要求使用英文。

---

## ⚠️ AI Agent 必读规范（每次任务必须执行）

本项目使用 [ai-working-ok](https://github.com/Mark7766/ai-working-ok) 三层记忆系统。**在执行任何任务之前，必须完成以下步骤：**

### Plan 阶段（强制，任务开始前）
1. 读取 `AGENTS.md` — 本文件，项目方法论速查
2. 读取 `.github/agent/system-prompt.md` — Agent 人格、角色切换、行为边界
3. 读取 `.github/agent/workflows.md` — 场景工作流
4. 读取 `.github/agent/work-standards.md` — 工作规范与输出标准
5. 读取 `.github/agent/coding-standards.md` — 编码规范（开发本框架时必读）
6. 读取 `.github/agent/memory/project-memory.md` — 项目事实和约束
7. 读取 `.github/agent/memory/decisions-log.md` — 历史决策记录（ADR）
8. 读取 `.github/agent/memory/task-history.md` — 近期任务上下文

> 📌 开发本框架（改模板/脚本/SKILL.md）时，同时遵循 work-standards.md（文档质量）和 coding-standards.md（代码质量）。

### Act 阶段（强制，任务结束后）
1. 更新 `.github/agent/memory/task-history.md` — 记录本次任务摘要
2. 如有方法论/方案决策变化 → 更新 `.github/agent/memory/decisions-log.md`
3. 如有项目事实变化（新模块、新约束、新发现）→ 更新 `.github/agent/memory/project-memory.md`
4. 如 AGENTS.md / system-prompt.md / workflows.md / work-standards.md 有事实性过时内容 → 同步更新对应文件

> ⛔ 以上步骤不可跳过。若在使用 superpowers brainstorming / writing-plans，
> 在调用这些 skill **之前**先完成 Plan 阶段，**结束后**完成 Act 阶段。

---

## 项目概述

ai-working-ok 是一个 **AI 工作护栏 Skill 框架**。为任意知识工作项目安装三层记忆系统（project-memory + decisions-log + task-history）并强制执行 PDCA 工作流，确保 AI Agent 在每次工作任务前后读取和更新项目记忆，解决"AI 做了任务 X 却丢失了上下文 Y"的问题。目标用户是所有使用 Codex Desktop、Claude Cowork 的知识工作者——无论是运营分析、市场调研、教学教案、工程投标还是财务分析，任何以"项目"为单位的工作都适用。

## 核心理念：把工作当成代码来管理

知识工作与软件开发有着相同的本质结构：

| 软件开发 | 知识工作 |
|---------|---------|
| 代码仓库 | 工作项目目录 |
| 架构设计 | 方法论/框架选择 |
| Feature/Bug/Fix | 调研/报告/方案/复盘 |
| 技术决策 (ADR) | 工作决策 (WDR) |
| 编码规范 | 工作规范 |
| CI/CD | PDCA 闭环 |

**ai-working-ok 把软件工程的最佳实践（版本管理、决策追溯、PDCA 闭环、三层记忆）带入各行各业的知识工作中。**

## 系统架构与数据流

```
知识工作者发起任务
      │
      ▼
CLAUDE.md / Codex 自动加载 ──→ AGENTS.md (PDCA 强制指令)
      │
      ├── Plan: 读取 7 个文件（AGENTS + 3 agent 规范 + 3 记忆文件）
      ├── Do:   执行工作任务（调研/分析/撰写/方案制定/内容生产）
      ├── Check: 验证输出质量（自检清单/评审标准）
      └── Act:   更新记忆文件（task-history 始终 + decisions-log/project-memory 按需）

跨平台兼容层：
  Codex Desktop → AGENTS.md (自动加载) + .codex/skills/ai-working-ok/ (skill)
  Claude Cowork → AGENTS.md (项目级指令) + CLAUDE.md shim
  Claude Code   → SKILL.md (Mode A/B/C/D) + CLAUDE.md shim
  GitHub Copilot → .github/copilot-instructions.md (自动加载)
```

- **`SKILL.md`** — Skill 定义文件，包含 Mode A(Install) / B(Plan) / C(Act) / D(Upgrade) 完整逻辑
- **`templates/zh/`** — 中文安装模板（AGENTS.md + 三层记忆文件 + agent 规范），安装时自动替换占位符
- **`scripts/`** — install.sh 自动化安装脚本 + verify.sh 安装验证
- **`docs/`** — Codex 快速上手、Claude Cowork 快速上手、FAQ

## 常用命令

```bash
# 安装（在目标项目中执行）
bash <ai-working-ok路径>/scripts/install.sh

# 验证安装
bash scripts/verify.sh

# 查看 skill 文件结构
find . -type f -not -path './.git/*' | sort
```

## 约定与模式

- **模板优先** — 所有安装文件来源于 `templates/zh/`，修改行为应先在模板中完成
- **占位符替换** — 模板中 `{{占位符}}` 由安装流程自动填充，不可手动填
- **版本标记** — 每个已安装文件第一行含 `<!-- ai-working-ok: vX.Y -->`，Upgrade 模式依赖此标记
- **中文项目** — 模板仅在 `templates/zh/` 中维护，面向中文用户
- **非代码项目** — 本工程以 Markdown + Shell 为主，无 Web 框架、无数据库、无前端
- **SKILL.md 是入口** — 所有行为定义在 SKILL.md 中，AGENTS.md 是项目级指令
- **通用性优先** — 不预设具体行业，通过占位符定制适配各行各业

## 三层记忆系统

```
🧠 project-memory.md  — 长期记忆：项目背景、方法论、约束、已知问题
📝 decisions-log.md   — 中期记忆：工作决策记录 (WDR)，为什么选 A 不选 B
📜 task-history.md    — 短期记忆：最近 30 条任务，提供近期上下文
```

三层记忆的分工原则：
- **project-memory** 回答"这个项目是什么？有什么约束？"
- **decisions-log** 回答"我们做过什么关键决策？为什么？"
- **task-history** 回答"最近做了什么？接下来要注意什么？"

## 知识工作场景（Workflows）

ai-working-ok 预定义了以下工作场景流：

| 场景 | 说明 | 典型产出 |
|------|------|---------|
| 🔍 调研分析 | 系统性研究一个问题/市场/技术 | 调研报告、竞品分析 |
| 📝 报告撰写 | 结构化的文档输出 | 工作报告、项目总结 |
| 🎯 方案制定 | 从目标到执行路径的设计 | 运营方案、实施方案 |
| ✍️ 内容生产 | 持续性的内容创作 | 文章、视频脚本、课程 |
| 🔄 项目复盘 | 对已完成工作的回顾 | 复盘报告、改进计划 |
| 📊 数据分析 | 基于数据的洞察和决策 | 分析报告、数据看板 |
| 🏗️ 工程投标 | 招投标全流程管理 | 投标文件、技术方案 |

## 重要约束

- **禁止重量级依赖** — 安装脚本仅依赖 Python 3 标准库或 Bash，不引入任何第三方框架
- **敏感数据** — 本框架不涉及凭据管理，用户自行管理敏感信息
- **版本兼容** — 通过语义版本管理（vMAJOR.MINOR.PATCH），Upgrade mode 自动 diff 模板与项目文件，保留项目定制
- **不可删除模板** — `templates/` 目录是框架源码，不可被安装或升级流程修改
- **跨平台** — 所有路径使用 `/`，Shell 脚本兼容 bash/zsh，Python 脚本兼容 3.8+
- **通用性** — 不硬编码行业假设，所有行业特定内容通过占位符和记忆文件承载
