#!/usr/bin/env bash
# 折镜 · 预览“正式构建”的结果（等价于上线后的样子）
# 用 python 起一个静态文件服务器指向 public/。
# 用法：./scripts/preview-build.sh [端口]   默认 8788
set -euo pipefail
source "$(dirname "$0")/hugo-env.sh"

PORT="${1:-8788}"
if [ ! -f public/index.html ]; then
  echo "还没有 public/，先运行 ./scripts/build.sh"
  exit 1
fi
echo "预览构建结果：http://127.0.0.1:$PORT/"
cd public
exec python -m http.server "$PORT" --bind 127.0.0.1
