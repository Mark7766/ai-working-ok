---
name: ai-working-ok
description: 在任何知识工作任务（调研、报告、方案、内容、复盘、分析、投标等）时使用此 skill——当项目包含 `.github/agent/memory/` 或 `AGENTS.md` 时。在执行工作任务前加载三层项目记忆（project-memory、decisions-log、task-history）和 AGENTS.md，完成任务后更新 task-history（始终）、decisions-log（决策变更时）和 project-memory（事实变更时）——这是 PDCA 护栏，防止"AI 做了任务 X 却丢失了上下文 Y"。同时处理 INSTALL（用户说"install ai-working-ok"、"初始化 ai-working-ok"等，或项目尚无 `.github/agent/memory/` 时）——复制模板并定制占位符。也处理 UPGRADE（用户说"upgrade ai-working-ok"、"升级 ai-working-ok"等）——将项目文件与最新模板 diff 并应用框架级变更，同时保留项目定制。
allowed-tools: Read, Write, Edit, Bash, Glob, Grep
compatibility: claude, codex, copilot
---

# ai-working-ok — PDCA 记忆闭环（AI for Work）

三层记忆系统 + AI 工作护栏。PDCA 闭环（Plan → Do → Check → Act）在每次工作任务迭代中保持项目 context 准确。支持 Codex Desktop、Claude Cowork、Claude Code 和 GitHub Copilot。

## 安装内容

Skill 激活后，会将一组精心设计的文件复制到目标项目中：

```
<项目根目录>/
├── AGENTS.md                              # 项目工作方法论（AI 首先读取，Codex 自动加载）
├── CLAUDE.md                              # Claude Code/Claude Cowork 自动加载 shim → @AGENTS.md
├── .codex/skills/ai-working-ok/           # Codex skill 定义
│   ├── SKILL.md                           # Codex skill 入口 + PDCA 工作流
│   └── verification.md                    # 任务完成验证清单
└── .github/
    ├── copilot-instructions.md            # 全局行为规则（Copilot 自动加载）
    ├── project-metadata.yml               # 机器可读的项目事实
    └── agent/
        ├── system-prompt.md               # Agent 人格 + PDCA 工作流
        ├── work-standards.md              # 工作规范与输出标准
        ├── workflows.md                   # 场景工作流（7 种知识工作场景）
        ├── prompt-templates.md            # Prompt 模板库
        └── memory/
            ├── project-memory.md          # 🧠 长期记忆（事实、约束、背景）
            ├── decisions-log.md           # 📝 中期记忆（WDR 工作决策记录）
            └── task-history.md            # 📜 短期记忆（近期任务）
```

## 触发条件

判断当前属于哪种模式，然后按对应模式执行。

### 模式 A：安装（新项目首次）

**触发条件：**
- 用户明确要求安装记忆系统（"install ai-working-ok"、"初始化 ai-working-ok"、"设置 AI 工作护栏" 等）
- 用户发送了 ai-working-ok 的 GitHub URL（含仓库地址、release 页面、release 下载链接等）
- 项目中尚不存在 `.github/agent/memory/` 目录

**执行：**
→ 如果用户提供了 GitHub URL，根据 URL 类型选择对应的**快速安装流程**
→ 否则执行下方的**标准安装流程**（步骤一至步骤八）

### 快速安装流程（用户发送 GitHub URL 时）

识别以下 URL 模式并自动执行安装：

#### 模式 1：仓库 URL
```
安装 https://github.com/Mark7766/ai-working-ok
```
→ `git clone --depth 1` 获取整个仓库，使用 `templates/zh/`

#### 模式 2：Release 页面 URL
```
安装 https://github.com/Mark7766/ai-working-ok/releases/tag/v1.0.0
安装 https://github.com/Mark7766/ai-working-ok/releases/latest
```
→ 从 release tag 推断下载 URL，或使用 GitHub API 获取最新 release

#### 模式 3：Release 下载 URL（最直接）
```
安装 https://github.com/Mark7766/ai-working-ok/releases/download/v1.0.0/ai-working-ok-v1.0.0.tar.gz
```
→ 直接下载 release tarball，无需 git

#### 通用执行步骤

1. **获取安装包**：
   - 模式 1：`git clone --depth 1 https://github.com/Mark7766/ai-working-ok.git /tmp/ai-working-ok`
   - 模式 2/3：`curl -sL <release-tarball-url> | tar xz -C /tmp/ai-working-ok`
2. **复制模板**（模式 1 需指定 templates/zh/，模式 2/3 已在包根目录）：
   - 模式 1：`cp -rn /tmp/ai-working-ok/templates/zh/. <项目根目录>/`
   - 模式 2/3：`cp -rn /tmp/ai-working-ok/. <项目根目录>/`
