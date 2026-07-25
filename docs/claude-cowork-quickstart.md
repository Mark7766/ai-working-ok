<!-- ai-working-ok: v1.0.0 -->
# 🤝 Claude Cowork 快速上手

> 5 分钟在 Claude Cowork 中用上 ai-working-ok 三层记忆系统。

---

## 前提条件

- 有 Claude Cowork 访问权限
- 有一个工作项目目录

---

## 步骤 1：安装 ai-working-ok

在 Claude Cowork 中打开你的工作项目，对 Claude 说：

> "install ai-working-ok"

Claude 会通过 Skill 机制自动执行安装流程。

或者克隆仓库后手动复制模板：

```bash
git clone https://github.com/Mark7766/ai-working-ok.git /tmp/ai-working-ok
cp -r /tmp/ai-working-ok/templates/zh/. /path/to/your/project/
```

---

## 步骤 2：项目定制

Claude 会问你项目方向，然后自动定制所有配置。回答即可。

---

## 步骤 3：Claude Cowork 的特殊之处

Claude Cowork 会通过项目中的 `CLAUDE.md` 自动加载项目指令。`CLAUDE.md` 是一个 shim 文件，指向 `AGENTS.md`：

```markdown
# ⛔ STOP — 在处理任何工作任务前，先执行 PDCA Plan 阶段
@AGENTS.md
```

这确保了 Claude 在 Cowork 中也能执行 PDCA 闭环。

---

## 步骤 4：在 Cowork 中协作

Claude Cowork 的优势在于多人协作。当团队成员在 Cowork 中工作时：

- Claude 读取共享的项目记忆文件
- 每个人的工作都被记录在 task-history.md 中
- 团队决策被记录在 decisions-log.md 中
- **所有人共享同一个 AI 记忆**

这解决了团队协作中"每个人都要重新向 AI 解释一遍项目"的问题。

---

## Claude Cowork vs Codex Desktop

| 特性 | Codex Desktop | Claude Cowork |
|------|-------------|--------------|
| 入口 | AGENTS.md 自动加载 | CLAUDE.md + AGENTS.md |
| Skill 机制 | .codex/skills/ | Skill 工具 |
| 协作 | 个人使用为主 | 多人协作为主 |
| 推荐场景 | 个人知识工作 | 团队项目协作 |

---

## 常见问题

**Q: Claude Cowork 和 Claude Code 有什么区别？**
Claude Cowork 是面向团队协作的产品，Claude Code 是面向开发者的 CLI 工具。ai-working-ok 对两者都支持。

**Q: 如何在 Cowork 中查看记忆文件？**
在项目文件面板中可以看到 `.github/agent/memory/` 下的所有文件。

**Q: 团队多人使用，记忆文件会冲突吗？**
建议将记忆文件纳入 Git 版本管理，或通过 Cowork 的文件同步机制共享。

---

## 下一步

- 阅读 [AGENTS.md](../AGENTS.md) 了解完整的工作方法论
- 阅读 [与 Superpowers 组合使用](superpowers-combo.md)
