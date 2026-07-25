<!-- ai-working-ok: v1.0.0 -->
# 📝 ai-working-ok — 技术决策日志 (ADR)

> **用途**：记录 ai-working-ok 框架本身的关键技术决策，使决策可追溯、可理解。
> 格式参考 [Architecture Decision Records](https://adr.github.io/)。

---

## ADR 模板

复制以下模板记录新决策：

```markdown
### ADR-{编号}: {标题}

- **日期**：YYYY-MM-DD
- **状态**：✅ 已采纳 / ❌ 已废弃 / 🔄 已替代
- **决策者**：{人员/Agent}

#### 背景
> 为什么需要做这个决策？遇到了什么问题？

#### 方案对比

| 方案 | 优点 | 缺点 |
|------|------|------|
| 方案 A | ... | ... |
| 方案 B | ... | ... |

#### 决策
> 选择了哪个方案？

#### 理由
> 为什么选这个方案？

#### 影响
> 这个决策会影响什么？
```

---

## 决策记录

### ADR-001: 从 ai-coding-ok 派生独立项目

- **日期**：2026-07-26
- **状态**：✅ 已采纳
- **决策者**：Mark

#### 背景
> ai-coding-ok 面向软件开发者，其文件内容高度耦合编程场景（coding-standards.md、Feature/Bug/Refactor 工作流等）。知识工作者的需求不同——他们做调研、写报告、制定方案、生产内容，需要的是"工作护栏"而非"编程护栏"。直接复用 ai-coding-ok 会导致概念不匹配。

#### 方案对比

| 方案 | 优点 | 缺点 |
|------|------|------|
| 方案 A：在 ai-coding-ok 中新增 work 模式 | 代码复用，维护成本低 | 概念耦合，用户困惑（"为什么编码规范出现在我的调研项目中？"），模板膨胀 |
| 方案 B：从 ai-coding-ok 派生独立项目 ai-working-ok | 概念清晰，可以自由重构术语和结构；两个项目各自聚焦 | 需要独立维护两个项目 |

#### 决策
> 选择 **方案 B**——创建独立的 ai-working-ok 项目。

#### 理由
> ai-working-ok 的核心理念是"把工作当成代码来管理"，这是一个独立的价值主张。虽然参考 ai-coding-ok 的三层记忆 + PDCA 架构，但文件内容、术语、场景流都需要大幅改造。独立项目允许：
> 1. 将 `coding-standards.md` 重构为 `work-standards.md`
> 2. 将 Feature/Bug/Refactor 工作流替换为调研/报告/方案/内容/复盘等工作流
> 3. 将"技术决策 (ADR)"概念泛化为"工作决策 (WDR)"
> 4. 聚焦 Codex Desktop 和 Claude Cowork 平台

#### 影响
> - 创建独立仓库 ai-working-ok
> - 与 ai-coding-ok 共享底层设计哲学，但不共享代码
> - 未来两个项目可能互相引用或合并

---

### ADR-002: 平台优先级 — Codex Desktop 优先

- **日期**：2026-07-26
- **状态**：✅ 已采纳
- **决策者**：Mark

#### 背景
> 知识工作者主要使用 Codex Desktop 和 Claude Cowork 两个平台。需要确定哪个平台优先支持，以优化文件结构和 Skill 定义。

#### 方案对比

| 方案 | 优点 | 缺点 |
|------|------|------|
| Codex Desktop 优先 | 知识工作者用户量大；原生支持 AGENTS.md 自动加载；有 Skill 机制 | AI for work 的生态较新 |
| Claude Cowork 优先 | 强大的协作能力 | 用户群体偏向开发 |

#### 决策
> Codex Desktop 作为首要支持平台，Claude Cowork 作为第二平台。

#### 理由
> Codex Desktop 的知识工作者用户群体更大，且 AGENTS.md 自动加载机制与 ai-working-ok 的设计天然契合。Claude Cowork 通过 CLAUDE.md shim 兼容。

#### 影响
> - `.codex/skills/ai-working-ok/` 目录优先建立
> - AGENTS.md 作为核心入口文件
> - 文档编写 Codex 优先

---

### ADR-003: 工作场景流设计 — 7 种标准场景

- **日期**：2026-07-26
- **状态**：✅ 已采纳
- **决策者**：Mark

#### 背景
> 知识工作涵盖的场景非常广，需要定义一组标准工作流来覆盖主要需求，同时保持可扩展性。

#### 方案对比

| 方案 | 优点 | 缺点 |
|------|------|------|
| 3 场景（调研/撰写/复盘） | 简洁 | 覆盖不足，方案制定、数据分析等场景无法直接套用 |
| 7 场景（调研/报告/方案/内容/复盘/分析/投标） | 覆盖面广，每个场景有清晰的产出定义 | 文件较长 |
| 10+ 场景 | 极致细分 | 学习成本高，维护负担重 |

#### 决策
> 选择 7 种标准工作场景。

#### 理由
> 7 种场景能在通用性和简洁性之间取得平衡。用户可以根据实际需要选择相近的场景流，并自行调整。场景流的 Step 结构保证了即使场景不完全匹配，PDCA 方法论仍然适用。

#### 影响
> - workflows.md 定义 7 种场景的 Step-by-Step 流程
> - 每种场景对应 prompt-templates.md 中的一个 Prompt 模板
> - 用户可根据需要组合或自定义场景

---

### ADR-004: Release 分发机制 — tar.gz + GitHub Releases

- **日期**：2026-07-26
- **状态**：✅ 已采纳
- **决策者**：Mark

#### 背景
> 用户需要一句话安装 ai-working-ok。原先只支持 `git clone` 方式，要求用户环境有 git，且下载整个仓库（含文档、脚本等非安装内容）。需要更轻量的分发方式。

#### 方案对比

| 方案 | 优点 | 缺点 |
|------|------|------|
| 仅 git clone | 实现简单，始终最新 | 依赖 git；下载整个仓库，体积大 |
| tar.gz release 包 | 轻量（仅 templates/zh/），无 git 依赖；版本固定可追溯 | 需要构建和发布流程 |
| npm / pip 包 | 生态成熟，版本管理完善 | 过度设计——对 Markdown 项目引入包管理器是重量级依赖 |

#### 决策
> 选择 **tar.gz release 包**，通过 GitHub Releases 分发。同时保留 git clone 方式作为备选。

#### 理由
> 1. 零依赖——tar.gz 是所有平台的通用格式，curl + tar 即可安装
> 2. 轻量——仅打包 `templates/zh/`（~30 个 Markdown 文件），体积 < 50KB
> 3. 版本固定——每个 release 对应一个不可变的 tar.gz，用户可锁定版本
> 4. 自动发布——GitHub Actions 在推送 tag 时自动构建和发布
> 5. 与 git clone 互补——开发者和 CI 场景仍可用 git clone

#### 影响
> - 新增 `scripts/release.sh` 打包脚本
> - 新增 `.github/workflows/release.yml` 自动发布
> - SKILL.md 安装流程支持 3 种 URL 模式
> - 推荐用户使用 `/releases/latest` URL 安装
> - 首次发版需手动推送 tag：`git tag v1.0.0 && git push origin v1.0.0`
