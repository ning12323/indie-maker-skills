---
name: setup-indie-skills
description: Use when first installing indie-maker-skills, configuring the skill collection for Cursor or Claude Code, or when the user runs /setup-indie-skills after install.
user-invocable: true
---

# Setup Indie Skills

首次安装 indie-maker-skills 后的配置向导。

## Overview

安装脚本复制 Skills 到 `~/.cursor/skills/`（或 Claude Code / Codex 对应目录）后，运行本 Skill 完成个性化配置。

## When to Use

- 用户刚运行 `install.ps1` 或 `install.sh`
- 用户说「帮我配置 skills」「setup」
- 首次使用本 repo 的 Skills

## Setup Flow

### Step 1: 确认安装

检查 Skills 是否已在对应目录：

```
Cursor:        ~/.cursor/skills/          (Windows: C:\Users\<user>\.cursor\skills\)
Claude Code:   ~/.claude/skills/
Codex / 跨工具: ~/.agents/skills/         (旧版 Codex 可能仍用 ~/.codex/skills/)
```

应能看到以 `product-`、`engineering-`、`ship-`、`setup-` 前缀的 skill 目录。

若缺失，提示用户先运行：

```powershell
# Windows (PowerShell)
.\install.ps1              # Cursor
.\install.ps1 -Target all  # Cursor + Claude Code + Codex (~/.agents/skills)

# macOS/Linux
./install.sh
./install.sh --all
```

### Step 2: 问用户 3 个问题

1. **主要做什么类型的产品？**
   - A) SaaS / Web 应用
   - B) 开源工具 / Skills 库
   - C) 内容 / 媒体产品
   - D) 还在探索

2. **技术栈是否已确定？**
   - 是 → 记录栈（Next.js / 其他）
   - 否 → 推荐运行 `indie-saas-stack` skill

3. **是否已安装 research30days-cn？**
   - 是 → `competitor-research` 可调用它
   - 否 → 用 WebSearch 替代，或建议单独安装

### Step 3: 创建项目上下文文件（可选）

若用户有正在做的项目，在项目根目录创建 `INDIE.md`：

```markdown
# Indie Project Context

- **产品**：
- **用户**：
- **MVP 核心功能**：
- **技术栈**：
- **部署**：Vercel / 其他
- **收款**：Stripe / 未接入
- **当前阶段**：想法 / 开发中 / 已上线

## 工作流偏好
- 开工前：/product-grill
- 开发：vertical-slice-dev
- 上线：/vercel-ship
```

### Step 4: 推荐首次工作流

根据用户回答，给出推荐路径：

**新项目：**
```
/product-grill → /competitor-research → indie-saas-stack → vertical-slice-dev → /vercel-ship → /github-readme-star
```

**已有项目要上线：**
```
/vercel-ship → /github-readme-star
```

**要做开源涨星：**
```
/github-readme-star → /competitor-research（看同类 repo 怎么写 README）
```

### Step 5: 完成

告知用户：

- 所有 User-invoked skills 用 `/命令` 调用（Cursor / Claude Code，如 `/product-grill`）
- Codex CLI 用 `$命令` 调用（如 `$product-grill`）
- Model-invoked skills 会在匹配场景时自动加载
- 问题反馈：GitHub Issues

## Common Mistakes

| 错误 | 修复 |
|------|------|
| 没运行 install 就跑 setup | 先 install |
| 一次配置所有项目 | INDIE.md 按项目单独建 |
| 跳过 product-grill 直接写代码 | 新项目必须先 grill |
