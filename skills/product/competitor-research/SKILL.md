---
name: competitor-research
description: Use when the user wants competitor analysis, market research, or to understand what similar products exist before building. Use when asking about 竞品、市场调研、知乎/B站怎么说、国内讨论.
user-invocable: true
---

# Competitor Research

独立开发前的竞品与市场调研。

## Overview

在动手做产品前，快速了解竞品格局、用户讨论和差异化机会。中文互联网优先。

## When to Use

- 开工前想了解竞品怎么做
- 用户问「有没有类似的产品」「市场怎么样」
- 需要定价参考或功能对比
- 准备写 landing page 需要竞品话术参考

## When NOT to Use

- 纯技术实现问题
- 用户已有完整竞品分析报告

## Process

### Step 1: 明确调研主题

确认：
- 产品/赛道名称（中英文关键词）
- 调研目的（选技术？定功能？写文案？定价？）

### Step 2: 中文多源检索

按优先级搜索：

1. **GitHub** — 开源竞品、star 数、技术栈
2. **Product Hunt / Indie Hackers** — 出海产品
3. **知乎 / V2EX / 即刻** — 中文用户讨论
4. **B 站** — 教程、评测、用户反馈视频

若用户本地安装了 `research30days-cn` skill，优先调用：

```bash
python "$SKILL_DIR/scripts/research30days_cn.py" "{主题}" --days 30 --emit compact
```

`SKILL_DIR` 指向 `~/.cursor/skills/research30days-cn`（若已安装）。

若无该 skill，用 WebSearch 完成同等检索。

### Step 3: 输出竞品矩阵

```markdown
## 竞品调研报告

### 调研主题
### 调研目的

### 竞品列表（3–5 个）

| 产品 | 定位 | 核心功能 | 定价 | 技术栈 | 优势 | 劣势 |
|------|------|----------|------|--------|------|------|

### 用户讨论摘要
- 社区共识：
- 常见抱怨：
- 未被满足的需求：

### 差异化建议（2–3 条）
基于调研，这个产品可以差异化的方向：

### 建议砍掉的功能（竞品都有但你不该 v1 做的）
```

### Step 4: 连接 MVP

将差异化建议反馈到 MVP 范围。若发现赛道已饱和，坦诚告知用户并建议调整方向。

## Common Mistakes

| 错误 | 修复 |
|------|------|
| 只列竞品功能，不给差异化建议 | 必须输出「建议做什么 / 不做什么」 |
| 调研 20 个竞品 | 聚焦 3–5 个最相关的 |
| 编造用户评论 | 每条讨论必须有来源链接 |
| 调研完不写结论 | 结尾必须有 actionable 建议 |
