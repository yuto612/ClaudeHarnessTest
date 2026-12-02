#!/usr/bin/env bash
# main への直接のコミット・merge・push を止める（PreToolUse / Bash）。
# 止めるときは exit 2。理由は stderr に出し、Claude に伝わる。
set -euo pipefail

cmd=$(jq -r '.tool_input.command // ""')
case "$cmd" in
  *git*) ;;
  *) exit 0 ;;
esac

branch=$(git -C "${CLAUDE_PROJECT_DIR:-.}" branch --show-current 2>/dev/null || true)

block() {
  echo "止めました: $1 作業用のブランチを切り（例: git switch -c intent/0001-compose-invoice）、PR 経由で main に入れてください。" >&2
  exit 2
}

if [[ "$branch" == "main" ]] && [[ "$cmd" =~ git[[:space:]]+(commit|merge|push|rebase|cherry-pick|reset) ]]; then
  block "main の上で git の変更操作をしようとしました。"
fi
if [[ "$cmd" =~ git[[:space:]]+push ]] && [[ "$cmd" =~ (^|[[:space:]:+])main([[:space:]]|$) ]]; then
  block "main へ直接 push しようとしました。"
fi
if [[ "$cmd" =~ git[[:space:]]+merge ]] && [[ "$cmd" =~ (^|[[:space:]])(origin/)?main([[:space:]]|$) ]] && [[ "$branch" == "main" ]]; then
  block "main に merge しようとしました。"
fi
exit 0
