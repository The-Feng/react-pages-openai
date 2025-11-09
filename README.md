# 🚀 React + OpenAI 聊天应用

基于 React 和 OpenAI API 的现代化聊天应用，部署在 Cloudflare Pages 上。

![React](https://img.shields.io/badge/React-19.2.0-blue)
![Apollo Client](https://img.shields.io/badge/Apollo_Client-4.0.9-purple)
![Cloudflare Pages](https://img.shields.io/badge/Cloudflare-Pages-orange)

## ✨ 特性

- 🎨 现代化 UI 设计，紫色渐变主题
- 💬 实时 OpenAI 对话功能
- 📱 响应式设计，支持移动端
- ⚡ 基于 GraphQL (Apollo Client) 的数据管理
- 🌐 部署在 Cloudflare Pages 上，全球 CDN 加速
- 🔄 GitHub Actions 自动化部署

## 🛠️ 技术栈

- **前端框架**: React 19.2.0
- **数据管理**: Apollo Client 4.0.9
- **API**: OpenAI GPT-3.5-turbo
- **部署平台**: Cloudflare Pages
- **CI/CD**: GitHub Actions

## 📦 快速开始

### 安装依赖

```bash
npm install
```

### 本地开发

```bash
npm start
```

访问 [http://localhost:3000](http://localhost:3000)

### 构建生产版本

```bash
npm run build
```

## 🚀 部署

### 方式一：GitHub Actions 自动部署（推荐）

1. 在 GitHub 仓库设置中添加以下 Secrets：
   - `CLOUDFLARE_API_TOKEN`
   - `CLOUDFLARE_ACCOUNT_ID`

2. 推送代码到 `main` 分支即可自动部署

```bash
git add .
git commit -m "Deploy to Cloudflare Pages"
git push origin main
```

### 方式二：手动部署

```bash
# 首次登录
npx wrangler login

# 部署到生产环境
npm run deploy:prod
```

**详细部署说明请查看 [DEPLOYMENT.md](DEPLOYMENT.md)**

## 📁 项目结构

```
react-pages-openai/
├── public/
│   ├── _headers         # Cloudflare Pages 安全头配置
│   └── _redirects       # SPA 路由重定向规则
├── src/
│   ├── App.js           # 主应用组件
│   ├── App.css          # 样式文件
│   ├── apollo-client.js # Apollo Client 配置
│   └── index.js         # 应用入口
├── .github/
│   └── workflows/
│       └── deploy.yml   # GitHub Actions 部署配置
├── wrangler.toml        # Cloudflare Pages 配置
├── package.json
└── DEPLOYMENT.md        # 详细部署文档
```

## 🎨 UI 预览

应用采用现代化紫色渐变设计：
- 渐变背景色
- 圆润的聊天气泡
- 平滑的动画效果
- 优雅的空状态展示

## 🔧 可用脚本

| 命令 | 说明 |
|------|------|
| `npm start` | 启动开发服务器 |
| `npm run build` | 构建生产版本 |
| `npm test` | 运行测试 |
| `npm run deploy` | 部署到 Cloudflare Pages（开发） |
| `npm run deploy:prod` | 部署到 Cloudflare Pages（生产） |
| `npm run pages:dev` | 本地预览 Pages 环境 |

## 🌐 后端 API

后端 GraphQL API 部署在 Cloudflare Workers：
- API 地址: `https://koa-workers-openai-production.gjf20001001.workers.dev/`
- 支持 OpenAI GPT-3.5-turbo 模型

## 📝 环境变量

如需自定义后端 API 地址，可在 `src/apollo-client.js` 中修改 `uri` 配置。

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 📄 许可证

MIT

## 🔗 相关链接

- [Cloudflare Pages 文档](https://developers.cloudflare.com/pages/)
- [React 官方文档](https://react.dev/)
- [Apollo Client 文档](https://www.apollographql.com/docs/react/)
- [OpenAI API 文档](https://platform.openai.com/docs/)

---

Made with ❤️ using React and Cloudflare Pages
