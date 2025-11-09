# ⚡ 快速部署指南

遇到 `{"error":"Not Found","path":"/"}` 错误？按照以下步骤即可解决！

## 🔧 解决部署错误

你遇到的错误是因为 Cloudflare Pages 项目还没有创建或者 wrangler 没有登录。

### 步骤 1️⃣ : 登录 Cloudflare

首先，确保你已经登录 Cloudflare：

```bash
npx wrangler login
```

这会打开浏览器，让你授权 Wrangler。

### 步骤 2️⃣ : 验证登录状态

```bash
npx wrangler whoami
```

如果看到你的账户信息，说明登录成功。

### 步骤 3️⃣ : 部署项目

现在使用更新后的部署命令：

```bash
npm run deploy
```

或者使用部署脚本（推荐）：

```bash
chmod +x deploy.sh
./deploy.sh
```

## 🎯 首次部署

如果这是你第一次部署，Wrangler 会自动：
1. 在 Cloudflare 上创建一个名为 `react-pages-openai` 的 Pages 项目
2. 上传构建文件
3. 返回部署 URL

## 🌐 部署后的访问地址

部署成功后，你的应用将在以下地址可访问：
- `https://react-pages-openai.pages.dev`
- 或者 `https://<unique-id>.react-pages-openai.pages.dev`

## 📋 常用命令

```bash
# 查看登录状态
npx wrangler whoami

# 查看 Pages 项目列表
npx wrangler pages project list

# 查看部署历史
npx wrangler pages deployment list --project-name=react-pages-openai

# 部署到开发环境
npm run deploy

# 部署到生产环境
npm run deploy:prod
```

## 🐛 常见问题

### Q: 仍然报错 "Not Found"？
**A:** 确保你已经：
1. 运行了 `npx wrangler login`
2. 账户有权限创建 Pages 项目
3. 使用的命令包含 `--project-name=react-pages-openai`

### Q: 如何绑定自定义域名？
**A:** 部署成功后：
1. 访问 [Cloudflare Dashboard](https://dash.cloudflare.com/)
2. Pages → 选择你的项目 → Custom domains
3. 添加域名并配置 DNS

### Q: 如何回滚到之前的版本？
**A:** 在 Cloudflare Dashboard 的 Deployments 页面，选择之前的部署并点击 "Rollback"

### Q: 构建失败怎么办？
**A:** 检查：
1. Node.js 版本是否正确（推荐 18+）
2. 运行 `npm install` 确保依赖安装完整
3. 运行 `npm run build` 本地测试构建

## 💡 提示

- 首次部署可能需要几分钟
- Cloudflare Pages 提供无限带宽和免费 HTTPS
- 每次推送到 GitHub 都会自动触发部署（如果配置了 GitHub Actions）

## 📞 需要帮助？

- [Cloudflare Pages 文档](https://developers.cloudflare.com/pages/)
- [Wrangler 文档](https://developers.cloudflare.com/workers/wrangler/)
- [GitHub Issues](https://github.com/cloudflare/workers-sdk/issues)

---

**现在重新运行 `npm run deploy` 应该就可以成功了！** 🚀
