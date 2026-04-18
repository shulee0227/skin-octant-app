#!/usr/bin/env bash
# ローカル端末のターミナル（macOS の「ターミナル」や iTerm 等）で実行してください。
# Cursor の組み込み環境では .git への書き込みが拒否されることがあるため、必ず外部ターミナルで実行してください。
set -euo pipefail
cd "$(dirname "$0")"
REPO_URL="${1:-https://github.com/shulee0227/skin-octant-app.git}"

if ! git config user.name >/dev/null 2>&1 || ! git config user.email >/dev/null 2>&1; then
  echo "初回のみ: 次を実行してから再実行してください。"
  echo "  git config --global user.name \"あなたの名前\""
  echo "  git config --global user.email \"your@email\""
  exit 1
fi

if [[ ! -d .git ]]; then
  git init -b main
fi

git remote remove origin 2>/dev/null || true
git remote add origin "$REPO_URL"

git add -A
if git diff --cached --quiet; then
  echo "コミットする変更がありません（すでにコミット済みの可能性）。"
else
  git commit -m "Initial commit: 肌質3次元評価ツール（8象限判定）"
fi

echo "リモート: $(git remote get-url origin)"
echo "プッシュ中（GitHub の認証が求められたら PAT または gh auth login を利用してください）..."
git push -u origin main
echo "完了: https://github.com/shulee0227/skin-octant-app"
