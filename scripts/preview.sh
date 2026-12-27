#!/usr/bin/env bash
# 折镜 · 本地预览（含草稿）
# 把 content/ 与 drafts/ 临时合并到一个隐藏目录，再用 Hugo 启动本地服务器。
# 草稿只在本地预览出现，不会写进 content/，也不会被提交。
# 用法：./scripts/preview.sh [端口]     默认 1313
# 停止：Ctrl+C
set -euo pipefail
source "$(dirname "$0")/hugo-env.sh"

PORT="${1:-1313}"
PREVIEW_DIR=".preview-content"

cleanup() {
  rm -rf "$PREVIEW_DIR"
}
trap cleanup EXIT INT TERM

rm -rf "$PREVIEW_DIR"
mkdir -p "$PREVIEW_DIR"
cp -r content/. "$PREVIEW_DIR/"

# 把 drafts/ 下的 Markdown 并入预览的 vps/ 栏目（临时目录，不写回 content/）
# 文件名请用英文小写加连字符，例如 drafts/my-new-post.md
shopt -s nullglob
for f in drafts/*.md; do
  base="$(basename "$f")"
  case "$base" in
    README.md) continue ;;
  esac
  cp "$f" "$PREVIEW_DIR/vps/$base"
done
shopt -u nullglob

echo "预览目录：$PREVIEW_DIR（content/ + drafts/ 临时合并）"
echo "打开：http://127.0.0.1:$PORT/"
"$HUGO" server --port "$PORT" --bind 127.0.0.1 --baseURL "http://127.0.0.1:$PORT/" \
  --contentDir "$PREVIEW_DIR" --disableFastRender --noHTTPCache --buildDrafts
