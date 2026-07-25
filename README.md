# 🧠 ai-working-ok — AI 工作护栏，让每次任务都有始有终

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)](CHANGELOG.md)

> **把工作当成代码来管理。** 三层记忆 + PDCA 闭环，确保 AI Agent 不会"做了任务 X 却丢了上下文 Y"。
>
> 🎯 **主要平台：Codex Desktop。** 也支持 Claude Cowork、Claude Code、GitHub Copilot。

---

## 🚀 一句话安装

打开 **Codex Desktop**，创建或打开你的工作项目，在对话框中输入：

```
安装 https://github.com/Mark7766/ai-working-ok/releases/latest
```

AI 会自动下载安装包、问你项目方向、完成全部定制。30 秒搞定。

> 💡 **推荐使用 Release URL**——版本明确、下载更快、不依赖 git。
>
> 也支持这些方式：
> - 仓库地址：`安装 https://github.com/Mark7766/ai-working-ok`
> - 指定版本：`安装 https://github.com/Mark7766/ai-working-ok/releases/tag/v1.0.0`
> - 传统方式：`install ai-working-ok` 或 `bash scripts/install.sh`

### 📥 手动下载安装

```bash
# 下载最新 release 安装包并解压到你的项目
curl -L https://github.com/Mark7766/ai-working-ok/releases/latest/download/ai-working-ok-latest.tar.gz | tar xz -C /path/to/your/project
```

---

## 🤔 解决什么问题？

知识工作者在使用 AI 时，面临和开发者相同的问题：

| 问题 | 表现 |
|------|------|
| 🔄 **上下文丢失** | 每次新对话，AI 都像"失忆"，需要重新解释项目背景 |
| 🔀 **决策不一致** | AI 这次用方法 A，下次用方法 B，没有连续性和积累 |
| 📉 **质量波动** | 有时输出很好，有时敷衍——没有标准化的质量检查 |
| 🗑️ **经验流失** | 做完一个项目，经验教训全在脑子里，下次重来 |

**ai-working-ok** 把软件工程的最佳实践——版本管理、决策追溯、PDCA 闭环、三层记忆——带入各行各业的知识工作中。

---

## 🎯 核心理念：知识工作 = 代码

```
软件开发              知识工作
─────────            ─────────
代码仓库          =   工作项目目录
架构设计          =   方法论 / 框架选择
Feature/Bug/Fix   =   调研 / 报告 / 方案 / 复盘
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
      ├── Plan:   读取记忆文件，理解上下文
      ├── Do:     执行工作任务
      ├── Check:  验证输出质量（对照 work-standards.md）
      └── Act:    更新记忆文件，沉淀经验
```

### 三层记忆

| 层级 | 文件 | 存什么 | 什么时候更新 |
|------|------|------|-------------|
| 🧠 长期 | `project-memory.md` | 项目背景、方法论、约束、已知坑 | 项目事实变化时 |
| 📝 中期 | `decisions-log.md` | 工作决策记录 (WDR)：为什么选 A 不选 B | 有重要决策时 |
| 📜 短期 | `task-history.md` | 最近 30 条任务摘要 | **每次任务后** |

### PDCA 闭环

| 阶段 | 做什么 | 什么时候 |
|------|------|---------|
| **Plan** | AI 读取 3 个记忆文件 + 4 个规范文件，获取完整上下文 | 任务开始前 |
| **Do** | 按 7 种场景工作流执行任务 | 执行中 |
| **Check** | 对照 `work-standards.md` + `verification.md` 自检质量 | 产出完成后 |
| **Act** | 更新记忆文件，输出「记忆更新」小节 | ⚠️ 不可跳过 |

---

## 📦 安装后的项目结构

```
<你的项目>/
├── AGENTS.md                          # 🎯 AI 首先读取的入口文件
├── CLAUDE.md                          # Claude Code/Cowork shim
├── .codex/skills/ai-working-ok/       # Codex Skill 定义
│   ├── SKILL.md                       #   PDCA 工作流
│   └── verification.md                #   任务完成验证清单
└── .github/
    ├── copilot-instructions.md        # Copilot 全局行为规则
    ├── project-metadata.yml           # 机器可读的项目事实
    └── agent/
        ├── system-prompt.md           # Agent 人格 + 5 种角色 + PDCA
        ├── workflows.md               # 7 种知识工作场景流
        ├── work-standards.md          # 工作规范与输出标准
        ├── prompt-templates.md        # 8 种 Prompt 模板
        └── memory/                    # 🧠 三层记忆
            ├── project-memory.md      #   长期
            ├── decisions-log.md       #   中期
            └── task-history.md        #   短期
```

---

## 🎬 适用场景

ai-working-ok 面向**所有以"项目"为单位的知识工作**：

