-- ============================================================================

-- VibeDrop 首批 29 款已核验作品种子数据（在 schema.sql 之后执行）

-- ============================================================================



insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('user-gushimap', '诗游中国 (GuShiMap)', 'App', 'CN', 'AI与学习', '融合中国古诗词与地理文化的独立 iOS 应用，内置 1,140 张诗词插画，支持社区诗词发布与云端自动审核。', ARRAY['Vibe Coding', 'Swift', 'Firebase', 'XcodeGen']::text[], 'Leonard-Fly（站长自研）', '自主上架', 'https://apps.apple.com/app/id6773267325', '已正式上架苹果 App Store（ID: 6773267325），打包 1,140 张原创诗词插画，迭代至 V1.3.0 并上线社区发帖与 Firebase 生产级自动审核。', '站长自研 · App Store 已上线', true, 0, 'approved', true, true, '2026-12-28')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('user-robobench', 'RoboBench', 'App', 'CN', 'AI与学习', '具身智能与机器人全维度基准平台，聚合 111 款机器人与核心硬件、52 个 VLA/世界模型、30 个开源数据集与 55 个落地案例。', ARRAY['Vibe Coding', 'Vite', 'React', 'TypeScript']::text[], 'Leonard-Fly（站长自研）', '自主上架', 'https://leonard-fly.github.io/robobench/', '采用黑曜石深色视觉体系，支持 7 国语言国际化与每日行业快讯/每周数据库自动更新，已部署上线于 GitHub Pages。', '站长自研 · Web 已上线', true, 0, 'approved', true, true, '2026-12-28')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('user-stay-away', 'Stay Away（准时下班）', 'Indie Game', 'CN', '游戏', '今天也要准时下班！跨 Web、iOS、iPadOS 与 macOS 的职场生存模拟互动游戏，支持多人联机扮演与 JRPG 风格角色配音过场。', ARRAY['Vibe Coding', 'SwiftUI', 'Web']::text[], 'Leonard-Fly（站长自研）', '自主上架', 'https://stayaway-clockout.navyshark128.chatgpt.site/', '已上线网页互动版并支持苹果多端，内置张奋斗、林小雨、赵格局等多角色配音随机事件与职场策略社玩法。', '站长自研 · Web 已上线', true, 0, 'approved', true, true, '2026-12-30')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('user-origin-china', '溯源中国 (Origin China)', 'Indie Game', 'CN', '游戏', '上古部落经营与策略网页游戏，以自然长者说书口吻演绎华夏神话与抉择剧情，内置百科图鉴与多国语言本地化。', ARRAY['Claude Code', 'Web', 'Swift']::text[], 'Leonard-Fly（站长自研）', '自主上架', 'https://suyuanzhongguo.pages.dev/', '由 Claude Code 搭建初始骨架并上线 Cloudflare Pages 网页版，支持 macOS、iOS 与 iPadOS，已完成 8 种语言本地化适配。', '站长自研 · Web 已上线', true, 0, 'approved', true, true, '2026-12-30')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('user-3d-pet', '3D Pet（虚拟猫狗互动）', 'App', 'CN', '生活与出行', '在浏览器与 iOS 上领养一只会回应你的 3D 虚拟猫狗：真实毛发渲染、抚摸照料玩耍，支持拍照/视频定制专属宠物。', ARRAY['Vibe Coding', 'Three.js', 'Swift', 'Tripo API']::text[], 'Leonard-Fly（站长自研）', '自主上架', 'https://pet3d.navyshark128.chatgpt.site/', '已同步上线网页版与苹果 App Store（ID: 6846058262），结合 Three.js 骨骼预览与照片识别，支持微调毛色、眼型与发腮。', '站长自研 · Web + App Store', true, 0, 'approved', true, true, '2026-12-30')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('user-ink-zelda', '山海经·山海行记', 'Indie Game', 'CN', '游戏', '《山海经》启发的异兽伙伴与山海探索国风水墨 3D 开放世界游戏，支持网页即玩、App Store 与 macOS / Windows 桌面端。', ARRAY['Vibe Coding', 'Godot', 'WebGL 2', 'macOS / Windows']::text[], 'Leonard-Fly（站长自研）', '自主上架', 'https://leonard-fly.github.io/shj/', '融合水墨留白雾效、暖色灯笼光照与卷轴化 UI（朱砂任务印章、宣纸图鉴）。已上线网页版、App Store（ID: 6835015471）及 macOS / Windows 桌面端。', '站长自研 · 全平台已上线', true, 0, 'approved', true, true, '2026-12-30')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('user-multi-llm-pr', 'Recodot', 'App', 'CN', '效率工具', 'AI 推荐监测与产品可见度分析平台，追踪 ChatGPT、Claude、Gemini、豆包、Kimi 与 DeepSeek 对品牌与产品的推荐表现。', ARRAY['Vibe Coding', 'Python', 'Web']::text[], 'Leonard-Fly（站长自研）', '自主上架', 'https://recodot.app/', '已正式上线 recodot.app，覆盖海内外主流大模型推荐评测与可见度优化，帮助独立开发者与品牌洞察 AI 搜索曝光。', '站长自研 · 已上线', true, 0, 'approved', true, true, '2026-12-30')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('user-xianqin-liyan', '先秦时代·立言', 'Indie Game', 'CN', '游戏', '先秦历史策略网页游戏，在春秋战国乱世中著书立言、纵横游说与治国谋略，打开浏览器即可游玩。', ARRAY['Vibe Coding', 'Web', 'Cloudflare Pages']::text[], 'Leonard-Fly（站长自研）', '自主上架', 'https://xianqinshidai.pages.dev/', '独立打造的先秦题材历史策略网页版作品，已部署于 Cloudflare Pages，支持浏览器免安装即开即玩。', '站长自研 · Web 已上线', true, 0, 'approved', true, true, '2026-12-30')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('sub-1798524769542-8mt5', '洛水遗声', 'Indie Game', 'CN', '游戏', '取材曹植《洛神赋》的六卷互动小说，中文配音、绢本长卷画风与两种悲剧结局，打开浏览器即可游玩。', ARRAY['Vibe Coding', 'Web']::text[], 'Leonard-Fly（站长自研）', '自主上架', 'https://luoshen.navyshark128.chatgpt.site/', '据曹植《洛神赋》改编，六卷完整版已上线，重点场景配有中文配音，含「留声」「留字」两种结局。', '站长自研 · Web 已上线', true, 0, 'approved', true, true, '2026-12-30')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('user-tabiji', 'Tabiji', 'App', 'CN', '生活与出行', '日本文化旅行 App 与指南社区，结合文化背景、路线灵感与旅行记录，提供 iOS 应用与网页社区。', ARRAY['Vibe Coding', 'Swift', 'Firebase', 'Web']::text[], 'Leonard-Fly（站长自研）', '自主上架', 'https://tabiji-d63a5.web.app/travel/', '已同步上线苹果 App Store（ID: 6843665832）与 Web 指南社区，专注日本深度文化旅行攻略与同好交流。', '站长自研 · Web + App Store', true, 0, 'approved', true, true, '2026-12-30')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('user-slowdown', 'SlowDown', 'App', 'CN', '生活与出行', '对抗 AI 时代焦虑的跨文化古人智慧与情绪缓释应用：免登录「情绪处方」卡片、30 秒呼吸急救与桌面静心空间。', ARRAY['Vibe Coding', 'Web', 'Supabase', 'Swift']::text[], 'Leonard-Fly（站长自研）', '自主上架', 'https://slowdown.recodot.app/', '采用 Web + iOS 双端架构，摒弃打卡焦虑与鸡汤语录，提供免登录分享式情绪处方、桌面静心 Sanctuary 与严格核验典籍出处的跨文化古人智慧卡片。', '站长自研 · Web 已上线', true, 0, 'approved', true, true, '2026-12-31')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('capybara-food', 'A Game About Capybaras Delivering Food', 'Indie Game', 'Global', '游戏', '治愈系开放世界 3D 外卖游戏：扮演卡皮巴拉骑滑板车，将水果、奶茶与餐盒叠成高塔稳稳送到顾客手中。', ARRAY['Claude Code', 'Three.js', 'Tripo3D', 'Suno', 'ElevenLabs']::text[], 'Leo (@leocooout)', 'Vibe Jam', 'https://vibegamelist.com/games/a-game-about-capybaras-delivering-food', 'Cursor Vibe Jam 2026 冠军（945款参赛作品中夺得 $25,000 大奖）；单人耗时约 2 周完成，榜单记录 1.4 万次游玩、中位游玩时长 4 分钟。', 'Vibe Jam 2026 冠军', true, 0, 'approved', true, true, '2026-12-20')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('xiaomao-light', '小猫补光灯 Pro', 'App', 'CN', '创意设计', '利用手机屏幕色卡与亮度进行自拍氛围补光，Pro 版新增轻量美颜引擎、Live 实况与录像补光。', ARRAY['Cursor']::text[], '陈云飞（花叔）', '小红书', 'https://apps.apple.com/cn/app/%E5%B0%8F%E7%8C%AB%E8%A1%A5%E5%85%89%E7%81%AFpro-%E5%AE%98%E6%96%B9%E6%AD%A3%E7%89%88-%E8%87%AA%E6%8B%8D%E8%A1%A5%E5%85%89%E7%9B%B8%E6%9C%BA%E6%B0%9B%E5%9B%B4%E7%81%AF/id6737987084', '靠小红书“听劝”持续迭代的中文 Vibe Coding 现象级代表；曾登顶 App Store 中国区付费榜第 1、被 CCTV-1《焦点访谈》报道，Pro 版 ¥1.00，960 评分 4.7 星。', '中国区付费榜 #1', true, 0, 'approved', true, true, '2026-12-18')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('fly-pieter', 'Fly Pieter', 'Indie Game', 'Global', '游戏', '浏览器即开即玩的多人联机 3D 飞行模拟器，在海滨小镇上空与其他玩家同屏飞行并偶遇赞助商飞艇。', ARRAY['Cursor', 'Claude', 'Three.js']::text[], 'Pieter Levels (@levelsio)', 'X / Twitter', 'https://fly.pieter.com', '约 3 小时用 AI 写出首版与多人服务器代码；通过游戏内飞艇赞助广告 17 天做到 $1M ARR，直接引爆 2025–2026 Vibe Coding 网页游戏热潮。', '17天 $1M ARR', true, 0, 'approved', true, true, '2026-12-15')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('price-translator', '价格翻译官 (Price Translator)', 'App', 'CN', '生活与出行', '专为中国游客设计的泰铢-人民币桌面小组件，用“约等于一杯瑞幸/可乐”直观感知海外物价。', ARRAY['腾讯 CodeBuddy', 'Windsurf']::text[], 'nwgale', '小红书', 'https://apps.apple.com/app/id6749685008', '设计师出身产品经理带父母游清迈时，在酒店泳池边 30 分钟出原型、4 天完工；小红书发布 48 小时阅读破 20 万、获 2 万赞并登上少数派首页。', '小红书 20万+ 阅读', true, 0, 'approved', true, true, '2026-12-16')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('wenware', 'WenWare', 'Indie Game', 'Global', '游戏', '时空穿越版 GeoGuessr：在沉浸式 360 度历史场景中寻找线索，同时猜出所在地点与历史年份。', ARRAY['Codex', 'Three.js']::text[], '@underpaid_mom', 'Vibe Jam', 'https://wen-ware.com', 'Cursor Vibe Jam 2026 第 3 名（$5,000）兼最受欢迎奖（Most Played），累计游玩次数突破 100 万次。', '100万+ 游玩', true, 0, 'approved', true, true, '2026-12-19')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('wordjoy', '字得其乐 WordJoy', 'Indie Game', 'CN', '游戏', '在 3×3 棋盘上组合 300+ 汉字部件与五行技能构筑牌组的单机肉鸽汉字策略游戏。', ARRAY['AI 代码辅助 (纯 Vibe 开发)']::text[], 'chunq (v2exgo)', 'V2EX', 'https://store.steampowered.com/app/4218330/WordJoy/', '2026 年 3 月上线 Steam（定价 $4.99），包含 3,500 个汉字、100+ 技能及 5 种语言界面，10 月发布大更新并透明披露 AI 辅助开发细节。', 'Steam 已上架', true, 0, 'approved', true, true, '2026-12-17')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('shipsafe', 'ShipSafe', 'App', 'Global', '开发与安全', '面向 Vibe Coding 应用的免费只读安全扫描器，一键排查前端暴露的 Supabase 端点、缺失 RLS 与泄露密钥。', ARRAY['Lovable', 'Bolt', 'v0', 'Cursor']::text[], 'r/SideProject 开发者', 'Reddit', 'https://ship-safe.co/for/lovable', '直击 AI 生成应用频频泄露数据库与 API 密钥的行业痛点，输入已部署 URL 即可扫描前端打包产物并生成修复建议。', '安全刚需', true, 0, 'approved', true, true, '2026-12-21')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('davit', 'Davit', 'App', 'Global', '开发与安全', '无需安装 Docker Desktop 的原生 macOS 桌面端界面，轻量管理 Apple Containers 本地容器。', ARRAY['Claude', 'Swift']::text[], 'xinit', 'GitHub', 'https://davit.app', 'Show HN 获得 389 赞与 101 条讨论；3 天 28 次提交产出 5,015 行 Swift 代码，已签名公证，安装包仅 17 MB，空闲内存约 25 MB。', 'Show HN 389赞', true, 0, 'approved', true, true, '2026-12-14')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('focusflight', 'FocusFlight - Focus Timer', 'App', 'CN', '效率工具', '将“模拟航班航线地图”与番茄专注打卡结合的沉浸式防拖延效率 App，深受留学生与备考党喜爱。', ARRAY['AI 辅助开发']::text[], 'Una（00后）及合伙人', '小红书', 'https://apps.apple.com/ar/app/focusflight-focus-timer/id6648771147?l=en-GB', '2025 年 1 月直接上线付费版验证需求；3 天完成首月 $1,000 目标，3 个月营收超六位数、用户突破 3 万，靠小红书“留子回家模拟器”自然破圈。', '3个月六位数营收', false, 0, 'approved', true, true, '2026-12-12')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('great-taxi', 'The Great Taxi Assignment', 'Indie Game', 'Global', '游戏', '复古 GTA 风格 3D 城市出租车模拟游戏，在倒计时压力下穿梭街区接送乘客赚取高分。', ARRAY['Cursor', 'Claude Sonnet 3.7', 'Three.js']::text[], 'Tomáš Bencko (@TomasBencko)', 'Vibe Jam', 'https://great-taxi-assignment.netlify.app', '首届 2025 Vibe Coding Game Jam 冠军（1,000+ 参赛作品中赢得 $10,000），耗时 60 小时完成，游戏致谢页注明 99% 代码由 AI 生成。', '2025 Jam 冠军', false, 0, 'approved', true, true, '2026-12-10')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('emoease', 'EmoEase（心灵笔记·正念时光）', 'App', 'CN', '生活与出行', '面向年轻用户的 AI 情绪记录、心理疏导与正念疗愈 iOS 应用。', ARRAY['Cursor']::text[], '冼星朗（08年高中生）', '小红书', 'https://finance.sina.com.cn/roll/2025-04-18/doc-inetptpf2787614.shtml', '零编程基础高中生借 Cursor 18 小时做出初版并上架 App Store，曾冲上工具付费榜第 5；作者随后入围苹果 Swift Student Challenge 全球前 50。', '18小时上线', false, 0, 'approved', true, true, '2026-12-11')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('tiny-skies', 'Tiny Skies', 'Indie Game', 'Global', '游戏', '轻松治愈的多人 3D 探索冒险游戏：驾驶双翼飞机、魔毯或小船，在末日来临前漫游迷你世界。', ARRAY['Cursor', 'Three.js', 'Tripo3D', 'Suno', 'ElevenLabs']::text[], 'Danny Limanseta (@DannyLimanseta)', 'Vibe Jam', 'https://tinyskies.vercel.app', '耗时约 4 周打磨，斩获 Cursor Vibe Jam 2026“最佳打磨奖”（Most Polished），展示了 AI 编程与 AI 3D/音频资产协同的高完成度。', '最佳打磨奖', false, 0, 'approved', true, true, '2026-12-18')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('wordcut', 'WordCut 字剪', 'App', 'CN', '创意设计', '像改 Word 文档一样剪辑口播与播客视频：在逐字稿里删掉说错的句子，画面和原声自动同步剪掉。', ARRAY['Codex']::text[], 'zzgtylor', 'GitHub', 'https://github.com/zzgtylor/WordCut', 'MIT 开源项目，收录于 2026 年 12 月 chinese-indie-vibe-coding 清单并向 GitHubDaily 自荐，大幅降低口播创作者剪辑门槛。', 'MIT 开源', false, 0, 'approved', true, true, '2026-12-22')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('isometric-nyc', 'Isometric NYC', 'App', 'Global', '创意设计', '可自由缩放与平移的超大尺寸纽约市等距像素风鸟瞰交互地图，精细呈现自由女神像等地标。', ARRAY['AI Coding Agents', 'Nano Banana', 'Google Maps Tile API']::text[], 'Andy Coenen', 'Vibe Jam', 'https://cannoneyed.com/projects/isometric-nyc', '全程由 AI 编程 Agent 生成代码（零手写代码），结合真实地图瓦片几何数据与 AI 像素图生成，在海外技术媒体引发刷屏。', '像素地图奇观', false, 0, 'approved', true, true, '2026-12-09')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('null-range', 'Null Range', 'Indie Game', 'Global', '游戏', '浏览器端多人第一人称太空战机空战游戏，支持声呐探测、氮气加速与激光缠斗。', ARRAY['Cursor', 'Three.js']::text[], 'Taylor (@taylor_sntx)', 'Vibe Jam', 'https://nullrange.com', '凭借极简科幻视觉与流畅太空机动手感，赢得 Cursor Vibe Jam 2026“最佳美术指导奖”（Best Art Direction）。', '最佳美术奖', false, 0, 'approved', true, true, '2026-12-17')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('beav-xhs', 'Beav（小红书 AI 运营工作台）', 'App', 'CN', '效率工具', '面向小红书创作者的本地桌面工作台，沉淀笔记/评论/视频素材库并用 AI 辅助写文案与做封面。', ARRAY['Claude Code', 'Codex']::text[], 'Jamailar', 'GitHub', 'https://github.com/Jamailar/Beav', '收录于 2026 年 11 月 chinese-indie-vibe-coding 开源清单，支持接入 Claude Code、Codex 等外部 Agent 做社媒采集与选题复盘。', '开源工作台', false, 0, 'approved', true, true, '2026-12-20')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('geneguessr', 'GeneGuessr', 'Indie Game', 'Global', 'AI与学习', '结合 GeoGuessr 与 Wordle 的每日生物学猜基因网页游戏，根据蛋白质特征线索猜出人类基因名。', ARRAY['Claude']::text[], 'u/brinedew（生物学家）', 'Reddit', 'https://geneguessr.brinedew.bio/', '由原本只会用 Python 画图做基础数据分析的生物学家耗时 2 个月用 Claude 独立打造，成为非科班垂直领域 Vibe Coding 典范。', '跨界学者打造', false, 0, 'approved', true, true, '2026-12-13')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('tikz-editor', 'TikZ Editor', 'App', 'Global', '创意设计', '开源浏览器端 LaTeX TikZ 所见即所得编辑器，鼠标可视化拖拽图形的同时无损保留原有代码格式。', ARRAY['Codex']::text[], 'Dominik Peters', 'GitHub', 'https://tikz.dev', '几乎完全由 Codex 编写并在 Show HN 引发学术界好评，彻底解决写论文时手调 LaTeX 坐标的痛苦。', '科研效率神器', false, 0, 'approved', true, true, '2026-12-15')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('ops-coffee-collage', '免费在线拼图工具', 'App', 'CN', '创意设计', '免登录、不加水印、高清直出的浏览器端免费拼图与长截图拼接小工具。', ARRAY['Gemini']::text[], '37Y37 (ops-coffee.cn)', 'V2EX', 'https://img.ops-coffee.cn', '全对话式由 Gemini 2.5 Pro 零手写代码生成，部署于 GitHub Pages + Cloudflare CDN，自荐入选阮一峰《科技爱好者周刊》第 356 期。', '阮一峰周刊入选', false, 0, 'approved', true, true, '2026-12-08')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('infinite-monitor', 'Infinite Monitor', 'App', 'Global', '效率工具', '本地优先、100% 开源的 Agentic OSINT/情报监控画布，可无限创建小组件并为每个组件独立指定 AI 模型。', ARRAY['AI Coding Agents']::text[], 'u/Many_Yogurtcloset_15 (homanp)', 'Reddit', 'https://github.com/homanp/infinite-monitor', '作者利用一个周末纯 Vibe Coding 完成并开源，在 r/SideProject 引发本地多模型监控画布讨论热潮。', '周末开源完成', false, 0, 'approved', true, true, '2026-12-11')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('news-radar', '新闻雷达', 'App', 'CN', 'AI与学习', 'A 股财经新闻事件分析工具，自动抓取过滤噪音并通过 RAG + AI 关联行业个股与后验表现。', ARRAY['DeepSeek Flash', 'RAG', 'Vibe Coding']::text[], 'matrace', 'V2EX', 'https://stocks.matraceai.com/', '2026 年 5 月上线，4 个月获 384 注册用户与 29 位会员；作者在 V2EX 坦诚复盘了算力与流量成本结构，给独立开发者极高参考价值。', '真实商业复盘', false, 0, 'approved', true, true, '2026-12-19')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('tank-godot', 'Tank 网页坦克大战', 'Indie Game', 'CN', '游戏', '基于 Godot 引擎纯 Vibe Coding 生成的网页端轻量坦克射击对战小游戏。', ARRAY['Claude', 'Godot']::text[], 'v2exgo', 'V2EX', 'https://tank.fqdeng.com', '2026 年 4 月发布，作者在 V2EX 实测“一行代码没写”，验证了 Godot 纯文本场景配置对 Claude 的友好度及空间朝向调试经验。', 'Godot 纯 Vibe', false, 0, 'approved', true, true, '2026-12-16')
on conflict (id) do nothing;
