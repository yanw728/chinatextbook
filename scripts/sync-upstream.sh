#!/usr/bin/env bash
# 合并 TapXWorld/ChinaTextbook 的 master。
# 「我的常用/」不在上游，合并不会删除它。
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

UPSTREAM_URL="https://github.com/TapXWorld/ChinaTextbook.git"
UPSTREAM_BRANCH="master"

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "当前目录不是 git 仓库。"
  exit 1
fi

if ! git remote get-url upstream >/dev/null 2>&1; then
  git remote add upstream "$UPSTREAM_URL"
fi

git fetch upstream "$UPSTREAM_BRANCH"

AHEAD_BEHIND="$(git rev-list --left-right --count "HEAD...upstream/${UPSTREAM_BRANCH}")"
echo "相对上游 master（左=本仓库多出的提交，右=上游多出的提交）：${AHEAD_BEHIND}"

if [[ "${1:-}" == "--dry-run" ]]; then
  echo "只查看，没有合并。"
  exit 0
fi

if [[ -n "$(git status --porcelain)" ]]; then
  echo "工作区有未提交的修改。先提交或暂存后再同步。"
  exit 1
fi

BEHIND="${AHEAD_BEHIND##* }"
if [[ "$BEHIND" == "0" ]]; then
  echo "已经和上游 master 对齐，无需合并。"
  exit 0
fi

if ! git merge "upstream/${UPSTREAM_BRANCH}" --no-edit; then
  echo "合并出现冲突。"
  echo "教材目录按上游保留。「我的常用/」不要删。"
  echo "若冲突在 README.md：保留上游改动，并确认文件顶部仍有「我的常用:开始」到「我的常用:结束」那一段。缺了就从 我的常用/README.md 复制回来。"
  echo "处理完执行：git add -A && git commit && git push"
  exit 1
fi

echo "合并完成。确认没问题后执行 git push。"
