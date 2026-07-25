<!-- ai-working-ok: v1.0.0 -->
# AGENTS.md — {{项目名称}}

## 🇨🇳 语言要求

> **请始终用中文回复。所有回复默认使用中文。**
> 即使用户用英文提问，也请尽量用中文回复，除非用户明确要求使用英文。

---

## ⚠️ AI Agent 必读规范（每次任务必须执行）

本项目使用 [ai-working-ok](https://github.com/Mark7766/ai-working-ok) 三层记忆系统。**在执行任何任务之前，必须完成以下步骤：**

### Plan 阶段（强制，任务开始前）
1. 读取 `AGENTS.md` — 本文件，项目工作方法论速查
2. 读取 `.github/agent/system-prompt.md` — Agent 人格、角色切换、行为边界
3. 读取 `.github/agent/workflows.md` — 场景工作流（调研/报告/方案/内容/复盘/分析/投标）
4. 读取 `.github/agent/work-standards.md` — 工作规范与输出标准
5. 读取 `.github/agent/memory/project-memory.md` — 项目事实和约束
6. 读取 `.github/agent/memory/decisions-log.md` — 历史工作决策
7. 读取 `.github/agent/memory/task-history.md` — 近期任务上下文

### Act 阶段（强制，任务结束后）
1. 更新 `.github/agent/memory/task-history.md` — 记录本次任务摘要
2. 如有方法论/方案决策变化 → 更新 `.github/agent/memory/decisions-log.md`
3. 如有项目事实变化（新发现、新约束、状态变更）→ 更新 `.github/agent/memory/project-memory.md`
4. 如 AGENTS.md / system-prompt.md / workflows.md / work-standards.md 有事实性过时内容 → 同步更新对应文件

> ⛔ 以上步骤不可跳过。若在使用 superpowers brainstorming / writing-plans，
> 在调用这些 skill **之前**先完成 Plan 阶段，**结束后**完成 Act 阶段。

---

## 项目概述

{{项目名称}} 是一个 **{{项目类型简述}}**。{{一句话描述核心目标和价值}}。

## 工作方法论

```
知识工作者发起任务
      │
      ▼
AI Agent 被激活（Codex/Claude Cowork）
      │
      ├── Plan: 读取记忆文件，理解上下文，制定计划
      ├── Do:   执行工作任务（{{主要工作类型举例}}）
      ├── Check: 验证输出质量（对照 work-standards.md）
      └── Act:   更新记忆文件，沉淀经验
```

- **`{{核心工作目录A}}`** — {{目录A说明}}
- **`{{核心工作目录B}}`** — {{目录B说明}}

## 常用命令

```bash
# 查看项目文件结构
find . -type f -not -path './.git/*' | sort

# 查看近期任务
cat .github/agent/memory/task-history.md

# 搜索项目记忆
grep -r "关键词" .github/agent/memory/
```

## 约定与模式

- **{{约定1}}** — {{约定1说明}}
- **{{约定2}}** — {{约定2说明}}
- **{{约定3}}** — {{约定3说明}}

## 重要约束

- **{{约束1}}** — {{约束1说明}}
- **{{约束2}}** — {{约束2说明}}
- **{{约束3}}** — {{约束3说明}}
