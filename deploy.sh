#!/bin/bash

# Cloudflare Pages 部署脚本

echo "🚀 开始部署到 Cloudflare Pages..."

# 检查是否已登录
echo "📝 检查 Wrangler 登录状态..."
if ! npx wrangler whoami &> /dev/null; then
    echo "❌ 未登录，请先登录 Cloudflare"
    echo "运行: npx wrangler login"
    exit 1
fi

echo "✅ 已登录 Cloudflare"

# 构建项目
echo "🔨 构建项目..."
npm run build

if [ $? -ne 0 ]; then
    echo "❌ 构建失败"
    exit 1
fi

echo "✅ 构建成功"

# 部署到 Cloudflare Pages
echo "☁️  部署到 Cloudflare Pages..."
npx wrangler pages deploy build --project-name=react-pages-openai

if [ $? -eq 0 ]; then
    echo "✅ 部署成功！"
    echo "🌐 你的应用已部署到 Cloudflare Pages"
else
    echo "❌ 部署失败"
    exit 1
fi
