#!/usr/bin/env bash
# 折镜 · 正式构建
# 只构建 content/ 里 draft: false 的文章，输出到 public/。
# 用法：./scripts/build.sh
set -euo pipefail
source "$(dirname "$0")/hugo-env.sh"

echo "构建 zhutechai.com …"
"$HUGO" --gc --minify --environment production
echo "完成：public/"
echo "本地查看构建结果：./scripts/preview-build.sh"
