#!/usr/bin/env bash
# 折镜 · 清理临时产物
set -euo pipefail
source "$(dirname "$0")/hugo-env.sh"
rm -rf public resources/_gen .preview-content .hugo_build.lock
echo "已清理 public/、resources/_gen/、.preview-content/"
