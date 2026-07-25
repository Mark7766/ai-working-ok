<!-- ai-working-ok: v1.0.0 -->
# ai-working-ok — PDCA 记忆闭环（Codex Skill）

> 为项目安装三层记忆系统并强制执行 PDCA 工作流。
> 配合项目根目录的 `AGENTS.md` 使用——Codex 会自动加载 AGENTS.md 中的 PDCA 强制指令。

## 触发条件

当用户执行以下操作时激活本 skill：
- 说"安装 ai-working-ok"、"初始化项目记忆"、"设置 AI 工作护栏"
- 发送 ai-working-ok 的 GitHub URL（仓库地址 / release 页面 / release 下载链接）
- 说"升级 ai-working-ok"、"更新 ai-working-ok"
- 项目已安装 ai-working-ok（`.github/agent/memory/` 存在）且用户进行工作任务

## 一句话快速安装

如果用户发送了 ai-working-ok 的链接，根据 URL 类型处理：

### 模式 1：仓库 URL
```
安装 https://github.com/Mark7766/ai-working-ok
```
→ `git clone --depth 1`，使用 `templates/zh/`

### 模式 2：Release 页面 URL（推荐）
```
安装 https://github.com/Mark7766/ai-working-ok/releases/tag/v1.0.0
安装 https://github.com/Mark7766/ai-working-ok/releases/latest
```
→ 从 release 下载 tarball，版本明确

### 模式 3：Release 下载 URL
```
安装 https://github.com/Mark7766/ai-working-ok/releases/download/v1.0.0/ai-working-ok-v1.0.0.tar.gz
```
→ 直接下载 release tarball

### 通用步骤

1. 获取安装包（clone 或 curl 下载）
2. 复制模板到当前项目根目录
3. 询问用户："好的，ai-working-ok 准备就绪！请一句话告诉我你要做什么项目？"
4. 根据回答替换所有 `{{占位符}}`
5. 初始化 task-history.md
6. 清理临时文件

> 🎯 用户只需在 Codex Desktop 对话框粘贴一个链接：
> `安装 https://github.com/Mark7766/ai-working-ok/releases/latest`

## PDCA 工作流

### Plan（任务前）
在执行任何工作任务之前：
1. 读取 `AGENTS.md` — 项目工作方法论和约束
2. 读取 `.github/agent/memory/project-memory.md` — 项目事实和约束
3. 读取 `.github/agent/memory/decisions-log.md` — 历史工作决策（WDR）
4. 读取 `.github/agent/memory/task-history.md` — 近期任务 context

### Do（执行）
- 按工作流执行任务（调研/报告/方案/内容/复盘/分析/投标）
- 遵循 `.github/agent/work-standards.md` 中的工作规范

### Check（验证）
- 对照 work-standards.md 自检输出质量
- 检查逻辑闭环、数据准确、来源可靠

### Act（任务后，⚠️ 不可跳过）
- 更新 `.github/agent/memory/task-history.md`（始终执行）
- 如有方法论/方案决策变更 → 更新 `.github/agent/memory/decisions-log.md`
- 如有项目事实变化 → 更新 `.github/agent/memory/project-memory.md`

## 安装（首次使用）

如果项目尚无 `.github/agent/memory/` 目录：

1. 定位 ai-working-ok 的 `templates/zh/` 目录
2. 将模板复制到项目根目录
3. 询问用户："请一句话告诉我你要做什么项目？例如：'个人自媒体运营，包括内容规划和数据分析'"
4. 根据描述推断项目结构，替换所有 `{{占位符}}`
5. 初始化 `task-history.md` 第一条记录

## 升级（已安装项目）

如果项目已有 `.github/agent/memory/`：

1. 检测当前安装的 ai-working-ok 版本（读取文件首行版本标记）
2. 对比最新模板与项目文件
3. 识别框架变更（新增/删除/修改的章节）
4. 与用户确认后应用升级
