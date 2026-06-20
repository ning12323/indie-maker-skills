# indie-maker-skills

> Agent Skills for solo indie makers — from idea to ship, in Cursor, Claude Code, and Codex.

**中文独立开发者在 Cursor 里真正在用的 Skills：想法验证 → 开发 → 部署 → 推广。**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

[English](#english) · [中文](#中文)

---

## English

### 30-second install

**Windows (PowerShell):**

```powershell
cd F:\cursor\indie-maker-skills
.\install.ps1
```

**macOS / Linux:**

```bash
git clone git@github.com:ning12323/indie-maker-skills.git
cd indie-maker-skills
./install.sh
```

**Cross-platform (Node.js):**

```bash
npm run verify          # check installer naming (dry-run)
node bin/install.js --cursor
```

Then in Cursor:

1. Reload window
2. Run `/setup-indie-skills`
3. For a new product, run `/product-grill`

### Why these skills exist

| Problem | Skill |
|---------|-------|
| Agent starts coding before understanding the idea | `/product-grill` |
| Changes too many files, nothing works end-to-end | `vertical-slice-dev` |
| Tech stack paralysis | `indie-saas-stack` |
| No competitor research before building | `/competitor-research` |
| Can't get from local to production | `/vercel-ship` |
| README reads like docs, nobody stars | `/github-readme-star` |

### Skill catalog

| Skill | Type | One line |
|-------|------|----------|
| `product-grill` | `/command` | Align on MVP before any code |
| `competitor-research` | `/command` | Competitor & market research (CN-first) |
| `vertical-slice-dev` | auto | One verifiable slice per iteration |
| `indie-saas-stack` | auto | Default stack for solo SaaS (Next.js + Supabase + Vercel) |
| `vercel-ship` | `/command` | Deploy checklist for Vercel |
| `github-readme-star` | `/command` | README that earns stars |
| `setup-indie-skills` | `/command` | First-time setup wizard |

### Workflow

**New product:**

```
/product-grill → /competitor-research → indie-saas-stack → vertical-slice-dev → /vercel-ship → /github-readme-star
```

**Ship existing project:**

```
/vercel-ship → /github-readme-star
```

### Install locations

| Tool | Path |
|------|------|
| Cursor | `~/.cursor/skills/` |
| Claude Code | `~/.claude/skills/` |

Skills are copied as `category-skill-name` (e.g. `product-product-grill`).

### Supported AI tools

| Tool | Installer | Skills path | How to invoke | Notes |
|------|-----------|-------------|---------------|-------|
| **Cursor** | ✅ `.\install.ps1` (default) | `~/.cursor/skills/` | `/product-grill` | Primary target; reload window after install |
| **Claude Code** | ✅ `.\install.ps1 -Target claude` | `~/.claude/skills/` | `/product-grill` | Same `SKILL.md` format |
| **OpenAI Codex CLI** | ✅ `.\install.ps1 -Target agents` | `~/.agents/skills/` | `$product-grill` | Uses `$` not `/`; legacy `~/.codex/skills/` still works on some versions |
| **Windsurf (Cascade)** | ⚠️ manual or `-Target agents` | `~/.codeium/windsurf/skills/` or `~/.agents/skills/` | `@skill-name` or auto | Cross-agent path `~/.agents/skills/` is easiest |
| **GitHub Copilot** | ❌ | `.github/skills/` (project) | varies | No global skills dir; copy into repo if needed |
| **Cline / Aider / others** | ❌ | — | — | No native Agent Skills support; use as plain markdown context |

**Install everything (Cursor + Claude + Codex):**

```powershell
.\install.ps1 -Target all
```

This installs to Cursor, Claude Code, and `~/.agents/skills/` (Codex / cross-agent).

**Codex only:**

```powershell
.\install.ps1 -Target agents
# or: node bin/install.js --agents
```

After install, restart the tool (or start a new Codex session). User-invoked skills use `/` in Cursor and Claude Code, but `$` in Codex (e.g. `$product-grill`).

---

## 中文

### 30 秒安装

**Windows（PowerShell）：**

```powershell
cd F:\cursor\indie-maker-skills
.\install.ps1
```

安装到 Claude Code 同时：

```powershell
.\install.ps1 -Target all
```

`all` 会安装到 Cursor、Claude Code，以及 Codex 等工具共用的 `~/.agents/skills/`。

然后在 Cursor 中：

1. 重新加载窗口
2. 运行 `/setup-indie-skills`
3. 新项目从 `/product-grill` 开始

### 为什么需要这些 Skills

| 问题 | Skill |
|------|-------|
| Agent 没听懂需求就开始写代码 | `/product-grill` |
| 一次改太多文件，改完不能跑 | `vertical-slice-dev` |
| 技术选型纠结 | `indie-saas-stack` |
| 没做竞品调研就开工 | `/competitor-research` |
| 不知道从本地到线上 | `/vercel-ship` |
| README 像文档，没人 star | `/github-readme-star` |

### Skill 目录

| Skill | 类型 | 一句话 |
|-------|------|--------|
| `product-grill` | `/命令` | 开工前对齐 MVP |
| `competitor-research` | `/命令` | 竞品与市场调研 |
| `vertical-slice-dev` | 自动 | 纵向切片，每次可验证 |
| `indie-saas-stack` | 自动 | 独立开发默认技术栈 |
| `vercel-ship` | `/命令` | Vercel 部署 checklist |
| `github-readme-star` | `/命令` | 涨星向 README |
| `setup-indie-skills` | `/命令` | 首次安装配置 |

### 推荐工作流

**新产品：**

```
/product-grill → /competitor-research → indie-saas-stack → vertical-slice-dev → /vercel-ship → /github-readme-star
```

**已有项目要上线：**

```
/vercel-ship → /github-readme-star
```

### 兼容的 AI 工具

| 工具 | 安装器支持 | Skills 路径 | 调用方式 | 说明 |
|------|-----------|-------------|----------|------|
| **Cursor** | ✅ 默认 | `~/.cursor/skills/` | `/product-grill` | 主要目标；安装后重载窗口 |
| **Claude Code** | ✅ `-Target claude` | `~/.claude/skills/` | `/product-grill` | 与 Cursor 相同 SKILL.md 格式 |
| **OpenAI Codex CLI** | ✅ `-Target agents` | `~/.agents/skills/` | `$product-grill` | 用 `$` 不是 `/`；旧版可能仍读 `~/.codex/skills/` |
| **Windsurf (Cascade)** | ⚠️ 手动或 `-Target agents` | `~/.codeium/windsurf/skills/` 或 `~/.agents/skills/` | `@skill名` 或自动 | 推荐装到 `~/.agents/skills/` 跨工具通用 |
| **GitHub Copilot** | ❌ | `.github/skills/`（项目内） | 因版本而异 | 无全局目录；需要时复制进仓库 |
| **Cline / Aider 等** | ❌ | — | — | 不支持 Agent Skills；可当普通文档参考 |

**只装 Codex / 跨工具目录：**

```powershell
.\install.ps1 -Target agents
```

**Claude Code 专用：**

```powershell
.\install.ps1 -Target claude
```

### 目录结构

```
indie-maker-skills/
├── skills/
│   ├── product/          # 想法、调研
│   ├── engineering/      # 开发纪律、技术栈
│   ├── ship/             # 部署、README
│   └── setup/            # 安装配置
├── bin/
│   ├── install.js        # 跨平台安装
│   └── verify-install.js # 安装命名校验（dry-run）
├── install.ps1           # Windows 安装
├── install.sh            # macOS/Linux 安装
├── CHANGELOG.md
└── README.md
```

### 贡献

PR welcome. 每个 Skill 需要：

- 在真实项目里用过至少 2 次
- `description` 只写触发条件，不写流程
- 有 When NOT to Use 和 Common Mistakes

### License

MIT
