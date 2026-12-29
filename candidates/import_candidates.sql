-- VibeDrop 自动发现候选导入 SQL (2026-12-29T02:38:20.486Z)

-- 默认以 status = 'pending' 导入，核验后在 Supabase Table Editor 改为 'approved' 即可全站展示



insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-open-source-cursor-alternative-w-1opem', 'Open-source Cursor alternative with one click Cloudflare deployments', 'App', 'Global', '效率工具', 'Open-source Cursor alternative with one click Cloudflare deployments', ARRAY['Cursor', 'Lovable']::text[], 'Lloyd56ebone', 'Show HN', 'https://cryzo.dev', '自动发现自 Show HN（原帖热度 9，链接检测 HTTP 200，响应 626ms）。原帖：https://news.ycombinator.com/item?id=51012165', '新发现候选', false, 1, 'pending', true, false, '2026-12-22')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-mobaide-use-coding-agents-on-all-voo2c', 'Mobaide – Use coding agents on all your computers without SSH', 'App', 'Global', '开发与安全', 'Mobaide – Use coding agents on all your computers without SSH', ARRAY['Claude Code', 'Claude', 'Cursor', 'Codex']::text[], 'syrax90', 'Show HN', 'https://github.com/syrax90/mobaide', '自动发现自 Show HN（原帖热度 8，链接检测 HTTP 200，响应 521ms）。原帖：https://news.ycombinator.com/item?id=51048820', '新发现候选', false, 1, 'pending', true, false, '2026-12-25')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-10s-offline-scanner-for-secrets--7do6f', '10s offline scanner for secrets leaked into Cursor/Claude Code logs', 'App', 'Global', '开发与安全', '10s offline scanner for secrets leaked into Cursor/Claude Code logs', ARRAY['Claude Code', 'Claude', 'Cursor']::text[], 'leotyndale', 'Show HN', 'https://tools.imuxuan.com/agent-leak-scan', '自动发现自 Show HN（原帖热度 8，链接检测 HTTP 200，响应 662ms）。原帖：https://news.ycombinator.com/item?id=51016998', '新发现候选', false, 1, 'pending', true, false, '2026-12-23')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-bento-an-ide-for-back-end-devs-i-g2wu2', 'Bento, an IDE for back end devs in agentic coding era, built in Go', 'App', 'Global', '创意设计', 'Bento, an IDE for back end devs in agentic coding era, built in Go', ARRAY['Claude Code', 'Claude', 'Codex']::text[], 'roblaszczak', 'Show HN', 'https://bento.threedots.tech', '自动发现自 Show HN（原帖热度 6，链接检测 HTTP 200，响应 589ms）。原帖：https://news.ycombinator.com/item?id=51007067', '新发现候选', false, 1, 'pending', true, false, '2026-12-22')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-turn-your-claude-code-and-codex--6pj2q', 'Turn your Claude Code and Codex logs into a 3D planet, in the browser', 'App', 'Global', '效率工具', 'Turn your Claude Code and Codex logs into a 3D planet, in the browser', ARRAY['Claude Code', 'Claude', 'Codex']::text[], 'apherio', 'Show HN', 'https://onemilliontoken.com', '自动发现自 Show HN（原帖热度 6，链接检测 HTTP 200，响应 854ms）。原帖：https://news.ycombinator.com/item?id=51077548', '新发现候选', false, 1, 'pending', true, false, '2026-12-27')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-startscreen-share-your-vibe-code-iq1tz', 'StartScreen – share your vibe coded games', 'Indie Game', 'Global', '游戏', 'StartScreen – share your vibe coded games', ARRAY['Vibe Coding']::text[], 'ricklamers', 'Show HN', 'https://startscreen.gg', '自动发现自 Show HN（原帖热度 5，链接检测 HTTP 200，响应 582ms）。原帖：https://news.ycombinator.com/item?id=51068497', '新发现候选', false, 1, 'pending', true, false, '2026-12-27')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-compiled-cute-2026-recap-for-cla-i0gfg', 'Compiled – Cute 2026 Recap for Claude Code', 'App', 'Global', 'AI与学习', 'Compiled – Cute 2026 Recap for Claude Code', ARRAY['Claude Code', 'Claude']::text[], 'suki_park', 'Show HN', 'https://sukipark.com/compiled', '自动发现自 Show HN（原帖热度 5，链接检测 HTTP 200，响应 724ms）。原帖：https://news.ycombinator.com/item?id=50883144', '新发现候选', false, 1, 'pending', true, false, '2026-12-14')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-serious-games-week-poker-chess-g-kna0k', 'Serious Games Week – poker, chess, Go, bridge, Ultimate, racing, flight', 'Indie Game', 'Global', '游戏', 'Serious Games Week – poker, chess, Go, bridge, Ultimate, racing, flight', ARRAY['Vibe Coding']::text[], 'fifteenth', 'Show HN', 'https://github.com/sim-museum/serious-games-week', '自动发现自 Show HN（原帖热度 4，链接检测 HTTP 200，响应 1017ms）。原帖：https://news.ycombinator.com/item?id=51058513', '新发现候选', false, 1, 'pending', true, false, '2026-12-26')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-we-built-this-tui-to-avoid-claud-nids2', 'We built this TUI to avoid Claude Code lock-in (or codex agy Grok etc.)', 'App', 'Global', '开发与安全', 'We built this TUI to avoid Claude Code lock-in (or codex agy Grok etc.)', ARRAY['Claude Code', 'Claude', 'Codex', 'Gemini']::text[], 'csressel', 'Show HN', 'https://noricli.dev', '自动发现自 Show HN（原帖热度 4，链接检测 HTTP 200，响应 877ms）。原帖：https://news.ycombinator.com/item?id=51095488', '新发现候选', false, 1, 'pending', true, false, '2026-12-28')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-open-skill-md-for-hermes-claude--78ipe', 'Open Skill.md for Hermes, Claude Code and Cursor (Verified AI Data)', 'App', 'Global', '效率工具', 'Open Skill.md for Hermes, Claude Code and Cursor (Verified AI Data)', ARRAY['Claude Code', 'Claude', 'Cursor']::text[], 'getsuperbot', 'Show HN', 'https://aiunderstanding.org/agents', '自动发现自 Show HN（原帖热度 4，链接检测 HTTP 200，响应 1484ms）。原帖：https://news.ycombinator.com/item?id=50981977', '新发现候选', false, 1, 'pending', true, false, '2026-12-20')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-visualize-the-changes-your-agent-337ab', 'Visualize the changes your agent made', 'App', 'Global', '开发与安全', 'Visualize the changes your agent made', ARRAY['Lovable']::text[], 'roshan7058', 'Show HN', 'https://github.com/lunox-work/vibegarden', '自动发现自 Show HN（原帖热度 3，链接检测 HTTP 200，响应 831ms）。原帖：https://news.ycombinator.com/item?id=51084251', '新发现候选', false, 1, 'pending', true, false, '2026-12-28')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-planetary-image-stacking-that-ru-fq543', 'Planetary image stacking that runs in the browser with WebGPU', 'App', 'Global', '创意设计', 'Planetary image stacking that runs in the browser with WebGPU', ARRAY['Claude']::text[], 'tijmentiming', 'Show HN', 'https://eise.app', '自动发现自 Show HN（原帖热度 3，链接检测 HTTP 200，响应 713ms）。原帖：https://news.ycombinator.com/item?id=50997037', '新发现候选', false, 1, 'pending', true, false, '2026-12-21')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-can-a-15yr-old-compete-against-v-vee78', 'Can a 15yr old compete against vibecoding giants', 'App', 'Global', '效率工具', 'Can a 15yr old compete against vibecoding giants', ARRAY['Vibe Coding']::text[], 'ruturajishere', 'Show HN', 'https://www.lunaar.online', '自动发现自 Show HN（原帖热度 3，链接检测 HTTP 200，响应 789ms）。原帖：https://news.ycombinator.com/item?id=50875705', '新发现候选', false, 1, 'pending', true, false, '2026-12-13')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-memowagon-share-local-project-hi-dr7x9', 'MemoWagon – Share local project history across Claude Code and Codex', 'App', 'Global', '效率工具', 'MemoWagon – Share local project history across Claude Code and Codex', ARRAY['Claude Code', 'Claude', 'Codex']::text[], 'bruce60108', 'Show HN', 'https://github.com/bruce601080102/MemoWagon', '自动发现自 Show HN（原帖热度 3，链接检测 HTTP 200，响应 646ms）。原帖：https://news.ycombinator.com/item?id=51089691', '新发现候选', false, 1, 'pending', true, false, '2026-12-28')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-mict-a-nix-bundle-of-tools-for-c-84pl7', 'Mict – A Nix bundle of tools for code tracing and network control', 'App', 'Global', '开发与安全', 'Mict – A Nix bundle of tools for code tracing and network control', ARRAY['Vibe Coding']::text[], 'Crux_xurC', 'Show HN', 'https://github.com/Crux-xurC/mict', '自动发现自 Show HN（原帖热度 2，链接检测 HTTP 200，响应 506ms）。原帖：https://news.ycombinator.com/item?id=50884807', '新发现候选', false, 1, 'pending', true, false, '2026-12-14')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-water-marbling-in-the-browser-op-ddw2e', 'Water Marbling in the Browser (open source)', 'Indie Game', 'Global', '游戏', 'Water Marbling in the Browser (open source)', ARRAY['Claude', 'Gemini']::text[], 'apocope', 'Show HN', 'https://marbler.corporateshill.com/welcome', '自动发现自 Show HN（原帖热度 2，链接检测 HTTP 200，响应 447ms）。原帖：https://news.ycombinator.com/item?id=51088408', '新发现候选', false, 1, 'pending', true, false, '2026-12-28')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-stylus-agentic-vector-graphics-e-mztd6', 'Stylus – agentic vector graphics editor', 'App', 'Global', '开发与安全', 'Stylus – agentic vector graphics editor', ARRAY['Claude', 'Cursor', 'Codex']::text[], 'chris-tsang', 'Show HN', 'https://stylus.dev', '自动发现自 Show HN（原帖热度 2，链接检测 HTTP 200，响应 147ms）。原帖：https://news.ycombinator.com/item?id=51039976', '新发现候选', false, 1, 'pending', true, false, '2026-12-24')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-connect-your-saved-links-pdfs-an-rfas5', 'Connect your saved links, PDFs, and notes to Claude and Cursor via MCP', 'App', 'Global', '开发与安全', 'Connect your saved links, PDFs, and notes to Claude and Cursor via MCP', ARRAY['Claude', 'Cursor']::text[], 'panchamkhaitan', 'Show HN', 'https://sunchay.com/features/mcp', '自动发现自 Show HN（原帖热度 2，链接检测 HTTP 200，响应 631ms）。原帖：https://news.ycombinator.com/item?id=50941164', '新发现候选', false, 1, 'pending', true, false, '2026-12-17')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-dormouse-mux-for-terminals-and-b-d19al', 'Dormouse – Mux for Terminals and Browsers', 'App', 'Global', '效率工具', 'Dormouse – Mux for Terminals and Browsers', ARRAY['Claude', 'Codex']::text[], 'etwigg', 'Show HN', 'https://dormouse.sh/tools', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 808ms）。原帖：https://news.ycombinator.com/item?id=50940882', '新发现候选', false, 1, 'pending', true, false, '2026-12-17')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-widget-remote-for-roku-cgbgy', 'Widget Remote for Roku', 'App', 'Global', '开发与安全', 'Widget Remote for Roku', ARRAY['Vibe Coding']::text[], 'mzagaja', 'Show HN', 'https://apps.apple.com/us/app/widget-remote-for-roku/id6829101991', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 493ms）。原帖：https://news.ycombinator.com/item?id=50803236', '新发现候选', false, 1, 'pending', true, false, '2026-12-08')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-wagyard-ios-game-95k2k', 'Wagyard iOS Game', 'Indie Game', 'Global', '游戏', 'Wagyard iOS Game', ARRAY['Claude']::text[], 'advpetc', 'Show HN', 'https://testflight.apple.com/join/AcPyvJ69', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 402ms）。原帖：https://news.ycombinator.com/item?id=51095080', '新发现候选', false, 1, 'pending', true, false, '2026-12-28')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-kivwick-floating-ai-desktop-assi-kpkdn', 'Kivwick – Floating AI desktop assistant for Windows', 'App', 'Global', '创意设计', 'Kivwick – Floating AI desktop assistant for Windows', ARRAY['Claude', 'Gemini']::text[], 'ankitksinghhh', 'Show HN', 'https://kivwick.in', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 354ms）。原帖：https://news.ycombinator.com/item?id=51091520', '新发现候选', false, 1, 'pending', true, false, '2026-12-28')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-webhealth-audit-a-url-get-fixes--vd6ug', 'WebHealth – audit a URL, get fixes to paste into Claude or Codex', 'App', 'Global', '效率工具', 'WebHealth – audit a URL, get fixes to paste into Claude or Codex', ARRAY['Claude', 'Codex']::text[], 'Charlon', 'Show HN', 'https://webhealth.co', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 1064ms）。原帖：https://news.ycombinator.com/item?id=51090563', '新发现候选', false, 1, 'pending', true, false, '2026-12-28')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-i-built-an-mcp-that-finds-jobs-b-asmqq', 'I built an MCP that finds jobs before Google and LinkedIn', 'App', 'Global', '开发与安全', 'I built an MCP that finds jobs before Google and LinkedIn', ARRAY['Claude', 'Codex']::text[], 'beeneeb', 'Show HN', 'https://github.com/elearningplugins/briansjobsearch-mcp', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 679ms）。原帖：https://news.ycombinator.com/item?id=51089748', '新发现候选', false, 1, 'pending', true, false, '2026-12-28')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-four-claude-code-plugins-for-che-44zjz', 'Four Claude Code plugins for checking Node.js project setup docs', 'App', 'Global', '效率工具', 'Four Claude Code plugins for checking Node.js project setup docs', ARRAY['Claude Code', 'Claude']::text[], 'bzucker4', 'Show HN', 'https://github.com/bzucker4/cold-clone-companions', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 774ms）。原帖：https://news.ycombinator.com/item?id=51078813', '新发现候选', false, 1, 'pending', true, false, '2026-12-27')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-i-gave-two-ai-agents-a-computer--ehbbu', 'I gave two AI agents a computer, a budget, and NO TASK for a week', 'App', 'Global', '开发与安全', 'I gave two AI agents a computer, a budget, and NO TASK for a week', ARRAY['Claude']::text[], 'denniscorsi', 'Show HN', 'https://github.com/denniscorsi/free-time', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 581ms）。原帖：https://news.ycombinator.com/item?id=51077773', '新发现候选', false, 1, 'pending', true, false, '2026-12-27')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-pass-decisions-between-ai-agent--twk36', 'Pass decisions between AI agent sessions (Claude Code and Copilot)', 'App', 'Global', 'AI与学习', 'Pass decisions between AI agent sessions (Claude Code and Copilot)', ARRAY['Claude Code', 'Claude']::text[], 'owulveryck', 'Show HN', 'https://github.com/owulveryck/au-courant/blob/e6d118dffe1b3611128a0acd5e6966a5fa4c08f3/docs/assets/demo-claude-copilot.en.webp', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 474ms）。原帖：https://news.ycombinator.com/item?id=51077499', '新发现候选', false, 1, 'pending', true, false, '2026-12-27')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-calvary-canceled-1998-golgotha-3-htizx', 'Calvary: Canceled 1998 Golgotha 3D RTS/action hybrid completed in TTY', 'Indie Game', 'Global', '游戏', 'Calvary: Canceled 1998 Golgotha 3D RTS/action hybrid completed in TTY', ARRAY['Claude Code', 'Claude']::text[], 'sandquist', 'Show HN', 'https://theasciiverse.github.io/calvary', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 570ms）。原帖：https://news.ycombinator.com/item?id=51074418', '新发现候选', false, 1, 'pending', true, false, '2026-12-27')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-moonshi-a-model-trained-for-writ-mr2wd', 'Moonshi – A Model Trained for Writing', 'App', 'Global', '开发与安全', 'Moonshi – A Model Trained for Writing', ARRAY['Claude Code', 'Claude', 'Cursor', 'Codex']::text[], 'abhinavsoni', 'Show HN', 'https://moonshi.ink', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 400ms）。原帖：https://news.ycombinator.com/item?id=50997454', '新发现候选', false, 1, 'pending', true, false, '2026-12-21')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-olivares-ai-a-linux-server-for-a-ijwfh', 'Olivares AI, a Linux server for all the AI and local models', 'App', 'Global', '开发与安全', 'Olivares AI, a Linux server for all the AI and local models', ARRAY['Claude Code', 'Claude', 'Cursor', 'Codex']::text[], 'olivaresai', 'Show HN', 'https://olivares.ai', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 462ms）。原帖：https://news.ycombinator.com/item?id=50991787', '新发现候选', false, 1, 'pending', true, false, '2026-12-21')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-harkstar-event-analytics-and-pus-ee6qs', 'Harkstar – Event analytics and push notifications in one product', 'App', 'Global', '开发与安全', 'Harkstar – Event analytics and push notifications in one product', ARRAY['Claude', 'Cursor']::text[], 'rabbihossain', 'Show HN', 'https://harkstar.com', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 1076ms）。原帖：https://news.ycombinator.com/item?id=50991420', '新发现候选', false, 1, 'pending', true, false, '2026-12-21')
on conflict (id) do nothing;

insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values ('auto-peiltrail-mac-app-to-hold-cmd-fo-m9tmk', 'PeilTrail – Mac app to hold Cmd for a fading pixel cursor trail', 'App', 'Global', '创意设计', 'PeilTrail – Mac app to hold Cmd for a fading pixel cursor trail', ARRAY['Cursor']::text[], 'gidrono', 'Show HN', 'https://github.com/Gidrono/PeilTrail', '自动发现自 Show HN（原帖热度 1，链接检测 HTTP 200，响应 699ms）。原帖：https://news.ycombinator.com/item?id=50938835', '新发现候选', false, 1, 'pending', true, false, '2026-12-17')
on conflict (id) do nothing;
