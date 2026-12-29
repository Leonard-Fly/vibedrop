#!/usr/bin/env bash
set -e
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

REPO_NAME="vibedrop"
OWNER="Leonard-Fly"

echo "=== 1/2 创建并推送 GitHub 仓库 ${OWNER}/${REPO_NAME} ==="
if ! gh auth status >/dev/null 2>&1; then
  echo "检测到尚未登录 GitHub CLI，正在打开登录..."
  gh auth login
fi

if gh repo view "${OWNER}/${REPO_NAME}" >/dev/null 2>&1; then
  echo "仓库 ${OWNER}/${REPO_NAME} 已存在，直接推送 main 分支..."
  git push -u origin main
else
  gh repo create "${REPO_NAME}" --public --source=. --remote=origin --push
fi

echo ""
echo "=== 2/2 使用 Wrangler 部署到 Cloudflare Pages (项目名: ${REPO_NAME}) ==="
npx -y wrangler@latest pages deploy . --project-name="${REPO_NAME}" --branch=main

echo ""
echo "部署完成！最后一步请打开 Cloudflare Dashboard -> Workers & Pages -> ${REPO_NAME} -> Custom domains，添加 vibe.recodot.app 即可自动配置 HTTPS。"
