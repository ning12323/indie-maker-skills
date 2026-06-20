---
name: vercel-ship
description: Use when deploying a web app to production, setting up Vercel, connecting a GitHub repo for CI/CD, or when the user says ship, launch, go live, or 上线/部署.
user-invocable: true
---

# Vercel Ship

从本地到线上：Vercel 部署 checklist。

## Overview

独立开发者最常用的上线路径：**GitHub → Vercel 自动部署**。本 Skill 确保不遗漏关键步骤。

## When to Use

- 准备首次部署
- 用户说「上线」「部署」「发布」
- 配置环境变量、自定义域名
- 部署失败需要排查

## When NOT to Use

- 非 Vercel 部署（AWS、自建服务器）— 需另选方案
- 纯静态 HTML 无框架 — 可用 Vercel 但流程更简单

## Pre-Ship Checklist

部署前确认：

- [ ] 代码在 GitHub 上（`main` 分支可构建）
- [ ] `npm run build` 本地通过
- [ ] `.env.local` 未提交（在 `.gitignore` 中）
- [ ] 生产环境变量清单已列出

## Ship Steps

### Step 1: 本地构建验证

```bash
npm run build
```

失败则先修复，不要部署。

### Step 2: 连接 Vercel

**方式 A — Vercel Dashboard（推荐新手）**

1. 登录 [vercel.com](https://vercel.com)
2. Import Git Repository → 选 GitHub repo
3. Framework Preset: Next.js（自动检测）
4. 先 Deploy，再补环境变量

**方式 B — CLI**

```bash
npm i -g vercel
vercel login
vercel
```

### Step 3: 配置环境变量

在 Vercel Dashboard → Project → Settings → Environment Variables：

- 从 `.env.local` 复制所有 key（**不要**复制 `.env.local` 文件本身）
- Production / Preview / Development 按需勾选
- 敏感 key（`STRIPE_SECRET_KEY` 等）只勾 Production

### Step 4: 自定义域名（可选）

Vercel Dashboard → Domains → 添加域名 → 按提示配置 DNS。

国内域名需在域名商添加 CNAME 记录。

### Step 5: 验证上线

- [ ] 生产 URL 可访问
- [ ] 核心功能可用（注册、登录、支付等）
- [ ] 无 console 红色错误
- [ ] HTTPS 正常

### Step 6: 配置自动部署

默认：push 到 `main` → 自动部署 Production。

确认 GitHub 已连接且 webhook 正常。

## Post-Ship

部署成功后建议：

1. 配置 Sentry（生产错误监控）
2. 配置 Vercel Analytics 或 Plausible
3. 运行 `github-readme-star` 更新 README 里的 demo 链接

## Troubleshooting

| 问题 | 排查 |
|------|------|
| Build 失败 | 看 Vercel build log，通常本地 `npm run build` 复现 |
| 环境变量不生效 | 检查是否勾选了 Production，改完后需 Redeploy |
| API 500 | 检查 server-side env 是否在 Vercel 配置了 |
| 页面空白 | 检查 `NEXT_PUBLIC_*` 变量是否配置 |

## Common Mistakes

| 错误 | 修复 |
|------|------|
| 把 `.env.local` 提交到 git | 立即轮换所有 key |
| 部署前没本地 build | 先 `npm run build` |
| 只配了部分 env | 对照 `.env.local` 逐项检查 Vercel |
| 上线后不做 smoke test | 按核心流程手动点一遍 |
