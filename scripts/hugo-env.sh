#!/usr/bin/env bash
# 折镜 · 公共环境：找到 hugo 可执行文件
# 优先用仓库根目录自带的 hugo.exe（Windows），其次系统 PATH 里的 hugo。
# 用法：source "$(dirname "$0")/hugo-env.sh"

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR" || exit 1

if [ -x "$ROOT_DIR/hugo.exe" ]; then
  HUGO="$ROOT_DIR/hugo.exe"
elif [ -x "$ROOT_DIR/.tools/hugo.exe" ]; then
  HUGO="$ROOT_DIR/.tools/hugo.exe"
elif command -v hugo >/dev/null 2>&1; then
  HUGO="$(command -v hugo)"
else
  echo "找不到 hugo。请把 hugo.exe 放到仓库根目录，或安装 Hugo Extended ≥ 0.158。" >&2
  exit 1
fi