3. **询问项目方向**：
   > "好的，ai-working-ok <版本> 已准备就绪！请一句话告诉我你要做什么项目？例如：'个人自媒体运营，包括内容规划和数据分析'"
4. 获得回答后，执行步骤六（推断并替换占位符）和步骤七（初始化记忆条目）
5. 清理临时文件 `rm -rf /tmp/ai-working-ok`
6. 执行步骤八（反馈安装结果）

> 🎯 用户只需在 Codex Desktop 对话框中粘贴一个链接，即可完成安装。推荐使用 release URL（模式 2/3），版本明确、下载更快。

---

### 模式 B：PDCA Plan（每次工作任务——开始前）

**触发条件：**
- 项目中已存在 `.github/agent/memory/` 目录
- 用户请求任何知识工作（调研、报告、方案、内容、复盘、分析、投标、策划等）

**执行（约 30 秒，在实际工作开始前）：**
1. 读取 `AGENTS.md` — 项目工作方法论
2. 读取 `.github/agent/memory/project-memory.md` — 稳定事实和约束
3. 读取 `.github/agent/memory/decisions-log.md` — 历史工作决策
4. 读取 `.github/agent/memory/task-history.md` — 近期任务 context
5. 内部（或向用户）总结关键约束，确认理解无误
6. **然后继续执行用户的原始任务**（不要停在这里）

> ⚠️ 模式 B 不是用户任务的替代品。它是在任务之前执行的 context 加载。如果同时触发了其他 skill（如 superpowers 的 `writing-plans`），先执行模式 B，再进入那个 skill。

---

### 模式 C：PDCA Act（每次工作任务——完成后）

**触发条件：**
- 工作任务刚刚完成，即将向用户返回最终结果

**执行（不可跳过）：**
1. 更新 `.github/agent/memory/task-history.md` — 记录本次任务摘要
2. 如有方法论/方案决策变更 → 更新 `.github/agent/memory/decisions-log.md`
3. 如有项目基本事实变化（新发现、新约束、状态变更等）→ 更新 `.github/agent/memory/project-memory.md`
4. 在最终输出中包含「记忆更新」小节，列出哪些记忆文件被更新

> ⚠️ 如果 context 限制导致无法直接编辑文件，将需要的更新以文本形式输出，告知用户手动应用。

---

### 模式 D：升级（升级已安装的 ai-working-ok）

**触发条件：**
- 用户说 "upgrade ai-working-ok"、"更新 ai-working-ok"、"升级 ai-working-ok" 等

**执行：**
→ 执行下方的**升级流程**

## 安装流程（仅 Mode A）

> ⚠️ 以下步骤仅在模式 A（首次安装）中执行。模式 B 和模式 C 不使用此流程。

按顺序执行各步骤。不要跳过步骤五到步骤六（定制化）——未填充的 `{{占位符}}` 会让整个安装失去意义。

### 步骤一：定位模板目录

模板位于 `<project-root>/templates/zh/`，其中 `<project-root>` 是 ai-working-ok 仓库的根目录（即包含本 `SKILL.md` 的目录）。复制前先解析为绝对路径。

根据安装方式确定 `<project-root>`：
- 通过 `install.sh --claude-code` 安装时：`~/.claude/skills/ai-working-ok/`
- 直接从 git clone 目录使用时：`/path/to/ai-working-ok/`

### 步骤二：确定目标项目

默认目标是当前工作目录。仅在以下情况向用户确认：
- 当前目录明显不是项目目录（如 `$HOME`、`/tmp`）
- 关键文件已存在且将被覆盖（见步骤三冲突检查）

### 步骤三：冲突检查（非破坏性）

复制前，检查目标项目中是否已存在以下路径：

- `AGENTS.md`
- `CLAUDE.md`
- `.github/copilot-instructions.md`
- `.github/agent/`（目录）

如果**任意一个**存在，停止并向用户报告。提供三个选项：
1. 覆盖（有风险——用户可能有手动修改）
2. 仅复制缺失文件（安全，推荐）
3. 放弃

绝不在未告知的情况下静默覆盖已有文件。

### 步骤四：复制模板到项目

将模板目录的全部内容复制到项目根目录。在 POSIX 系统上：

```bash
cp -rn <project-root>/templates/zh/. <项目根目录>/
```

`-n` = no-clobber，保护用户已有的编辑不被覆盖。

验证目标文件/目录已存在。如有缺失，大声报错。

### 步骤五：询问项目信息

不要让用户手动填写占位符。用一句话提问：

> "请一句话告诉我你要做什么项目？例如：'个人自媒体运营，包括内容规划和数据分析'。"

### 步骤六：推断并替换占位符

根据用户的一句话描述，推断以下信息：

