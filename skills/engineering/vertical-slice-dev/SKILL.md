---
name: vertical-slice-dev
description: Use when implementing a feature and the agent changes too many files in one pass, or when work cannot be verified end-to-end after one iteration. Use when the user asks for incremental delivery, one slice at a time, or step-by-step implementation.
---

# Vertical Slice Development

纵向切片开发：每次只完成一个可端到端验证的功能切片。

## Overview

**核心原则**：每次迭代交付一个能跑通、能演示、能测试的完整切片，而不是水平分层（先写所有 API、再写所有 UI）。

## When to Use

- Agent 一次修改 5+ 个文件
- 改完不能运行、不能测试、不能演示
- 用户说「一步步来」「先做一个能用的」
- 新功能开发（非单点 bugfix）

## When NOT to Use

- 单文件配置修改（.env、tsconfig）
- 单行 bugfix
- 纯文档 / README 修改

## Core Pattern

### BAD（水平切片）

```
1. 写所有 API routes
2. 写所有 UI 组件
3. 写所有测试
→ 第 3 步才发现 API 设计错了
```

### GOOD（纵向切片）

```
切片 1: 用户注册 — API + UI + 测试，能跑通
切片 2: 用户登录 — API + UI + 测试，能跑通
切片 3: 个人资料页 — ...
```

## Steps

### 1. 定义切片

与用户确认**这一个切片**的验收标准：

- 用户能做什么操作？
- 怎么验证成功了？（手动步骤或测试命令）

### 2. 限制改动范围

- 只改这个切片需要的文件
- **禁止**「顺便 refactor」
- **禁止**「顺便把下一个功能也做了」

### 3. 实现

按项目技术栈实现该切片的完整链路（数据 → 逻辑 → UI → 路由）。

### 4. 验证

- 运行测试（若有）
- 或给出手动验证步骤并确认通过

### 5. 提交 / 汇报

简要说明本切片完成了什么，再问是否进入下一切片。

## Slice 大小指南

| 太大 ❌ | 合适 ✅ |
|---------|---------|
| 整个用户系统 | 注册表单 + API + 跳转 |
| 完整支付流程 | Stripe Checkout 按钮能付款 |
| 全部 CRUD | 创建 + 列表展示 |

## Common Mistakes

| 错误 | 修复 |
|------|------|
| 切片内做无关重构 | 重构单独作为一个切片 |
| 没有验收标准就开工 | 先写 1 句「怎样算完成」 |
| 切片做完不验证 | 必须跑测试或手动确认 |
| 用户没说要做 B 功能却提前做了 | 严格只做当前切片 |
