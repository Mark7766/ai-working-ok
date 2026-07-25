# 🧠 ai-working-ok — AI 工作护栏，让每次任务都有始有终

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)](CHANGELOG.md)

> **把工作当成代码来管理。** 三层记忆 + PDCA 闭环，确保 AI Agent 不会"做了任务 X 却丢了上下文 Y"。

---

## 🤔 解决什么问题？

知识工作者在使用 AI（Codex、Claude Cowork、Copilot）时，面临和开发者相同的问题：

| 问题 | 表现 |
|------|------|
| 🔄 **上下文丢失** | 每次新对话，AI 都像"失忆"一样，需要重新解释项目背景 |
| 🔀 **决策不一致** | AI 这次用方法 A，下次用方法 B，没有连续性和积累 |
| 📉 **质量波动** | 有时输出很好，有时敷衍——没有标准化的质量检查 |
| 🗑️ **经验流失** | 做完一个项目，经验教训全在脑子里，下次重来 |

**ai-working-ok** 把软件工程的最佳实践（版本管理、决策追溯、PDCA 闭环、三层记忆）带入各行各业的知识工作中。

---

## 🎯 核心理念：知识工作 = 代码

```
知识工作与软件开发的本质结构是相同的：

软件开发              知识工作
─────────            ─────────
代码仓库          =   工作项目目录
架构设计          =   方法论/框架选择
Feature/Bug/Fix   =   调研/报告/方案/复盘
技术决策 (ADR)    =   工作决策 (WDR)
编码规范          =   工作规范
CI/CD             =   PDCA 闭环
```

---

## 🏗️ 三层记忆 + PDCA 闭环

```
知识工作者发起任务
      │
      ▼
AI Agent 被激活（Codex / Claude Cowork）
      │
      ├── Plan: 读取 7 个规范文件 + 3 个记忆文件
      ├── Do:   执行具体工作任务
      ├── Check: 验证输出质量（对照 work-standards.md）
      └── Act:   更新记忆文件，沉淀经验
```

### 三层记忆

| 层级 | 文件 | 内容 | 更新频率 |
|------|------|------|---------|
| 🧠 长期 | `project-memory.md` | 项目背景、方法论、约束、已知问题 | 事实变化时 |
| 📝 中期 | `decisions-log.md` | 工作决策记录 (WDR)：为什么选 A 不选 B | 有决策时 |
| 📜 短期 | `task-history.md` | 最近 30 条任务摘要 | 每次任务后 |

### PDCA 闭环

- **Plan** — 任务开始前，AI 自动读取记忆文件获取上下文
- **Do** — 执行工作任务，按场景流操作
- **Check** — 对照规范自检输出质量
- **Act** — ⚠️ 更新记忆文件，沉淀经验（不可跳过）

---

## 📦 安装

### 方式一：通过 AI Agent 安装（推荐）

在 Claude Code 或支持 Skill 的 AI 工具中，对着你的工作目录说：

> "install ai-working-ok"

AI Agent 会自动：
1. 从 ai-working-ok 仓库复制模板到你的项目
2. 询问你的项目方向（一句话描述）
3. 自动推断和定制所有配置
4. 初始化第一条任务记录

### 方式二：手动安装

```bash
# 1. 克隆 ai-working-ok
git clone https://github.com/Mark7766/ai-working-ok.git
cd ai-working-ok

# 2. 在目标项目中安装
bash scripts/install.sh /path/to/your/project

# 3. 进入你的项目目录，开始工作
cd /path/to/your/project
```

### 安装后的文件结构

```
<你的项目>/
├── AGENTS.md                          # 项目工作方法论（AI 首先读取）
├── CLAUDE.md                          # Claude Code/Cowork 自动加载
├── .codex/skills/ai-working-ok/       # Codex skill 定义
└── .github/
    ├── copilot-instructions.md        # Copilot 行为指令
    ├── project-metadata.yml           # 项目元数据
    └── agent/
        ├── system-prompt.md           # Agent 人格和 PDCA 流
        ├── workflows.md               # 7 种场景工作流
        ├── work-standards.md          # 工作规范
        ├── prompt-templates.md        # Prompt 模板库
        └── memory/                    # 三层记忆
            ├── project-memory.md
            ├── decisions-log.md
            └── task-history.md
```

---

## 🎬 适用场景

ai-working-ok 面向**所有以"项目"为单位的知识工作**：

| 行业/领域 | 典型项目 |
|----------|---------|
| 📱 新媒体运营 | 运营分析、内容规划、爆款创作 |
| 📊 商业分析 | 市场调研、竞品分析、行业研究 |
| 📝 教育培训 | 课程设计、教学教案、学员评估 |
| 🏗️ 工程行业 | 技术方案、投标文件、项目报告 |
| 💰 财务金融 | 财务分析、投资报告、风险评估 |
| 🎯 市场营销 | 营销方案、活动策划、品牌分析 |
| 📋 项目管理 | 项目规划、进度跟踪、复盘总结 |
| 🔬 学术研究 | 文献综述、研究报告、论文写作 |

**任何有明确目标、需要多步骤完成、需要积累经验的工作，都适用。**

---

## 🚀 你的第一次 AI for Work

安装后，尝试这样启动第一个任务：

```
我要做一个小红书账号的 Q3 运营规划，目标受众是 25-35 岁的职场女性，
内容方向是职场成长和个人效率。先帮我做一个竞品分析和内容策略方案。
```

AI Agent 会：
1. **Plan**：读取你的记忆文件（首次是框架模板）
2. **Do**：按调研分析 → 方案制定的工作流执行
3. **Check**：对照规范自检输出质量
4. **Act**：在 task-history.md 记录这次任务，在 decisions-log.md 记录方法论选择

下次你再开启新对话时，AI 会先读取这些记忆——它知道你上次做了什么、为什么那样做、接下来应该注意什么。

---

## 🔄 与 ai-coding-ok 的关系

| | ai-coding-ok | ai-working-ok |
|------|-------------|-------------|
| 面向用户 | 软件开发者 | 知识工作者 |
| 核心场景 | 编码/Bug/重构 | 调研/报告/方案/内容/复盘 |
| 平台优先级 | Claude Code > Copilot > Cursor | Codex Desktop > Claude Cowork |
| 规范文件 | coding-standards.md | work-standards.md |
| 决策记录 | ADR (技术决策) | WDR (工作决策) |
| 设计哲学 | 相同（三层记忆 + PDCA） | 相同（三层记忆 + PDCA） |

两个项目共享底层设计哲学，但面向不同的用户群体和工作场景。

---

## 📚 文档

- [Codex Desktop 快速上手](docs/codex-quickstart.md)
- [Claude Cowork 快速上手](docs/claude-cowork-quickstart.md)
- [与 Superpowers 组合使用](docs/superpowers-combo.md)
- [常见问题](docs/faq.md)

---

## 🛠️ 开发

```bash
# 查看所有文件
find . -type f -not -path './.git/*' | sort

# 模板位置
ls templates/zh/

# 验证安装
bash scripts/verify.sh <目标项目路径>
```

### 项目原则

- **零依赖** — 纯 Markdown + Shell + Python 3 标准库
- **模板优先** — 所有安装文件来源于 `templates/zh/`
- **版本可追溯** — 每个已安装文件含版本标记 `<!-- ai-working-ok: vX.Y -->`
- **通用性优先** — 不预设行业假设，通过占位符适配各行业
- **中文生态** — 面向中文知识工作者

---

## 📄 License

MIT © 2026 Mark