- 项目名称（`{{项目名称}}`）
- 项目类型（`{{项目类型}}`、`{{项目类型简述}}`）
- 工作领域、目标受众、核心方法论
- 主要工作类型、核心工作流程
- 项目约束和设计原则

然后遍历每个已复制文件，将所有 `{{...}}` 占位符替换为推断的值。需要处理的文件：

- `AGENTS.md`
- `.github/copilot-instructions.md`
- `.github/project-metadata.yml`
- `.github/agent/system-prompt.md`
- `.github/agent/workflows.md`
- `.github/agent/work-standards.md`
- `.github/agent/prompt-templates.md`
- `.github/agent/memory/project-memory.md`
- `.github/agent/memory/decisions-log.md`
- `.github/agent/memory/task-history.md`

对于 `{{YYYY-MM-DD}}` 占位符使用今天的日期。

对于不确定的选择，选择更通用的方案，并记录到 `decisions-log.md` 作为 WDR-001。用户可以后续修改。

### 步骤七：初始化记忆条目

占位符替换完成后，在 `task-history.md` 中填充第一条真实记录：

```markdown
### [TASK-001] 安装 ai-working-ok 并初始化项目
- **日期**：<今天>
- **类型**：other
- **摘要**：通过 ai-working-ok skill 安装了三层记忆系统和工作规范。项目方向：<用户的原始描述>。工作方法论和约束根据描述自动推断并应用。
- **产出**：AGENTS.md, .github/agent/* 规范文件和记忆文件
- **注意事项**：首次安装——随着项目推进，请保持记忆文件同步更新。
```

### 步骤八：反馈安装结果

输出以下内容：

1. 已安装和已定制的文件清单
2. 关键推断决策（项目类型、工作方法论、约束），让用户确认
3. 下一步提示："打开 `AGENTS.md` 查看。从现在起，我会在每次任务前读取记忆文件，每次任务后更新 `task-history.md`。"

## 安装后的工作规则

安装完成后，所有后续会话（包括本次）必须遵循 `.github/agent/system-prompt.md` 中定义的 PDCA 循环：

1. **Plan** — 在开展工作前读取 `AGENTS.md` + `.github/agent/memory/*.md`
2. **Do** — 执行工作任务
3. **Check** — 对照 work-standards.md 和 verification.md 验证质量
4. **Act** — 更新 `task-history.md`（始终）、`decisions-log.md`（决策变更时）、`project-memory.md`（事实变更时）

这就是防止"AI 做了任务 X 却丢失了上下文 Y"的机制。

## 与 superpowers 的兼容

当 `superpowers` 和 `ai-working-ok` 同时安装时，**ai-working-ok 负责确保 PDCA 端到端执行**，不依赖 superpowers 的配合。

### 执行路径

```
路径 A（有 superpowers）：
  using-superpowers → brainstorming → writing-plans → executing-plans
                ↑
  brainstorming 步骤一读取 AGENTS.md（探索项目 context）
  ← AGENTS.md 顶部的 PDCA 强制指令是 hook point

路径 B（无 superpowers，纯 ai-working-ok）：
  用户请求 → AI 扫描 skill 触发条件 → 调用 ai-working-ok SKILL.md
  ← SKILL.md 模式 B / 模式 C 是 hook point
```

### 规则 1：在调用任何 superpowers skill 之前

在调用 `brainstorming` / `writing-plans` / `executing-plans` 之前，先执行**模式 B**（读取记忆文件）。这样约束和历史 context 会传递到下游流程中。

### 规则 2：当 writing-plans 生成 plan 时

无论 `writing-plans` 产出了什么，在 plan 的**最后一个任务**之后追加：

```markdown
### Task N+1: 更新项目记忆（PDCA Act — ⚠️ 不可跳过）

- [ ] 在 task-history.md 中记录本次工作摘要
- [ ] 如果本次工作引入了方法论/方案决策 → 在 decisions-log.md 中记录新的 WDR
- [ ] 如果项目事实发生了变化（新发现、新约束、状态变更）→ 更新 project-memory.md
- [ ] 确认所有记忆文件已更新
```

### 规则 3：executing-plans / subagent-driven-development 完成后

执行**模式 C**（Act 阶段）并更新记忆文件。此步骤由 ai-working-ok 自身强制执行，无论安装的是哪个版本的 superpowers。

### 规则 4：AGENTS.md 是路径 A 的 hook

`templates/zh/AGENTS.md` 顶部已嵌入 PDCA 强制指令。当 `brainstorming` 步骤一（探索项目 context）读取 AGENTS.md 时，AI 直接命中 PDCA 要求并执行。这保证了即使 `ai-working-ok` SKILL.md 没有被触发——AGENTS.md 也会生效。

## 升级流程（仅 Mode D）

> ⚠️ 以下步骤仅在模式 D（升级）中执行。

