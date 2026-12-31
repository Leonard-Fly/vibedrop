-- VibeDrop 自动发现候选导入 SQL (2026-12-31T04:24:20.227Z)

-- 默认以 status = 'pending' 导入，核验后在 Supabase Table Editor 改为 'approved' 即可全站展示



insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-open-source-cursor-alternative-w-1opem', 'Open-source Cursor alternative with one click Cloudflare deployments', 'App', 'Global', '效率工具', 'Open-source Cursor alternative with one click Cloudflare deployments', ARRAY['Cursor', 'Lovable']::text[], 'Lloyd56ebone', 'Show HN', 'https://cryzo.dev', '自动发现自 Show HN（原帖热度 11，链接检测 HTTP 200，响应 215ms）。原帖：https://news.ycombinator.com/item?id=51012165', '新发现候选', false, 0, 'pending', true, false, '2026-12-22')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-mobaide-use-coding-agents-on-all-voo2c', 'Mobaide – Use coding agents on all your computers without SSH', 'App', 'Global', '开发与安全', 'Mobaide – Use coding agents on all your computers without SSH', ARRAY['Claude Code', 'Claude', 'Cursor', 'Codex']::text[], 'syrax90', 'Show HN', 'https://github.com/syrax90/mobaide', '自动发现自 Show HN（原帖热度 8，链接检测 HTTP 200，响应 457ms）。原帖：https://news.ycombinator.com/item?id=51048820', '新发现候选', false, 0, 'pending', true, false, '2026-12-25')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-10s-offline-scanner-for-secrets--7do6f', '10s offline scanner for secrets leaked into Cursor/Claude Code logs', 'App', 'Global', '开发与安全', '10s offline scanner for secrets leaked into Cursor/Claude Code logs', ARRAY['Claude Code', 'Claude', 'Cursor']::text[], 'leotyndale', 'Show HN', 'https://tools.imuxuan.com/agent-leak-scan', '自动发现自 Show HN（原帖热度 8，链接检测 HTTP 200，响应 398ms）。原帖：https://news.ycombinator.com/item?id=51016998', '新发现候选', false, 0, 'pending', true, false, '2026-12-23')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-bento-an-ide-for-back-end-devs-i-g2wu2', 'Bento, an IDE for back end devs in agentic coding era, built in Go', 'App', 'Global', '创意设计', 'Bento, an IDE for back end devs in agentic coding era, built in Go', ARRAY['Claude Code', 'Claude', 'Codex']::text[], 'roblaszczak', 'Show HN', 'https://bento.threedots.tech', '自动发现自 Show HN（原帖热度 7，链接检测 HTTP 200，响应 140ms）。原帖：https://news.ycombinator.com/item?id=51007067', '新发现候选', false, 0, 'pending', true, false, '2026-12-22')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-startscreen-share-your-vibe-code-iq1tz', 'StartScreen – share your vibe coded games', 'Indie Game', 'Global', '游戏', 'StartScreen – share your vibe coded games', ARRAY['Vibe Coding']::text[], 'ricklamers', 'Show HN', 'https://startscreen.gg', '自动发现自 Show HN（原帖热度 5，链接检测 HTTP 200，响应 336ms）。原帖：https://news.ycombinator.com/item?id=51068497', '新发现候选', false, 0, 'pending', true, false, '2026-12-27')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-compiled-cute-2026-recap-for-cla-i0gfg', 'Compiled – Cute 2026 Recap for Claude Code', 'App', 'Global', 'AI与学习', 'Compiled – Cute 2026 Recap for Claude Code', ARRAY['Claude Code', 'Claude']::text[], 'suki_park', 'Show HN', 'https://sukipark.com/compiled', '自动发现自 Show HN（原帖热度 5，链接检测 HTTP 200，响应 435ms）。原帖：https://news.ycombinator.com/item?id=50883144', '新发现候选', false, 0, 'pending', true, false, '2026-12-14')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-visualize-the-changes-your-agent-337ab', 'Visualize the changes your agent made', 'App', 'Global', '开发与安全', 'Visualize the changes your agent made', ARRAY['Lovable']::text[], 'roshan7058', 'Show HN', 'https://github.com/lunox-work/vibegarden', '自动发现自 Show HN（原帖热度 4，链接检测 HTTP 200，响应 561ms）。原帖：https://news.ycombinator.com/item?id=51084251', '新发现候选', false, 0, 'pending', true, false, '2026-12-28')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-serious-games-week-poker-chess-g-kna0k', 'Serious Games Week – poker, chess, Go, bridge, Ultimate, racing, flight', 'Indie Game', 'Global', '游戏', 'Serious Games Week – poker, chess, Go, bridge, Ultimate, racing, flight', ARRAY['Vibe Coding']::text[], 'fifteenth', 'Show HN', 'https://github.com/sim-museum/serious-games-week', '自动发现自 Show HN（原帖热度 4，链接检测 HTTP 200，响应 630ms）。原帖：https://news.ycombinator.com/item?id=51058513', '新发现候选', false, 0, 'pending', true, false, '2026-12-26')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-open-skill-md-for-hermes-claude--78ipe', 'Open Skill.md for Hermes, Claude Code and Cursor (Verified AI Data)', 'App', 'Global', '效率工具', 'Open Skill.md for Hermes, Claude Code and Cursor (Verified AI Data)', ARRAY['Claude Code', 'Claude', 'Cursor']::text[], 'getsuperbot', 'Show HN', 'https://aiunderstanding.org/agents', '自动发现自 Show HN（原帖热度 4，链接检测 HTTP 200，响应 309ms）。原帖：https://news.ycombinator.com/item?id=50981977', '新发现候选', false, 0, 'pending', true, false, '2026-12-20')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-a-malleable-browser-gpui-shell-p-5hk3l', 'A malleable browser. GPUI-shell powers a new era of desktop apps', 'App', 'Global', '开发与安全', 'A malleable browser. GPUI-shell powers a new era of desktop apps', ARRAY['Vibe Coding']::text[], 'wheatmap', 'Show HN', 'https://github.com/MorganDavid/describe-browser', '自动发现自 Show HN（原帖热度 3，链接检测 HTTP 200，响应 513ms）。原帖：https://news.ycombinator.com/item?id=51104149', '新发现候选', false, 0, 'pending', true, false, '2026-12-29')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-planetary-image-stacking-that-ru-fq543', 'Planetary image stacking that runs in the browser with WebGPU', 'App', 'Global', '创意设计', 'Planetary image stacking that runs in the browser with WebGPU', ARRAY['Claude']::text[], 'tijmentiming', 'Show HN', 'https://eise.app', '自动发现自 Show HN（原帖热度 3，链接检测 HTTP 200，响应 167ms）。原帖：https://news.ycombinator.com/item?id=50997037', '新发现候选', false, 0, 'pending', true, false, '2026-12-21')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-can-a-15yr-old-compete-against-v-vee78', 'Can a 15yr old compete against vibecoding giants', 'App', 'Global', '效率工具', 'Can a 15yr old compete against vibecoding giants', ARRAY['Vibe Coding']::text[], 'ruturajishere', 'Show HN', 'https://www.lunaar.online', '自动发现自 Show HN（原帖热度 3，链接检测 HTTP 200，响应 189ms）。原帖：https://news.ycombinator.com/item?id=50875705', '新发现候选', false, 0, 'pending', true, false, '2026-12-13')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-run-5x-as-many-claude-code-sessi-hdpa5', 'Run 5x as many Claude Code sessions as you currently do', 'App', 'Global', '效率工具', 'Run 5x as many Claude Code sessions as you currently do', ARRAY['Claude Code', 'Claude']::text[], 'shubhra_m', 'Show HN', 'https://github.com/trailhq/Trail-Code', '自动发现自 Show HN（原帖热度 3，链接检测 HTTP 200，响应 466ms）。原帖：https://news.ycombinator.com/item?id=51123956', '新发现候选', false, 0, 'pending', true, false, '2026-12-30')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-you-vs-gzip-who-knows-your-frien-ju4zf', 'You vs. gzip: who knows your friends better?', 'Indie Game', 'Global', '游戏', 'You vs. gzip: who knows your friends better?', ARRAY['Claude']::text[], 'deiwin', 'Show HN', 'https://groupchatshowdown.com/gzip', '自动发现自 Show HN（原帖热度 3，链接检测 HTTP 200，响应 204ms）。原帖：https://news.ycombinator.com/item?id=51119709', '新发现候选', false, 0, 'pending', true, false, '2026-12-30')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-the-right-start-for-vibe-coding--tm9s1', 'The right start for vibe coding business apps', 'App', 'Global', '效率工具', 'The right start for vibe coding business apps', ARRAY['Vibe Coding']::text[], '2013xile', 'Show HN', 'https://dayeye.dev', '自动发现自 Show HN（原帖热度 2，链接检测 HTTP 200，响应 240ms）。原帖：https://news.ycombinator.com/item?id=51105200', '新发现候选', false, 0, 'pending', true, false, '2026-12-29')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-mict-a-nix-bundle-of-tools-for-c-84pl7', 'Mict – A Nix bundle of tools for code tracing and network control', 'App', 'Global', '开发与安全', 'Mict – A Nix bundle of tools for code tracing and network control', ARRAY['Vibe Coding']::text[], 'Crux_xurC', 'Show HN', 'https://github.com/Crux-xurC/mict', '自动发现自 Show HN（原帖热度 2，链接检测 HTTP 200，响应 494ms）。原帖：https://news.ycombinator.com/item?id=50884807', '新发现候选', false, 0, 'pending', true, false, '2026-12-14')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-code-with-dory-2-looped-on-mac-9-xwjta', 'Code with Dory 2 (looped) on Mac 92 tps', 'App', 'Global', '效率工具', 'Code with Dory 2 (looped) on Mac 92 tps', ARRAY['Claude', 'Codex']::text[], 'maralski', 'Show HN', 'https://github.com/maralski/dory2-metal', '自动发现自 Show HN（原帖热度 2，链接检测 HTTP 200，响应 481ms）。原帖：https://news.ycombinator.com/item?id=51127603', '新发现候选', false, 0, 'pending', true, false, '2026-12-31')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-llm-inference-on-a-vax-chdv6', 'LLM Inference on a VAX', 'App', 'Global', 'AI与学习', 'LLM Inference on a VAX', ARRAY['Claude']::text[], 'dboreham', 'Show HN', 'https://github.com/dboreham/vaxllm', '自动发现自 Show HN（原帖热度 2，链接检测 HTTP 200，响应 162ms）。原帖：https://news.ycombinator.com/item?id=51126372', '新发现候选', false, 0, 'pending', true, false, '2026-12-30')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-firehold-a-daily-optimization-ga-vyroc', 'Firehold – A Daily Optimization Game', 'Indie Game', 'Global', '游戏', 'Firehold – A Daily Optimization Game', ARRAY['Claude']::text[], 'ripah', 'Show HN', 'https://windingkeygames.com', '自动发现自 Show HN（原帖热度 2，链接检测 HTTP 200，响应 155ms）。原帖：https://news.ycombinator.com/item?id=51121611', '新发现候选', false, 0, 'pending', true, false, '2026-12-30')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-a-small-image-compressor-that-gu-ic1ox', 'A small image compressor that guesses and stores only its mistakes', 'App', 'Global', '创意设计', 'A small image compressor that guesses and stores only its mistakes', ARRAY['Claude']::text[], 'eran-str', 'Show HN', 'https://github.com/eran-str/blocks-and-guessing', '自动发现自 Show HN（原帖热度 2，链接检测 HTTP 200，响应 463ms）。原帖：https://news.ycombinator.com/item?id=51116731', '新发现候选', false, 0, 'pending', true, false, '2026-12-30')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-cuebump-one-set-of-agent-rules-f-rrs4q', 'CueBump – One Set of Agent Rules for Claude Code, Codex, and Cursor', 'App', 'Global', '效率工具', 'CueBump – One Set of Agent Rules for Claude Code, Codex, and Cursor', ARRAY['Claude Code', 'Claude', 'Cursor', 'Codex']::text[], 'brunellus', 'Show HN', 'https://cuebump.com/get-started.html', '自动发现自 Show HN（原帖热度 2，链接检测 HTTP 200，响应 205ms）。原帖：https://news.ycombinator.com/item?id=51110556', '新发现候选', false, 0, 'pending', true, false, '2026-12-29')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-stylus-agentic-vector-graphics-e-mztd6', 'Stylus – agentic vector graphics editor', 'App', 'Global', '开发与安全', 'Stylus – agentic vector graphics editor', ARRAY['Claude', 'Cursor', 'Codex']::text[], 'chris-tsang', 'Show HN', 'https://stylus.dev', '自动发现自 Show HN（原帖热度 2，链接检测 HTTP 200，响应 202ms）。原帖：https://news.ycombinator.com/item?id=51039976', '新发现候选', false, 0, 'pending', true, false, '2026-12-24')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-toggles-a-daily-data-analysis-ga-biu6n', 'Toggles, a daily data analysis game', 'Indie Game', 'Global', '游戏', 'Toggles, a daily data analysis game', ARRAY['Claude Code', 'Claude']::text[], 'mattw2121', 'Show HN', 'https://toggles.codewalkers.net', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 432ms）。原帖：https://news.ycombinator.com/item?id=51118208', '新发现候选', false, 0, 'pending', true, false, '2026-12-30')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-dormouse-mux-for-terminals-and-b-d19al', 'Dormouse – Mux for Terminals and Browsers', 'App', 'Global', '效率工具', 'Dormouse – Mux for Terminals and Browsers', ARRAY['Claude', 'Codex']::text[], 'etwigg', 'Show HN', 'https://dormouse.sh/tools', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 329ms）。原帖：https://news.ycombinator.com/item?id=50940882', '新发现候选', false, 0, 'pending', true, false, '2026-12-17')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-sandrodb-my-own-toy-relational-d-bdhcb', 'SandroDB my own toy relational database written in Rust', 'App', 'Global', 'AI与学习', 'SandroDB my own toy relational database written in Rust', ARRAY['Claude']::text[], 'thstall', 'Show HN', 'https://sandrodb.thyago.dev', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 856ms）。原帖：https://news.ycombinator.com/item?id=51123226', '新发现候选', false, 0, 'pending', true, false, '2026-12-30')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-can-ai-spot-mistakes-that-a-norm-u7jss', 'Can AI spot mistakes that a normal Human can?', 'App', 'Global', '开发与安全', 'Can AI spot mistakes that a normal Human can?', ARRAY['Claude']::text[], 'arsh_infinity', 'Show HN', 'https://github.com/arsh-infinity/pythagorean-circle', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 470ms）。原帖：https://news.ycombinator.com/item?id=51121084', '新发现候选', false, 0, 'pending', true, false, '2026-12-30')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-time-cuckoo-party-game-on-the-tv-leer5', 'Time Cuckoo – Party game on the TV that you can play with your phones', 'Indie Game', 'Global', '游戏', 'Time Cuckoo – Party game on the TV that you can play with your phones', ARRAY['Claude']::text[], 'vikmex', 'Show HN', 'https://timecuckoo.com/en-us', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 1039ms）。原帖：https://news.ycombinator.com/item?id=51119452', '新发现候选', false, 0, 'pending', true, false, '2026-12-30')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-tidewater-a-self-hosted-simpler--mke9k', 'Tidewater – A self-hosted, simpler console for AWS, starting with S3', 'App', 'Global', 'AI与学习', 'Tidewater – A self-hosted, simpler console for AWS, starting with S3', ARRAY['Claude Code', 'Claude']::text[], 'mrkbkr', 'Show HN', 'https://tidewater.tools', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 200ms）。原帖：https://news.ycombinator.com/item?id=51119258', '新发现候选', false, 0, 'pending', true, false, '2026-12-30')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-turn-normal-english-into-instruc-6utae', 'Turn normal English into instructions for AI code-writing software', 'App', 'Global', '开发与安全', 'Turn normal English into instructions for AI code-writing software', ARRAY['Claude Code', 'Claude', 'Cursor', 'Codex']::text[], 'opencomets', 'Show HN', 'https://github.com/OpenComets/velocity-skills', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 454ms）。原帖：https://news.ycombinator.com/item?id=51114684', '新发现候选', false, 0, 'pending', true, false, '2026-12-30')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-cursormesh-visible-multi-agent-a-kav05', 'CursorMesh – Visible multi-agent AI cursors for real Chrome and Edge', 'App', 'Global', '效率工具', 'CursorMesh – Visible multi-agent AI cursors for real Chrome and Edge', ARRAY['Vibe Coding']::text[], 'jornkbz', 'Show HN', 'https://cursormesh.app', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 135ms）。原帖：https://news.ycombinator.com/item?id=51111655', '新发现候选', false, 0, 'pending', true, false, '2026-12-29')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-moonshi-a-model-trained-for-writ-mr2wd', 'Moonshi – A Model Trained for Writing', 'App', 'Global', '开发与安全', 'Moonshi – A Model Trained for Writing', ARRAY['Claude Code', 'Claude', 'Cursor', 'Codex']::text[], 'abhinavsoni', 'Show HN', 'https://moonshi.ink', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 203ms）。原帖：https://news.ycombinator.com/item?id=50997454', '新发现候选', false, 0, 'pending', true, false, '2026-12-21')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-olivares-ai-a-linux-server-for-a-ijwfh', 'Olivares AI, a Linux server for all the AI and local models', 'App', 'Global', '开发与安全', 'Olivares AI, a Linux server for all the AI and local models', ARRAY['Claude Code', 'Claude', 'Cursor', 'Codex']::text[], 'olivaresai', 'Show HN', 'https://olivares.ai', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 373ms）。原帖：https://news.ycombinator.com/item?id=50991787', '新发现候选', false, 0, 'pending', true, false, '2026-12-21')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-harkstar-event-analytics-and-pus-ee6qs', 'Harkstar – Event analytics and push notifications in one product', 'App', 'Global', '开发与安全', 'Harkstar – Event analytics and push notifications in one product', ARRAY['Claude', 'Cursor']::text[], 'rabbihossain', 'Show HN', 'https://harkstar.com', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 591ms）。原帖：https://news.ycombinator.com/item?id=50991420', '新发现候选', false, 0, 'pending', true, false, '2026-12-21')
on conflict (id) do nothing;
