<!-- ai-working-ok: v1.0.0 -->
# 🔗 ai-working-ok + Superpowers 组合配方

> 同时使用 superpowers（brainstorming + writing-plans + executing-plans）和 ai-working-ok 时的最佳实践。

---

## 为什么组合使用？

- **Superpowers** 提供卓越的思考方法：brainstorming（发散思维）、writing-plans（结构化计划）、executing-plans（逐步执行）
- **ai-working-ok** 提供 PDCA 护栏：记忆读取、质量检查、经验沉淀

两者互补：Superpowers 管"怎么做"，ai-working-ok 管"别忘了什么"。

---

## 组合工作流

```
用户请求工作任务
      │
      ▼
ai-working-ok Plan 阶段 ← 读取三层记忆
      │
      ▼
superpowers brainstorming ← 带着 context 发散思考
      │
      ▼
superpowers writing-plans ← 带着 context 写计划
      │
      ▼
ai-working-ok 追加 Act 任务 ← plan 最后注入记忆更新步骤
      │
      ▼
superpowers executing-plans ← 执行（含记忆更新）
      │
      ▼
ai-working-ok Act 阶段 ← 更新记忆文件
```

---

## 关键锚点

### 锚点 1：brainstorming 前

ai-working-ok 确保在 brainstorming 开始前，AI 已经读取了项目记忆（project-memory、decisions-log、task-history）。这样 brainstorming 不会脱离项目实际。

### 锚点 2：plan 的最后一个任务

writing-plans 产出的 plan 中，ai-working-ok 会在最后追加一个"更新项目记忆"的任务。这个任务不是可选的——它确保了 PDCA 闭环。

### 锚点 3：execution 完成后

所有任务执行完成后，ai-working-ok 强制执行 Act 阶段，更新所有记忆文件。

---

## 对用户来说意味着什么？

你不需要关心 ai-working-ok 和 superpowers 如何配合——只要你的项目安装了 ai-working-ok，AI 就会自动：

1. 在思考前读记忆
2. 在计划中加记忆更新
3. 在执行后更新记忆

**你只需要像平常一样用 Superpowers 工作，ai-working-ok 在幕后确保一切有始有终。**

---

## 安装

如果还没有安装：

```bash
# 安装 ai-working-ok
在项目中对 AI 说："install ai-working-ok"

# 确保 superpowers 已安装（通常已默认安装）
```

---

## 示例：用组合工作流做一个调研

用户说：
> "我要做一个小红书职场成长赛道的竞品分析，帮我想想怎么切入。"

AI 的执行路径：
1. **ai-working-ok Plan**：读取记忆文件 → 知道这是一个"自媒体运营"项目，之前做过内容策略分析
2. **Superpowers brainstorming**：带着项目 context 发散思考竞品分析的维度、方法、角度
3. **Superpowers writing-plans**：生成结构化的竞品分析计划
4. **ai-working-ok 注入**：在计划末尾追加"更新项目记忆"任务
5. **Superpowers executing-plans**：逐步执行计划
6. **ai-working-ok Act**：记录本次任务，如有方法论选择则记录 WDR
