#!/usr/bin/env bash
# 折镜 · 新建文章
# 用法：./scripts/new.sh <栏目> <文件名> "<标题>"
#   栏目：vps | ai | news
#   文件名：英文小写加连字符，会成为网址的一部分，例如 choose-first-vps
# 例子：./scripts/new.sh vps how-to-install-nginx "Ubuntu 24.04 安装 Nginx 手把手"
set -euo pipefail
source "$(dirname "$0")/hugo-env.sh"

SECTION="${1:-}"
SLUG="${2:-}"
TITLE="${3:-}"
if [ -z "$SECTION" ] || [ -z "$SLUG" ] || [ -z "$TITLE" ]; then
  echo "用法：./scripts/new.sh <vps|ai|news> <文件名> \"<标题>\"" >&2
  exit 1
fi
case "$SECTION" in
  vps|ai|news) ;;
  *) echo "栏目只能是 vps、ai、news 之一。" >&2; exit 1 ;;
esac

TARGET="content/$SECTION/$SLUG.md"
if [ -e "$TARGET" ]; then
  echo "已存在：$TARGET" >&2
  exit 1
fi

NOW="$(date +%Y-%m-%dT%H:%M:%S%z)"
mkdir -p "$(dirname "$TARGET")"
cat > "$TARGET" <<FM
---
title: "$TITLE"
date: $NOW
lastmod: $NOW
draft: true
description: ""
summary: ""
tags: []
ShowToc: true
ShowReadingTime: true
ShowPostNavLinks: true
ShowCodeCopyButtons: true
---

> 一句话说清这篇文章能帮读者解决什么问题。

## 你会学到什么

-

## 开始之前

| 项目 | 要求 |
| --- | --- |
| 环境 |  |
| 耗时 |  |
| 费用 |  |

## 第一步：

\`\`\`bash
# 在这里写命令
\`\`\`

## 常见问题

<details>
<summary>点开看：为什么这样做？</summary>

这里放原理说明。正文以步骤为主，原理折叠起来，读者想看再展开。

</details>

## 小结

-
FM

echo "已创建：$TARGET"
echo "写完后把 draft: true 改成 false，再运行 ./scripts/preview.sh 预览。"
