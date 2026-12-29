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