| 行业/领域 | 典型项目 |
|----------|---------|
| 📱 新媒体运营 | 运营分析、内容规划、选题策划、数据复盘 |
| 📊 商业分析 | 市场调研、竞品分析、行业研究 |
| 📝 教育培训 | 课程设计、教学教案、学员评估 |
| 🏗️ 工程行业 | 技术方案、投标文件、项目报告 |
| 💰 财务金融 | 财务分析、投资报告、风险评估 |
| 🎯 市场营销 | 营销方案、活动策划、品牌分析 |
| 📋 项目管理 | 项目规划、进度跟踪、复盘总结 |
| 🔬 学术研究 | 文献综述、研究报告、论文写作 |
| 💡 创意策划 | 活动创意、产品策划、品牌定位 |
| 🏢 企业运营 | 运营分析、流程优化、制度设计 |

**任何有明确目标、需要多步骤完成、需要积累经验的工作，都适用。**

---

## 🚀 第一次使用

安装后，在 Codex Desktop 中尝试这样开始：

```
我要做一个小红书账号的 Q3 运营规划，目标受众是 25-35 岁的职场女性，
内容方向是职场成长和个人效率。先帮我做竞品分析和内容策略方案。
```

AI Agent 会：
1. **Plan** — 读取记忆文件，理解这是"自媒体运营"项目
2. **Do** — 按「调研分析 → 方案制定」场景流执行
3. **Check** — 对照 work-standards.md 自检输出质量
4. **Act** — 在 task-history.md 记录任务，在 decisions-log.md 记录方法论选择

下次新对话时，AI 会自动读取这些记忆——**它知道上次做了什么、为什么那样做、接下来该注意什么。**

---

## 🔄 ai-coding-ok × ai-working-ok 双护栏

ai-working-ok 自身是一个代码项目（Shell 脚本 + Markdown 模板），因此同时安装了 **ai-coding-ok** 作为开发护栏：

| | ai-coding-ok | ai-working-ok |
|------|-------------|-------------|
| 面向 | 软件开发者 | 知识工作者 |
| 场景 | Feature / Bug / Refactor | 调研 / 报告 / 方案 / 内容 / 复盘 / 分析 / 投标 |
| 规范 | `coding-standards.md` | `work-standards.md` |
| 决策 | ADR（技术决策）| WDR（工作决策） |
| 平台 | Claude Code > Copilot > Cursor | **Codex Desktop** > Claude Cowork |
| 关系 | ai-working-ok 开发时使用 | 安装到用户项目后使用 |

```
ai-working-ok 仓库自身：
  ├── 开发 ai-working-ok 框架 → 走 ai-coding-ok 护栏（ADR + coding-standards）
  └── templates/zh/             → 安装给用户 → 走 ai-working-ok 护栏（WDR + work-standards）
```

---

## 📚 文档

| 文档 | 说明 |
|------|------|
| [Codex Desktop 快速上手](docs/codex-quickstart.md) | 5 分钟在 Codex 中用起来 |
| [Claude Cowork 快速上手](docs/claude-cowork-quickstart.md) | 在 Cowork 中协作使用 |
| [与 Superpowers 组合](docs/superpowers-combo.md) | brainstorming + writing-plans + PDCA |
| [常见问题](docs/faq.md) | FAQ |

---

## 🛠️ 框架开发

```bash
# 克隆仓库
git clone https://github.com/Mark7766/ai-working-ok.git
cd ai-working-ok

# 查看全部文件
find . -type f -not -path './.git/*' | sort

# 在目标项目中测试安装
bash scripts/install.sh /tmp/test-project

# 验证安装完整性
bash scripts/verify.sh /tmp/test-project
```

### 项目原则

- **零依赖** — 纯 Markdown + Shell + Python 3 标准库
- **模板优先** — 所有安装文件来源于 `templates/zh/`，修改从此开始
- **版本可追溯** — 每个文件含版本标记 `<!-- ai-working-ok: vX.Y -->`，支持 Upgrade 模式 diff
- **通用性优先** — 不预设行业，通过占位符 `{{...}}` 适配各行业
- **中文生态** — 面向中文知识工作者，AGENTS.md 强制中文回复
- **非破坏性安装** — 检测冲突、no-clobber，绝不静默覆盖

### 参与贡献

```bash
# 1. 修改模板（所有安装内容的源头）
vim templates/zh/AGENTS.md

# 2. 同步到根目录（如果影响框架自身）
cp templates/zh/AGENTS.md AGENTS.md  # 然后去掉 {{占位符}}

# 3. 更新版本号和 CHANGELOG

# 4. 提交（遵循 Conventional Commits）
git commit -m "feat(templates): 描述变更"

# 5. 确保 CI 通过
```

---

## 📄 License

MIT © 2026 Mark
