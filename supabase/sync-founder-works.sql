-- ============================================================================
-- 同步站长全部 10 款作品到 Supabase（可直接粘贴到 SQL Editor 执行）
-- 说明：使用 ON CONFLICT DO UPDATE 更新链接与文案，并保留已有 upvotes 点赞数
-- ============================================================================

insert into public.projects (
  id, name, type, region, category, pitch, stack, creator, source, url,
  story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at
)
values
  (
    'user-stay-away',
    'Stay Away（准时下班）',
    'Indie Game', 'CN', '游戏',
    '今天也要准时下班！跨 Web、iOS、iPadOS 与 macOS 的职场生存模拟互动游戏，支持多人联机扮演与 JRPG 风格角色配音过场。',
    ARRAY['Vibe Coding', 'SwiftUI', 'Web']::text[],
    'Leonard-Fly（站长自研）', '自主上架',
    'https://stayaway-clockout.navyshark128.chatgpt.site/',
    '已上线网页互动版并支持苹果多端，内置张奋斗、林小雨、赵格局等多角色配音随机事件与职场策略社玩法。',
    '站长自研 · Web 已上线', true, 0, 'approved', true, true, '2026-12-30'
  ),
  (
    'user-origin-china',
    '溯源中国 (Origin China)',
    'Indie Game', 'CN', '游戏',
    '上古部落经营与策略网页游戏，以自然长者说书口吻演绎华夏神话与抉择剧情，内置百科图鉴与多国语言本地化。',
    ARRAY['Claude Code', 'Web', 'Swift']::text[],
    'Leonard-Fly（站长自研）', '自主上架',
    'https://suyuanzhongguo.pages.dev/',
    '由 Claude Code 搭建初始骨架并上线 Cloudflare Pages 网页版，支持 macOS、iOS 与 iPadOS，已完成 8 种语言本地化适配。',
    '站长自研 · Web 已上线', true, 0, 'approved', true, true, '2026-12-30'
  ),
  (
    'user-3d-pet',
    '3D Pet（虚拟猫狗互动）',
    'App', 'CN', '生活与出行',
    '在浏览器与 iOS 上领养一只会回应你的 3D 虚拟猫狗：真实毛发渲染、抚摸照料玩耍，支持拍照/视频定制专属宠物。',
    ARRAY['Vibe Coding', 'Three.js', 'Swift', 'Tripo API']::text[],
    'Leonard-Fly（站长自研）', '自主上架',
    'https://pet3d.navyshark128.chatgpt.site/',
    '已同步上线网页版与苹果 App Store（ID: 6846058262），结合 Three.js 骨骼预览与照片识别，支持微调毛色、眼型与发腮。',
    '站长自研 · Web + App Store', true, 0, 'approved', true, true, '2026-12-30'
  ),
  (
    'user-ink-zelda',
    '山海经·山海行记',
    'Indie Game', 'CN', '游戏',
    '《山海经》启发的异兽伙伴与山海探索国风水墨 3D 开放世界游戏，支持网页即玩、App Store 与 macOS / Windows 桌面端。',
    ARRAY['Vibe Coding', 'Godot', 'WebGL 2', 'macOS / Windows']::text[],
    'Leonard-Fly（站长自研）', '自主上架',
    'https://leonard-fly.github.io/shj/',
    '融合水墨留白雾效、暖色灯笼光照与卷轴化 UI（朱砂任务印章、宣纸图鉴）。已上线网页版、App Store（ID: 6835015471）及 macOS / Windows 桌面端。',
    '站长自研 · 全平台已上线', true, 0, 'approved', true, true, '2026-12-30'
  ),
  (
    'user-multi-llm-pr',
    'Recodot',
    'App', 'CN', '效率工具',
    'AI 推荐监测与产品可见度分析平台，追踪 ChatGPT、Claude、Gemini、豆包、Kimi 与 DeepSeek 对品牌与产品的推荐表现。',
    ARRAY['Vibe Coding', 'Python', 'Web']::text[],
    'Leonard-Fly（站长自研）', '自主上架',
    'https://recodot.app/',
    '已正式上线 recodot.app，覆盖海内外主流大模型推荐评测与可见度优化，帮助独立开发者与品牌洞察 AI 搜索曝光。',
    '站长自研 · 已上线', true, 0, 'approved', true, true, '2026-12-30'
  ),
  (
    'user-xianqin-liyan',
    '先秦时代·立言',
    'Indie Game', 'CN', '游戏',
    '先秦历史策略网页游戏，在春秋战国乱世中著书立言、纵横游说与治国谋略，打开浏览器即可游玩。',
    ARRAY['Vibe Coding', 'Web', 'Cloudflare Pages']::text[],
    'Leonard-Fly（站长自研）', '自主上架',
    'https://xianqinshidai.pages.dev/',
    '独立打造的先秦题材历史策略网页版作品，已部署于 Cloudflare Pages，支持浏览器免安装即开即玩。',
    '站长自研 · Web 已上线', true, 0, 'approved', true, true, '2026-12-30'
  ),
  (
    'sub-1798524769542-8mt5',
    '洛水遗声',
    'Indie Game', 'CN', '游戏',
    '取材曹植《洛神赋》的六卷互动小说，中文配音、绢本长卷画风与两种悲剧结局，打开浏览器即可游玩。',
    ARRAY['Vibe Coding', 'Web']::text[],
    'Leonard-Fly（站长自研）', '自主上架',
    'https://luoshen.navyshark128.chatgpt.site/',
    '据曹植《洛神赋》改编，六卷完整版已上线，重点场景配有中文配音，含「留声」「留字」两种结局。',
    '站长自研 · Web 已上线', true, 0, 'approved', true, true, '2026-12-30'
  ),
  (
    'user-tabiji',
    'Tabiji',
    'App', 'CN', '生活与出行',
    '日本文化旅行 App 与指南社区，结合文化背景、路线灵感与旅行记录，提供 iOS 应用与网页社区。',
    ARRAY['Vibe Coding', 'Swift', 'Firebase', 'Web']::text[],
    'Leonard-Fly（站长自研）', '自主上架',
    'https://tabiji-d63a5.web.app/travel/',
    '已同步上线苹果 App Store（ID: 6843665832）与 Web 指南社区，专注日本深度文化旅行攻略与同好交流。',
    '站长自研 · Web + App Store', true, 0, 'approved', true, true, '2026-12-30'
  ),
  (
    'user-slowdown',
    'SlowDown',
    'App', 'CN', '生活与出行',
    '对抗 AI 时代焦虑的跨文化古人智慧与情绪缓释应用：免登录「情绪处方」卡片、30 秒呼吸急救与桌面静心空间。',
    ARRAY['Vibe Coding', 'Web', 'Supabase', 'Swift']::text[],
    'Leonard-Fly（站长自研）', '自主上架',
    'https://slowdown.recodot.app/',
    '采用 Web + iOS 双端架构，摒弃打卡焦虑与鸡汤语录，提供免登录分享式情绪处方、桌面静心 Sanctuary 与严格核验典籍出处的跨文化古人智慧卡片。',
    '站长自研 · Web 已上线', true, 0, 'approved', true, true, '2026-12-31'
  )
on conflict (id) do update set
  name = excluded.name,
  type = excluded.type,
  region = excluded.region,
  category = excluded.category,
  pitch = excluded.pitch,
  stack = excluded.stack,
  creator = excluded.creator,
  source = excluded.source,
  url = excluded.url,
  story = excluded.story,
  badge = excluded.badge,
  featured = excluded.featured,
  status = 'approved',
  hygiene_live_checked = true,
  hygiene_safe_checked = true,
  added_at = excluded.added_at;
