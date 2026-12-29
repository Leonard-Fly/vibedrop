# 贡献指南

[English](#contributing)

欢迎校对翻译、修复问题、改进界面或增加作品来源。

**想上架作品？** 不用提 PR，直接在 [vibe.recodot.app](https://vibe.recodot.app/) 点“免费上架”，审核通过后就会展示。

## 本地运行

无需构建，也不用安装依赖：

```bash
git clone https://github.com/Leonard-Fly/vibedrop.git
cd vibedrop
python3 -m http.server 8000
```

打开 <http://localhost:8000>。默认是本地演示模式，使用内置数据，不会连接正式数据库。控制台里 `supabase-config.local.js` 的 404 可以忽略。

需要测试投稿或点赞同步时，连接你自己的 Supabase 项目：

1. 在 SQL Editor 依次运行 `supabase/schema.sql` 和 `supabase/seed.sql`。
2. 运行 `cp supabase-config.example.js supabase-config.local.js`，填入项目 URL 和 publishable key。

## 代码在哪里

| 文件 | 内容 |
|---|---|
| `index.html` | 页面和主要逻辑 |
| `i18n.js` | 界面文案的 10 种语言 |
| `theme.css` | 夜晚模式的颜色 |
| `i18n-content.js` | 作品介绍的英文译文 |
| `scripts/discover.mjs` | 自动发现候选作品（Node.js 18+） |
| `supabase/` | 建表、权限规则和初始数据 |

## 修改翻译

`i18n.js` 以中文原文为 key，译文顺序固定为：英、日、韩、西、葡、法、德、意、俄。

- 每条必须有 9 个译文，保留 `{name}` 这类占位符。
- 改 `index.html` 里的中文文案时，同步修改对应的 key。
- 改完用 `http://localhost:8000/?lang=ja` 这样的链接检查，也看一下手机宽度。
- 把 `index.html` 里该文件的 `?v=` 加 1，避免访客加载旧缓存。

## 提交 PR

- 一个 PR 只做一件事，界面改动请附截图。
- 较大的改动先开 issue 讨论。
- 不要提交任何密钥，也不要用正式网站做写入测试。
- 提交即表示你同意以 [MIT 许可证](LICENSE)发布你的贡献。

---

# Contributing

Translation fixes, bug fixes, interface improvements and new project sources are all welcome. Issues and PRs in English or Chinese are fine.

**Want to list a project?** No PR needed. Use the Submit button on [vibe.recodot.app](https://vibe.recodot.app/?lang=en); it appears once approved.

## Run locally

There is no build step and nothing to install:

```bash
git clone https://github.com/Leonard-Fly/vibedrop.git
cd vibedrop
python3 -m http.server 8000
```

Open <http://localhost:8000/?lang=en>. By default it runs in local demo mode with built-in data and never touches the production database. You can ignore the 404 for `supabase-config.local.js` in the console.

To test submissions or synced votes, connect your own Supabase project:

1. Run `supabase/schema.sql`, then `supabase/seed.sql`, in the SQL Editor.
2. Run `cp supabase-config.example.js supabase-config.local.js` and fill in your project URL and publishable key.

## Where things are

| File | Contents |
|---|---|
| `index.html` | Page and main logic |
| `i18n.js` | Interface text in 10 languages |
| `theme.css` | Dark mode colors |
| `i18n-content.js` | English translations of project descriptions |
| `scripts/discover.mjs` | Finds candidate projects (Node.js 18+) |
| `supabase/` | Schema, access policies and seed data |

## Editing translations

`i18n.js` uses the Chinese source text as the key. Translations are always in this order: English, Japanese, Korean, Spanish, Portuguese, French, German, Italian, Russian.

- Every entry needs all 9 translations. Keep placeholders such as `{name}`.
- If you change Chinese text in `index.html`, change the matching key too.
- Check your work with a link such as `http://localhost:8000/?lang=ja`, including at phone width.
- Add 1 to that file's `?v=` in `index.html` so visitors don't get a cached copy.

## Pull requests

- Keep each PR to one change, and add screenshots for interface changes.
- Open an issue first for larger changes.
- Never commit secrets, and don't run write tests against the live site.
- By contributing, you agree to release your work under the [MIT License](LICENSE).
