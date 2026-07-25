<!-- ai-working-ok: v1.0.0 -->
# 📜 ai-working-ok — 任务历史

> **用途**：记录 ai-working-ok 框架本身的近期任务摘要，为 AI Agent 提供短期上下文记忆。
> 保留最近 30 条任务记录，超出后归档。

---

## 记录格式

```markdown
### [TASK-{编号}] {任务标题}
- **日期**：YYYY-MM-DD
- **类型**：feat / fix / refactor / docs / chore
- **摘要**：一句话说明做了什么
- **变更文件**：列出核心变更文件
- **关联 Issue**：#xxx（如有）
- **注意事项**：后续需要注意的事项（如有）
```

---

## 任务记录

### [TASK-001] 创建 ai-working-ok 项目框架

- **日期**：2026-07-26
- **类型**：feat
- **摘要**：从 ai-coding-ok 设计哲学出发，创建面向知识工作者的 AI 工作护栏框架。包含三层记忆系统（project-memory + decisions-log + task-history）、PDCA 工作流、7 种工作场景流、Codex Skill 定义和安装模板。
- **变更文件**：AGENTS.md, SKILL.md, CLAUDE.md, .github/agent/*, .codex/skills/ai-working-ok/*, templates/zh/*, docs/*
- **注意事项**：
  - 首次创建——随着框架演进，请保持记忆文件同步更新
  - templates/zh/ 中的占位符需要在安装时由 AI Agent 自动填充
  - 后续需要补充 install.sh、verify.sh 自动化脚本
  - 文档（README.md、快速上手）待完善

### [TASK-003] 首次发版 v1.0.0

- **日期**：2026-07-26
- **类型**：chore
- **摘要**：创建并推送 v1.0.0 tag，触发 GitHub Actions 自动构建 release 安装包。验证 release.sh 打包流程正常（16KB tar.gz，含 templates/zh/ 全部内容）。
- **变更文件**：.gitignore（新增 dist/ 忽略规则）
- **注意事项**：
  - v1.0.0 tag 已推送至 GitHub
  - Release 安装包 URL：`https://github.com/Mark7766/ai-working-ok/releases/download/v1.0.0/ai-working-ok-v1.0.0.tar.gz`
  - 用户安装：`安装 https://github.com/Mark7766/ai-working-ok/releases/tag/v1.0.0`

### [TASK-002] 增加 release 发布机制

- **日期**：2026-07-26
- **类型**：feat
- **摘要**：新增 release 打包脚本和 GitHub Actions 自动发布流程，支持用户通过 release URL 一句话安装。SKILL.md 快速安装流程支持 3 种 URL 模式（仓库地址 / release 页面 / release 下载链接）。
- **变更文件**：scripts/release.sh, .github/workflows/release.yml, SKILL.md, .codex/skills/ai-working-ok/SKILL.md (×2), templates/zh/.codex/skills/ai-working-ok/SKILL.md, README.md
- **注意事项**：
  - 首次发版需手动推送 tag：`git tag v1.0.0 && git push origin v1.0.0`
  - 之后每次推送 tag 会自动触发 GitHub Actions 构建 release
  - Release 包仅包含 templates/zh/ 内容，不含 .claude/ 目录