### 步骤一：检测当前版本

读取项目中以下文件的第一行并提取版本标记：
- `AGENTS.md`
- `.github/copilot-instructions.md`
- `.github/agent/system-prompt.md`
- `.github/agent/work-standards.md`
- `.github/agent/workflows.md`
- `.github/agent/prompt-templates.md`

版本标记格式：`<!-- ai-working-ok: vX.Y -->`。

如果文件缺少版本标记，视为 v1.0。

### 步骤二：读取最新模板

读取 `<project-root>/templates/zh/` 中的所有模板文件——这些文件包含 `{{占位符}}`，代表最新的框架结构。

### 步骤三：识别框架变更

将**最新模板结构**与项目中的**已安装文件**进行对比，逐个文件 diff：

策略：
- 以 Markdown 章节（`##` / `###`）为粒度进行 diff
- 识别三种变更类型：
  1. **新增章节**：模板中有，项目中无 → 插入
  2. **删除章节**：模板中已删除，项目中仍存在 → 删除前询问用户
  3. **修改章节**：章节内容变化 → 智能合并

输出变更摘要，向用户报告。

### 步骤四：与用户确认

向用户展示变更清单并询问：
> "以上是计划的升级变更。是否继续？（Y/n）"

⚠️ **绝不自动应用**——升级会修改已有文件，必须经用户确认。

### 步骤五：应用升级

确认后，逐文件应用变更：

**5a. 新增章节：**
- 根据模板中的位置上下文确定插入点
- 将新内容中的 `{{占位符}}` 替换为项目中已填充的值
- 在正确位置插入

**5b. 删除章节：**
- 找到章节的起始和结束位置
- 删除整个章节

**5c. 修改章节：**
- 读取模板中的新章节内容
- 将 `{{占位符}}` 替换为项目的实际值
- 替换项目中的旧章节

**5d. 升级版本标记：**
- 将每个文件首行的版本标记更新为最新版本

### 步骤六：验证

- 确认所有文件的版本标记已更新
- 确认项目特定内容未被覆盖
- 确认没有 `{{占位符}}` 泄漏到项目文件中

### 步骤七：记录升级

追加到 `.github/agent/memory/task-history.md`：

```markdown
### [TASK-00N] 升级 ai-working-ok 到 vX.Y
- **日期**：<今天>
- **类型**：other
- **摘要**：通过 Mode D 自动升级 ai-working-ok 框架文件。变更摘要。
- **注意事项**：<需要检查的合并细节，如有>
```

### 步骤八：报告

```markdown
## ai-working-ok 升级完成

| 项目 | 旧 | 新 |
|------|-----|-----|
| ai-working-ok | vX.Y | vX.Y |

### 变更文件
- ✅ AGENTS.md — <摘要>
- ...

### 保留的项目定制
- 项目名称、方法论、约束不变
- 记忆文件（project-memory.md 等）不变
```

## 非 Claude Code 用户（Codex / Copilot / Claude Cowork）

这些工具不会加载 SKILL.md。用户通过以下方式获得相同的价值：

1. 在 ai-working-ok 仓库根目录运行 `install.sh`，将 `templates/zh/` 复制到项目中。
2. 工具会自动加载对应文件：
   - Codex Desktop 加载 `AGENTS.md` + `.codex/skills/ai-working-ok/SKILL.md`
   - Claude Cowork 加载 `AGENTS.md` + `CLAUDE.md`
   - Copilot 加载 `.github/copilot-instructions.md`
3. 如需初始占位符定制，将 `scripts/customize-prompt.md` 粘贴到工具的对话中触发替换。

## 知识工作场景

ai-working-ok 预定义了 7 种知识工作场景流（详见 workflows.md）：

| 场景 | 典型任务 | 核心产出 |
|------|---------|---------|
| 🔍 调研分析 | 市场调研、竞品分析、行业研究 | 调研报告 |
| 📝 报告撰写 | 工作报告、项目总结 | 结构化文档 |
| 🎯 方案制定 | 运营方案、实施方案 | 可执行方案 |
| ✍️ 内容生产 | 文章、视频脚本、课程 | 内容产出 |
| 🔄 项目复盘 | 回顾、总结、改进 | 复盘报告 |
| 📊 数据分析 | 运营数据、财务分析 | 分析报告 |
| 🏗️ 工程投标 | 技术方案、商务标书 | 投标文件 |

## 参考文件

- `templates/zh/` — 安装文件的唯一模板源
- `scripts/install.sh` — 自动化安装脚本
- `scripts/verify.sh` — 安装验证脚本
- `docs/codex-quickstart.md` — Codex Desktop 用户快速上手
- `docs/claude-cowork-quickstart.md` — Claude Cowork 用户快速上手
- `docs/faq.md` — 常见问题
