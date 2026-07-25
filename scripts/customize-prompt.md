# 定制 ai-working-ok 配置

> 将此消息粘贴到 AI 对话中（Codex Desktop、Claude Cowork、Copilot Chat 等），触发占位符替换。

---

请根据以下项目信息，帮我定制 ai-working-ok 的配置文件。

## 项目描述
（在此填写：一句话描述你的项目是什么。例如：'个人自媒体运营，包括内容规划和数据分析'）

请执行以下操作：

1. 搜索项目中所有包含 `{{` 占位符的文件
2. 根据我的项目描述，推断并替换所有占位符
3. 在 `task-history.md` 中填充第一条记录
4. 更新 `project-memory.md` 中的项目基本信息
5. 在 `decisions-log.md` 中记录初始决策（WDR-001）

请替换这些文件中的占位符：
- AGENTS.md
- .github/copilot-instructions.md
- .github/project-metadata.yml
- .github/agent/system-prompt.md
- .github/agent/workflows.md
- .github/agent/work-standards.md
- .github/agent/prompt-templates.md
- .github/agent/memory/project-memory.md
- .github/agent/memory/decisions-log.md
- .github/agent/memory/task-history.md

完成后请输出：
- 已替换的占位符摘要
- 推断的项目类型、方法论、约束
- 请我确认并修改不合适的地方
