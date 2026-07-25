<!-- ai-working-ok: v1.0.0 -->
# ❓ 常见问题

---

## 基础问题

### Q: ai-working-ok 是什么？
一个 AI 工作护栏框架。在你的工作项目中安装三层记忆系统（project-memory + decisions-log + task-history）和 PDCA 工作流，确保 AI Agent 在每次任务前后读取和更新记忆——防止上下文丢失。

### Q: 和 ai-coding-ok 有什么区别？
ai-coding-ok 面向软件开发者（编码/Bug/重构），ai-working-ok 面向知识工作者（调研/报告/方案/内容/复盘）。两者共享三层记忆 + PDCA 的设计哲学，但文件内容和术语完全不同。

### Q: 我需要会编程吗？
不需要。ai-working-ok 的核心是 Markdown 文件，你不需要写任何代码。安装过程由 AI Agent 自动完成。

### Q: 支持哪些 AI 工具？
- **Codex Desktop**（主要支持）：AGENTS.md 自动加载 + Codex Skill
- **Claude Cowork**（主要支持）：CLAUDE.md + AGENTS.md
- **Claude Code**：SKILL.md Skill 机制
- **GitHub Copilot**：copilot-instructions.md 自动加载

### Q: 我用的不是 Codex 也不是 Claude Cowork，能用吗？
只要你的 AI 工具能读取项目中的 Markdown 文件，就能受益于记忆系统。至少，你可以手动让 AI 读取 `.github/agent/memory/` 中的文件来获取项目上下文。

---

## 安装与配置

### Q: 安装会覆盖我已有的文件吗？
不会。安装前会检查冲突，如果 `AGENTS.md` 等文件已存在，会提供三个选项：覆盖、仅补充缺失、放弃。不会静默覆盖。

### Q: 安装后可以修改那些文件吗？
可以。`project-memory.md`、`decisions-log.md` 特别适合手动编辑。`AGENTS.md` 和 agent 配置文件建议适度修改，修改后版本升级时可能会产生合并冲突（就像代码一样）。

### Q: 如何升级到新版本？
对 AI 说："upgrade ai-working-ok"。AI 会自动检测版本、对比变更、请求确认后应用升级。项目定制内容会被保留。

### Q: 可以只安装部分文件吗？
可以。安装时选择"仅复制缺失文件"即可。或者手动只复制需要的文件。

### Q: 项目初始化后，AI 给我的推断不准怎么办？
直接修改对应文件即可。安装时的推断是一个起点，你随时可以优化。特别是 `AGENTS.md` 和 `project-memory.md`，建议你手动补充更多项目细节。

---

## 使用问题

### Q: AI 真的会每次都读记忆文件吗？
AGENTS.md 顶部的 PDCA 强制指令是 AI 对话的第一道指令。Codex Desktop 会自动加载 AGENTS.md。即使 AI "忘记"，AGENTS.md 中的 `⛔ 以上步骤不可跳过` 也会提醒它。

### Q: 任务太简单，也要执行 Act 吗？
纯问答、概念解释等零产出任务可以跳过 Act。但如果在输出中包含「记忆更新」小节并写明"跳过（原因：纯问答）"，会更好——这表明你意识到了 Act 阶段。

### Q: task-history.md 会不会变得很长？
保留最近 30 条记录，超出后可归档到 `archive/` 目录。

### Q: 多人协作时记忆文件怎么共享？
建议将 `.github/agent/memory/` 纳入 Git 版本管理，团队成员就能共享项目记忆。或者在 Cowork 中通过文件同步共享。

### Q: 我可以添加自己的工作场景流吗？
可以。编辑 `workflows.md`，按现有场景的格式添加新场景。也建议在 `prompt-templates.md` 中补充对应的 Prompt 模板。

### Q: 记忆文件中的信息会被泄露给 AI 平台吗？
记忆文件保存在你的本地项目中。AI 平台能看到对话中发送的内容——即当 AI 读取记忆文件时，文件内容会作为上下文发送给 AI 平台。不要在记忆文件中存储密码、密钥等敏感信息。

---

## 与其他工具的关系

### Q: 和 Superpowers 会冲突吗？
不会。ai-working-ok 和 superpowers 是互补的——superpowers 管"怎么做"，ai-working-ok 管"别忘了什么"。详见 [Superpowers 组合配方](superpowers-combo.md)。

### Q: 和 Notion/Obsidian/Logseq 等笔记工具有什么区别？
这些是个人笔记工具，ai-working-ok 是 AI Agent 的记忆系统。你可以同时使用：笔记工具用于个人知识管理，ai-working-ok 用于让 AI 记住项目上下文。它们互不冲突。

### Q: 我同时在用 ai-coding-ok，两者会有冲突吗？
不会。但建议不要在同一个项目目录中同时安装两者——选一个更适合你工作性质的即可。如果你的工作包含编程和知识工作的混合，可以考虑在两个子目录中分别安装。

---

## 故障排除

### Q: AI 没有执行 PDCA，直接开始工作了？
在对话开头明确提醒："请先执行 AGENTS.md 中的 Plan 阶段"。或者检查 AGENTS.md 是否在项目根目录。

### Q: 占位符没有被替换？
安装过程中可能跳过了定制步骤。手动在项目中搜索 `{{` 看是否有残留的占位符，然后手动替换或让 AI 帮替换。

### Q: 版本标记不一致？
不同文件的版本标记可能因为部分升级而不同。运行 `grep -r "ai-working-ok:" .` 查看所有文件的版本标记。如需修复，执行一次完整升级。

---

## 还有问题？

- 查看 [AGENTS.md](../AGENTS.md) 了解完整方法论
- 查看 [Codex 快速上手](codex-quickstart.md) 或 [Claude Cowork 快速上手](claude-cowork-quickstart.md)
- 提交 [GitHub Issue](https://github.com/Mark7766/ai-working-ok/issues)
