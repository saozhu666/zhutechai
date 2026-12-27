#!/usr/bin/env bash
# 折镜 · 每周备份到 VPS
#
# 作用：把本地整个博客工作区（文章、配置、草稿、脚本）用 rsync 增量同步到你的 VPS。
# 只做单向备份：本地 → VPS；不会删除 VPS 上的历史快照。
#
# 首次使用前，在仓库根目录创建 .env.backup（已被 .gitignore 忽略，不进仓库）：
#   VPS_HOST=your.server.ip
#   VPS_USER=backup
#   VPS_SSH_PORT=22
#   VPS_PATH=/home/backup/zhutechai
#
# 用法：
#   bash scripts/vps-backup.sh          # 手动备份一次
#   bash scripts/vps-backup.sh --cron   # 供 cron / 计划任务调用（日志追加到 ~/zhutechai-backup.log）
#
# Windows 上建议在 Git Bash 里运行；也可以把同一行命令写进“任务计划程序”。
set -euo pipefail
source "$(dirname "$0")/hugo-env.sh"

ENV_FILE="$ROOT_DIR/.env.backup"
if [ ! -f "$ENV_FILE" ]; then
  echo "缺少 $ENV_FILE，请先按脚本头部说明创建。" >&2
  exit 1
fi
# shellcheck disable=SC1090
source "$ENV_FILE"

: "${VPS_HOST:?VPS_HOST 未设置}"
: "${VPS_USER:?VPS_USER 未设置}"
: "${VPS_PATH:?VPS_PATH 未设置}"
VPS_SSH_PORT="${VPS_SSH_PORT:-22}"

LOG_FILE="$HOME/zhutechai-backup.log"
log() { printf '[%s] %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$*"; }

run_backup() {
  local stamp
  stamp="$(date '+%Y%m%d-%H%M%S')"
  local remote="$VPS_USER@$VPS_HOST:$VPS_PATH"

  log "开始备份 → $remote"
  # 远端目录准备：当前快照 + 历史归档
  ssh -p "$VPS_SSH_PORT" "$VPS_USER@$VPS_HOST" "mkdir -p '$VPS_PATH/current' '$VPS_PATH/archive'"

  # 1) 同步当前工作区（排除构建产物、依赖、预览文件）
  rsync -az --delete \
    -e "ssh -p $VPS_SSH_PORT" \
    --exclude '.git/' \
    --exclude 'public/' \
    --exclude 'resources/' \
    --exclude '.preview-content/' \
    --exclude '.preview-*.png' \
    --exclude 'hugo.exe' \
    --exclude '.tools/' \
    --exclude '.env.backup' \
    "$ROOT_DIR/" "$remote/current/"

  # 2) 在 VPS 上打一个时间戳快照（保留最近 12 份）
  ssh -p "$VPS_SSH_PORT" "$VPS_USER@$VPS_HOST" "
    set -e
    tar -czf '$VPS_PATH/archive/zhutechai-$stamp.tar.gz' -C '$VPS_PATH' current
    ls -1t '$VPS_PATH'/archive/zhutechai-*.tar.gz | tail -n +13 | xargs -r rm -f
    ls -lh '$VPS_PATH/archive/zhutechai-$stamp.tar.gz'
  "
  log "备份完成：zhutechai-$stamp.tar.gz"
}

if [ "${1:-}" = "--cron" ]; then
  run_backup >>"$LOG_FILE" 2>&1
else
  run_backup
fi
