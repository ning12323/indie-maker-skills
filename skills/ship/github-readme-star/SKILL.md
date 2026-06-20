---
name: github-readme-star
description: Use when writing or improving a GitHub README for an open source project, landing page, or indie product repo. Use when the user wants more stars, better first impression, or says README 优化/涨星.
user-invocable: true
---

# GitHub README Star

让 README 在 30 秒内说服人 star / 使用。

## Overview

GitHub star 的第一推动力是 README。本 Skill 把 README 从「项目文档」改成「产品首页」。

## When to Use

- 新 repo 写 README
- 现有 README 像技术文档、没人 star
- 准备开源发布、社区推广前
- 需要添加 demo GIF、安装说明、徽章

## When NOT to Use

- 私有项目内部文档
- 非 GitHub 平台（GitLab README 可参考但细节不同）

## README 结构模板

按顺序写，**前 3 屏最重要**：

```markdown
# 项目名称

> 一句话：为谁解决什么问题（不是技术栈列表）

[![License](https://img.shields.io/badge/license-MIT-blue)](LICENSE)
[![Stars](https://img.shields.io/github/stars/owner/repo?style=social)](...)

[Demo 链接] · [文档] · [安装]

## 30 秒看懂

用 2–3 句话说明：
- 问题是什么
- 你怎么解决
- 和替代品有什么不同

![demo.gif](docs/demo.gif)   ← 强烈建议有 GIF/截图

## 快速开始（30 秒安装）

```bash
# 一条命令能跑起来的安装方式
npx your-package@latest install
```

## 为什么需要这个

用「失败模式 → 解决方案」讲故事（不是功能列表）：

### #1 Agent 没理解就开始写代码
**问题**：...
**解决**：`/product-grill`

（每个核心功能对应一个真实痛点）

## 功能 / Skill 目录

| 名称 | 一句话 |
|------|--------|
| ... | ... |

## 工作流示例

从 A 到 B 的完整路径（让人知道怎么用）：

1. `/product-grill` → 2. `vertical-slice-dev` → 3. `/vercel-ship`

## 贡献 & License

MIT · PR welcome
```

## 涨星要素 Checklist

- [ ] **标题下第一句话**是价值主张，不是「基于 XXX 框架」
- [ ] **30 秒内**能完成安装或看到 demo
- [ ] 有 **GIF 或截图**（没有就先文字描述 + 承诺后续补）
- [ ] 有 **徽章**（License、Stars、npm version）
- [ ] 有 **对比/差异化**（和同类 repo 有什么不同）
- [ ] **中英双语**或至少英文（GitHub Trending 面向全球）
- [ ] GitHub **Topics** 已设置（`agent-skills`, `cursor`, `indie-developer` 等）
- [ ] 有 **Social preview**（GitHub repo Settings → Social preview image）

## GitHub Topics 推荐

根据项目类型选 5–10 个：

```
agent-skills, cursor, claude-code, indie-developer,
ai-coding, developer-tools, nextjs, saas, open-source
```

## 写作原则

1. **前 30 秒钩子** — 读者决定是否 star 的时间
2. **一条命令安装** — 降低试用成本
3. **故事 > 功能列表** — 「解决什么问题」比「有哪些文件」重要
4. **演示 > 描述** — GIF 胜过 100 行文字
5. **持续更新** — README 里写 `Last updated: YYYY-MM` 显得项目在维护

## Common Mistakes

| 错误 | 修复 |
|------|------|
| 第一段写技术栈 | 第一段写用户价值 |
| 安装需要 10 步 | 压缩到 1–3 步 |
| 没有 demo | 至少放终端截图 |
| 全中文无英文 | 加 English section 或双语 |
| README 写完不再改 | 每个 major release 更新 |
