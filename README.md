# VibeDrop 灵感集市 (`vibe.recodot.app`)

面向 Vibe Coding 独立开发者的 App 与独立游戏发现及宣发平台（首批收录 29 款真实中英文生态项目）。

## 快速部署到 Cloudflare Pages

1. 将本目录文件推送至新的 GitHub 仓库（例如 `Leonard-Fly/vibedrop`）。
2. 登录 Cloudflare Dashboard → **Workers & Pages** → **Create** → **Pages** → **Connect to Git**。
3. 构建设置（纯静态，零构建耗时）：
   - **Framework preset**: `None`
   - **Build command**: 留空
   - **Build output directory**: `/`（或留空）
4. 部署完成后进入项目 **Custom domains** → 添加 `vibe.recodot.app`。
5. 按提示配置 `CNAME` 记录（详见主说明文档），等待约 1–3 分钟自动签发 HTTPS 证书即可访问。

## 多语言

支持中、英、日、韩、西、葡、法、德、意、俄 10 种语言，右上角切换；默认跟随浏览器语言，也可用链接指定，例如 `https://vibe.recodot.app/?lang=ja`。

- `i18n.js`：界面文案，以中文原文为 key。改动 `index.html` 里的中文文案时，需同步修改对应的 key。
- `i18n-content.js`：作品介绍的英文译文，除中文外的语言都显示英文；新作品没有译文时显示原文。
- 修改这两个文件后，把 `index.html` 里对应的 `?v=` 加 1，避免访客加载旧缓存。
