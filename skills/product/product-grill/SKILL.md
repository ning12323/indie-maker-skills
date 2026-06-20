---
name: product-grill
description: Use when starting a new product, feature, or MVP before any code is written. Use when the user has a vague idea, says "just build it", or when the agent is unsure about scope, users, or success criteria.
user-invocable: true
---

# Product Grill

开工前的需求对齐。在写任何代码之前，把想法问清楚。

## Overview

独立开发最常见的失败不是技术，是**没对齐就开工**。本 Skill 通过结构化提问，把模糊想法变成可执行的 MVP 范围。

## When to Use

- 用户说「我想做一个 XXX」但没说清给谁用、解决什么问题
- 准备写第一行代码之前
- Agent 准备直接 scaffold 一个大项目
- 功能范围明显过大（「仿小红书」「全功能 SaaS」）

## When NOT to Use

- 单文件 bugfix
- 用户已经给出完整 PRD / spec
- 纯 refactor，不改变产品行为

## Process

### Step 1: 暂停实现

**不要**创建文件、不要 scaffold、不要写代码。先提问。

### Step 2: 核心五问（逐个问，等用户回答）

1. **谁会用？** — 具体人群，不是「所有人」
2. **他们现在怎么解决这个问题？** — 竞品、手工流程、忍受的痛苦
3. **你的版本比他们好在哪里？** — 一句话差异化
4. **MVP 里必须有哪 1 个功能，没有就不值得发布？** — 只选 1 个
5. **怎么知道做成了？** — 可验证的验收标准（能演示、能测、能收款）

### Step 3: 输出 MVP 摘要

用以下模板总结，请用户确认后再继续：

```markdown
## MVP 摘要

- **用户**：
- **痛点**：
- **差异化**：
- **MVP 唯一核心功能**：
- **验收标准**：
- **明确不做（v1 砍掉）**：
```

### Step 4: 砍范围

如果 MVP 功能超过 3 个，帮用户砍到 3 个以内。引用：

> 「第一个版本的价值是验证，不是完美。」

## Common Mistakes

| 错误 | 修复 |
|------|------|
| 一次问 10 个问题 | 每次只问 1 个，等回答 |
| 用户说「你决定」就随便选 | 给出 2–3 个选项 + 推荐理由，让用户选 |
| 问完直接写代码 | 先输出 MVP 摘要，等用户确认 |
| MVP 包含「用户系统 + 支付 + 管理后台」 | 强制砍到 1 个核心功能 |

## After Grill

用户确认 MVP 摘要后，建议下一步：

1. `/competitor-research` — 竞品调研（可选）
2. `vertical-slice-dev` — 纵向切片开发
3. `indie-saas-stack` — 技术栈确认（新项目时）
