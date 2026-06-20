---
name: indie-saas-stack
description: Use when choosing a tech stack for a new indie SaaS or web product, or when the user asks about Next.js vs alternatives, database, auth, hosting, or payment setup for a solo developer project.
---

# Indie SaaS Stack

一个人做 SaaS 的默认技术栈与选型原则。

## Overview

**默认推荐栈**（2026 年独立开发者验证过的组合）：

| 层级 | 选择 | 原因 |
|------|------|------|
| 框架 | Next.js (App Router) | 全栈一体、Vercel 原生、生态最大 |
| 语言 | TypeScript | 类型安全，Agent 写代码更稳 |
| 数据库 | Supabase (PostgreSQL) | 托管 DB + Auth + 免费额度 |
| 部署 | Vercel | 零运维、自动 CI/CD |
| 支付 | Stripe | 全球收款、API 清晰 |
| 邮件 | Resend | 开发者友好 |
| 存储 | Cloudflare R2 或 Supabase Storage | 便宜、S3 兼容 |
| 监控 | Sentry + Vercel Analytics | 错误追踪 + 性能 |
| 分析 | Plausible 或 Vercel Analytics | 隐私友好、轻量 |

## When to Use

- 新项目技术选型
- 用户在 React / Vue / 后端框架之间纠结
- 需要推荐数据库、部署、支付方案

## When NOT to Use

- 已有明确技术栈的项目（遵循项目现有栈）
- 非 Web 产品（移动端原生、桌面端）
- 企业级高并发场景（需要专门架构评审）

## Decision Rules

### 选 Next.js 当：

- Web SaaS / 落地页 + 应用
- 需要 SEO
- 一个人维护前后端

### 不选 Next.js 当：

- 纯 API 服务 → 考虑 Hono / Fastify
- 实时性极强（游戏、交易）→ 专门架构
- 团队只会 Vue → 用 Nuxt，别强推 React

### 选 Supabase 当：

- 需要 Auth + DB + 快速启动
- 数据量在免费额度内（500MB DB）

### 选 Stripe 当：

- 面向全球用户收款
- 订阅或一次性付款

**国内用户为主**：Stripe 仍可用（海外收款），国内支付需额外接入（微信支付等），v1 建议只做 Stripe。

## New Project Scaffold

推荐初始化命令：

```bash
npx create-next-app@latest my-app --typescript --tailwind --eslint --app --src-dir
```

然后按需添加：

```bash
npm install @supabase/supabase-js
# Stripe、Resend 等在需要时安装，不要第一天全装
```

## Environment Variables Template

```env
# .env.local（不要提交到 git）
NEXT_PUBLIC_SUPABASE_URL=
NEXT_PUBLIC_SUPABASE_ANON_KEY=
SUPABASE_SERVICE_ROLE_KEY=

STRIPE_SECRET_KEY=
STRIPE_WEBHOOK_SECRET=
NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY=

RESEND_API_KEY=
```

## Principles

1. **用托管服务** — 不要自己运维数据库、服务器
2. **从免费层开始** — 有收入再升级
3. **第一天就加监控** — Sentry 从第一行代码开始
4. **不要过度工程** — v1 不需要 K8s、微服务、Redis（除非确实需要）

## Common Mistakes

| 错误 | 修复 |
|------|------|
| 第一天搭 Docker + K8s | Vercel + Supabase 够用 |
| 同时学 5 个新框架 | 用你最熟的 |
| 自建 Auth | 用 Supabase Auth 或 NextAuth |
| 所有 env 变量第一天配齐 | 按切片需要逐步添加 |
