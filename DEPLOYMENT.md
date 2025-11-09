# 🚀 Cloudflare Pages 部署指南

本文档介绍如何将 React + OpenAI 项目部署到 Cloudflare Pages。

## 📋 前置要求

- Node.js 18+ 和 npm
- Cloudflare 账户
- Git 仓库（用于自动化部署）

## 🔧 部署方式

### 方式一：GitHub Actions 自动化部署（推荐）

这是最简单的方式，每次推送到 main 分支时自动部署。

#### 1. 获取 Cloudflare 凭证

**获取 API Token:**
1. 访问 [Cloudflare Dashboard](https://dash.cloudflare.com/profile/api-tokens)
2. 点击 "Create Token"
3. 选择 "Edit Cloudflare Workers" 模板或创建自定义 token
4. 权限设置：
   - Account - Cloudflare Pages - Edit
5. 复制生成的 API Token

**获取 Account ID:**
1. 访问 [Cloudflare Dashboard](https://dash.cloudflare.com/)
2. 在右侧栏找到 "Account ID"
3. 复制 Account ID

#### 2. 配置 GitHub Secrets

在你的 GitHub 仓库中：
1. 进入 Settings → Secrets and variables → Actions
2. 添加以下 secrets：
   - `CLOUDFLARE_API_TOKEN`: 你的 Cloudflare API Token
   - `CLOUDFLARE_ACCOUNT_ID`: 你的 Cloudflare Account ID

#### 3. 推送代码触发部署

```bash
git add .
git commit -m "Setup Cloudflare Pages deployment"
git push origin main
```

部署会自动开始！查看 GitHub Actions 标签页查看部署进度。

---

### 方式二：本地命令行部署

适合手动部署或测试。

#### 1. 安装依赖

```bash
npm install
```

#### 2. Wrangler 登录

首次使用需要登录：

```bash
npx wrangler login
```

这会打开浏览器让你授权 Wrangler 访问你的 Cloudflare 账户。

#### 3. 创建 Pages 项目（首次）

```bash
npx wrangler pages project create react-pages-openai
```

按提示选择生产分支（通常是 `main`）。

#### 4. 部署

```bash
# 开发环境部署
npm run deploy

# 生产环境部署
npm run deploy:prod
```

---

### 方式三：Cloudflare Dashboard 部署

如果你更喜欢使用 Web 界面：

#### 1. 连接 Git 仓库

1. 访问 [Cloudflare Dashboard](https://dash.cloudflare.com/)
2. 选择 "Pages" → "Create a project"
3. 连接你的 GitHub/GitLab 仓库
4. 选择 `react-pages-openai` 仓库

#### 2. 配置构建设置

- **Framework preset**: Create React App
- **Build command**: `npm run build`
- **Build output directory**: `build`
- **Root directory**: `/`
- **Node version**: `18`

#### 3. 部署

点击 "Save and Deploy"，Cloudflare 会自动构建和部署你的应用。

---

## 🔄 环境变量（可选）

如果你的应用需要环境变量：

### GitHub Actions 方式

在 `.github/workflows/deploy.yml` 中添加环境变量：

```yaml
- name: Build
  run: npm run build
  env:
    REACT_APP_API_URL: ${{ secrets.REACT_APP_API_URL }}
```

并在 GitHub Secrets 中添加相应的值。

### Cloudflare Dashboard 方式

1. 进入你的 Pages 项目
2. Settings → Environment variables
3. 添加变量（支持生产/预览环境分别配置）

### 本地部署方式

创建 `.env.production` 文件：

```env
REACT_APP_API_URL=https://your-api.workers.dev
```

---

## 📦 可用的 npm 脚本

```bash
# 开发服务器
npm start

# 构建生产版本
npm run build

# 部署到 Cloudflare Pages（开发环境）
npm run deploy

# 部署到 Cloudflare Pages（生产环境）
npm run deploy:prod

# 本地预览 Pages 环境
npm run pages:dev
```

---

## 🌐 访问你的应用

部署成功后，你的应用将在以下地址可访问：

- **生产环境**: `https://react-pages-openai.pages.dev`
- **预览部署**: `https://[commit-hash].react-pages-openai.pages.dev`

你也可以绑定自定义域名：
1. 进入 Pages 项目 → Custom domains
2. 添加你的域名
3. 按提示配置 DNS 记录

---

## 🔍 查看部署日志

### GitHub Actions
- 在 GitHub 仓库的 "Actions" 标签页查看

### Cloudflare Dashboard
- Pages 项目 → Deployments → 点击具体部署

### 命令行
```bash
npx wrangler pages deployment list
```

---

## ⚡ 性能优化建议

1. **启用 Cloudflare CDN**: 自动启用，无需配置
2. **启用 Auto Minify**: Settings → Speed → Optimization
3. **配置缓存规则**: 根据需要设置静态资源缓存
4. **使用环境变量**: 不要在代码中硬编码 API 地址

---

## 🐛 常见问题

### 问题1: 部署后页面空白
- 检查 `build` 目录是否正确生成
- 查看浏览器控制台是否有错误
- 确认路由配置（可能需要配置 `_redirects` 文件）

### 问题2: API 调用失败
- 检查 CORS 配置
- 确认 API 地址正确
- 查看网络请求是否被阻止

### 问题3: GitHub Actions 部署失败
- 检查 Secrets 是否正确配置
- 查看 Actions 日志找出具体错误
- 确认 `CLOUDFLARE_API_TOKEN` 有足够的权限

---

## 📚 更多资源

- [Cloudflare Pages 官方文档](https://developers.cloudflare.com/pages/)
- [Wrangler CLI 文档](https://developers.cloudflare.com/workers/wrangler/)
- [GitHub Actions 文档](https://docs.github.com/en/actions)

---

## 🎯 快速开始

如果你只想快速部署，执行以下命令：

```bash
# 1. 安装依赖
npm install

# 2. 登录 Cloudflare
npx wrangler login

# 3. 部署
npm run deploy:prod
```

就这么简单！ 🎉
