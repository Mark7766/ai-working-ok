<!-- ai-working-ok: v1.0.0 -->
# 🚀 Codex Desktop 快速上手

> 5 分钟在 Codex Desktop 中用上 ai-working-ok 三层记忆系统。

---

## 前提条件

- 安装了 [Codex Desktop](https://codex.openai.com/)
- 有一个工作项目目录（或准备新建一个）

---

## 步骤 1：安装 ai-working-ok

在 Codex Desktop 中打开你的工作项目目录，然后对 AI 说：

> "install ai-working-ok"

或者手动执行：

```bash
git clone https://github.com/Mark7766/ai-working-ok.git /tmp/ai-working-ok
cp -r /tmp/ai-working-ok/templates/zh/. /path/to/your/project/
```

---

## 步骤 2：AI 自动问你的项目

AI 会问你：

> "请一句话告诉我你要做什么项目？"

例如：
- "个人自媒体运营，包括内容规划和数据分析"
- "Q3 竞品调研项目"
- "2026 年秋季课程教案设计"
- "XX 项目投标文件准备"

---

## 步骤 3：AI 自动定制

AI 会根据你的描述自动：
- 推断项目类型和工作方法
- 替换所有配置模板中的占位符
- 初始化第一条任务记录

---

## 步骤 4：开始工作

定制完成后，你就可以开始工作了。每次新任务，Codex 会自动加载 `AGENTS.md`，AI 会：

1. 先读记忆文件（project-memory / decisions-log / task-history）
2. 执行任务
3. 检查输出质量
4. 更新记忆文件

**你再也不用每次新对话都解释一遍项目背景了。**

---

## AGENTS.md 是什么？

`AGENTS.md` 是 Codex Desktop 的**自动加载文件**——Codex 在启动对话时会自动读取它。ai-working-ok 的 `AGENTS.md` 包含：

- PDCA 强制指令（AI 必须在任务前后执行 Plan 和 Act）
- 项目概述和工作方法论
- 关键约束和约定

所以即使 AI"忘记"调用 skill，`AGENTS.md` 也能保证基本的 PDCA 闭环。

---

## 推荐的项目目录结构

```
你的项目/
├── AGENTS.md                  # ← Codex 自动加载
├── README.md                  # 项目说明
├── research/                  # 调研材料
├── reports/                   # 报告产出
├── plans/                     # 方案文件
├── content/                   # 内容产出
├── data/                      # 数据文件
├── references/                # 参考资料
├── archive/                   # 归档
└── .github/agent/memory/     # ← AI 记忆（自动维护）
```

---

## 快速测试

试一下，对 AI 说：

> "帮我回顾一下这个项目最近做了什么？"

如果安装成功，AI 会读取 `task-history.md` 并告诉你最近的任务记录。

---

## 常见问题

**Q: 我的项目文件在哪里可以看到？**
在 Codex Desktop 的文件面板中可以看到所有文件，包括 `.github/agent/memory/` 目录。

**Q: 记忆文件可以手动编辑吗？**
可以。`project-memory.md` 特别适合手动补充项目背景和约束。

**Q: 如何升级 ai-working-ok？**
对 AI 说："upgrade ai-working-ok"

---

## 下一步

- 阅读 [AGENTS.md](../AGENTS.md) 了解完整的工作方法论
- 阅读 [workflows.md](../.github/agent/workflows.md) 了解 7 种工作场景流
- 阅读 [work-standards.md](../.github/agent/work-standards.md) 了解输出质量标准
