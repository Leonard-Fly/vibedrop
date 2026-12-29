#!/usr/bin/env node
/**
 * VibeDrop 自动作品发现与链接存活检测脚本
 * 数据源：Reddit (r/vibecoding, r/SideProject)、Show HN (Algolia API)、GitHub Public Search API
 * 零外部依赖（需 Node.js >= 18），输出 candidates/latest.json、candidates/latest.md、candidates/import_candidates.sql
 *
 * 用法：
 *   node scripts/discover.mjs
 *   GITHUB_TOKEN=ghp_xxx node scripts/discover.mjs --limit=30
 */

import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT_DIR = path.resolve(__dirname, '..');
const OUT_DIR = path.join(ROOT_DIR, 'candidates');

const USER_AGENT = 'VibeDropDiscoveryBot/1.0 (+https://vibe.recodot.app)';
const TIMEOUT_MS = 8500;
const CONCURRENCY = 6;

const BLOCKED_DOMAINS = [
  'reddit.com', 'redd.it', 'i.redd.it', 'v.redd.it', 'imgur.com',
  'youtube.com', 'youtu.be', 'loom.com', 'vimeo.com', 'twitter.com',
  'x.com', 't.co', 'discord.gg', 'discord.com', 'medium.com',
  'substack.com', 'news.ycombinator.com'
];

function parseArgs() {
  const args = { limit: 25, days: 45, skipCheck: false };
  for (const a of process.argv.slice(2)) {
    if (a.startsWith('--limit=')) args.limit = Math.max(5, Number(a.split('=')[1]) || 25);
    if (a.startsWith('--days=')) args.days = Math.max(7, Number(a.split('=')[1]) || 45);
    if (a === '--skip-check') args.skipCheck = true;
  }
  return args;
}

function normalizeUrl(raw) {
  if (!raw || typeof raw !== 'string') return '';
  let u = raw.trim().replace(/[),.;]+$/, '');
  if (!/^https?:\/\//i.test(u)) return '';
  try {
    const parsed = new URL(u);
    parsed.hash = '';
    for (const k of ['utm_source', 'utm_medium', 'utm_campaign', 'utm_content', 'ref']) {
      parsed.searchParams.delete(k);
    }
    return parsed.toString().replace(/\/$/, '');
  } catch {
    return '';
  }
}

function isBlockedDomain(urlStr) {
  try {
    const host = new URL(urlStr).hostname.toLowerCase().replace(/^www\./, '');
    return BLOCKED_DOMAINS.some((d) => host === d || host.endsWith('.' + d));
  } catch {
    return true;
  }
}

function extractFirstExternalUrl(text) {
  if (!text) return '';
  const matches = text.match(/https?:\/\/[^\s"'<>)\]]+/gi) || [];
  for (const m of matches) {
    const clean = normalizeUrl(m);
    if (clean && !isBlockedDomain(clean)) return clean;
  }
  return '';
}

function loadExistingUrls() {
  const existing = new Set();
  const indexPath = path.join(ROOT_DIR, 'index.html');
  if (fs.existsSync(indexPath)) {
    const html = fs.readFileSync(indexPath, 'utf8');
    const urlMatches = html.matchAll(/url:\s*['"](https?:\/\/[^'"]+)['"]/g);
    for (const m of urlMatches) {
      const norm = normalizeUrl(m[1]);
      if (norm) existing.add(norm.toLowerCase());
    }
  }
  return existing;
}

function detectStack(text) {
  const hay = (text || '').toLowerCase();
  const map = [
    ['Claude Code', /\bclaude\s*code\b/],
    ['Claude', /\bclaude\b/],
    ['Cursor', /\bcursor\b/],
    ['Lovable', /\blovable\b/],
    ['Bolt', /\bbolt(\.new)?\b/],
    ['v0', /\bv0(\.dev)?\b/],
    ['Codex', /\bcodex\b/],
    ['Windsurf', /\bwindsurf\b/],
    ['Gemini', /\bgemini\b/],
    ['Replit', /\breplit\b/],
    ['Three.js', /\bthree\.?js\b/],
    ['Godot', /\bgodot\b/],
    ['Supabase', /\bsupabase\b/]
  ];
  const found = [];
  for (const [label, re] of map) {
    if (re.test(hay)) found.push(label);
  }
  return found.length > 0 ? found : ['Vibe Coding'];
}

function classifyProject(text) {
  const hay = (text || '').toLowerCase();
  const isGame = /\b(game|indie game|roguelike|puzzle|3d game|browser game|simulator|rpg|arcade|multiplayer|webgl|three\.?js|godot|phaser|game jam)\b|游戏|肉鸽|模拟/.test(hay);
  if (isGame) return { type: 'Indie Game', category: '游戏' };
  if (/\b(security|scanner|rls|api|cli|docker|container|devtool|debug|git|sql|sdk|mcp)\b|安全|扫描|开发/.test(hay)) {
    return { type: 'App', category: '开发与安全' };
  }
  if (/\b(design|editor|video|image|photo|pixel|canvas|music|audio|svg|draw|figma|latex|tikz)\b|设计|剪辑|拼图|绘画/.test(hay)) {
    return { type: 'App', category: '创意设计' };
  }
  if (/\b(travel|fitness|habit|health|mood|sleep|food|recipe|finance|budget)\b|旅行|健康|情绪|生活/.test(hay)) {
    return { type: 'App', category: '生活与出行' };
  }
  if (/\b(learn|study|flashcard|quiz|language|research|rag|llm|ai agent|benchmark)\b|学习|知识|评测/.test(hay)) {
    return { type: 'App', category: 'AI与学习' };
  }
  return { type: 'App', category: '效率工具' };
}

async function fetchJson(url, headers = {}) {
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), TIMEOUT_MS);
  try {
    const res = await fetch(url, {
      headers: { 'User-Agent': USER_AGENT, Accept: 'application/json', ...headers },
      signal: controller.signal
    });
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    return await res.json();
  } finally {
    clearTimeout(timer);
  }
}

async function fetchReddit(limit) {
  const endpoints = [
    `https://www.reddit.com/r/vibecoding/hot.json?limit=${limit}`,
    `https://www.reddit.com/r/SideProject/search.json?q=vibe+coding&sort=new&restrict_sr=1&limit=${limit}`
  ];
  const results = [];
  for (const ep of endpoints) {
    try {
      const data = await fetchJson(ep);
      const children = data?.data?.children || [];
      for (const c of children) {
        const p = c?.data;
        if (!p || p.stickied) continue;
        const directUrl = normalizeUrl(p.url_overridden_by_dest || p.url || '');
        const url = (directUrl && !isBlockedDomain(directUrl))
          ? directUrl
          : extractFirstExternalUrl(p.selftext || '');
        if (!url) continue;
        const combined = `${p.title || ''} ${p.selftext || ''}`;
        const cls = classifyProject(combined);
        results.push({
          name: (p.title || '').replace(/^\[.*?\]\s*/, '').slice(0, 90).trim(),
          url,
          source: 'Reddit',
          sourceUrl: `https://www.reddit.com${p.permalink || ''}`,
          creator: p.author ? `u/${p.author}` : 'Reddit 开发者',
          pitch: (p.title || '').slice(0, 200).trim(),
          stack: detectStack(combined),
          type: cls.type,
          category: cls.category,
          region: 'Global',
          popularity: Number(p.ups) || 0,
          discoveredAt: new Date((p.created_utc || Date.now() / 1000) * 1000).toISOString().slice(0, 10)
        });
      }
    } catch (err) {
      console.warn(`[Reddit] 抓取失败 (${ep}): ${err.message}`);
    }
  }
  return results;
}

async function fetchShowHN(limit) {
  const queries = ['vibe coding', 'claude code', 'cursor'];
  const results = [];
  for (const q of queries) {
    const ep = `https://hn.algolia.com/api/v1/search_by_date?tags=show_hn&query=${encodeURIComponent(q)}&hitsPerPage=${Math.ceil(limit / 2)}`;
    try {
      const data = await fetchJson(ep);
      for (const hit of data?.hits || []) {
        const url = normalizeUrl(hit.url || '');
        if (!url || isBlockedDomain(url)) continue;
        const title = (hit.title || '').replace(/^Show HN:\s*/i, '').trim();
        const combined = `${title} ${hit.story_text || ''}`;
        const cls = classifyProject(combined);
        results.push({
          name: title.slice(0, 90),
          url,
          source: 'Show HN',
          sourceUrl: `https://news.ycombinator.com/item?id=${hit.objectID}`,
          creator: hit.author || 'HN Builder',
          pitch: title.slice(0, 200),
          stack: detectStack(combined),
          type: cls.type,
          category: cls.category,
          region: 'Global',
          popularity: Number(hit.points) || 0,
          discoveredAt: (hit.created_at || new Date().toISOString()).slice(0, 10)
        });
      }
    } catch (err) {
      console.warn(`[Show HN] 抓取失败 (${q}): ${err.message}`);
    }
  }
  return results;
}

async function fetchGitHub(limit, days) {
  const since = new Date(Date.now() - days * 86400 * 1000).toISOString().slice(0, 10);
  const query = `("vibe coding" OR "vibe-coded" OR "vibecoding") pushed:>=${since}`;
  const ep = `https://api.github.com/search/repositories?q=${encodeURIComponent(query)}&sort=stars&order=desc&per_page=${limit}`;
  const headers = process.env.GITHUB_TOKEN
    ? { Authorization: `Bearer ${process.env.GITHUB_TOKEN}` }
    : {};
  const results = [];
  try {
    const data = await fetchJson(ep, headers);
    for (const repo of data?.items || []) {
      const liveUrl = normalizeUrl(repo.homepage || '');
      const url = (liveUrl && !isBlockedDomain(liveUrl)) ? liveUrl : normalizeUrl(repo.html_url);
      if (!url) continue;
      const combined = `${repo.name} ${repo.description || ''} ${(repo.topics || []).join(' ')}`;
      const cls = classifyProject(combined);
      const isCN = /[\u4e00-\u9fa5]/.test(combined);
      results.push({
        name: repo.name.slice(0, 90),
        url,
        source: 'GitHub',
        sourceUrl: repo.html_url,
        creator: repo.owner?.login || 'GitHub Builder',
        pitch: (repo.description || `${repo.full_name}（GitHub 开源项目）`).slice(0, 200),
        stack: detectStack(combined),
        type: cls.type,
        category: cls.category,
        region: isCN ? 'CN' : 'Global',
        popularity: Number(repo.stargazers_count) || 0,
        discoveredAt: (repo.pushed_at || new Date().toISOString()).slice(0, 10)
      });
    }
  } catch (err) {
    console.warn(`[GitHub] 抓取失败: ${err.message}`);
  }
  return results;
}

async function checkUrlHealth(url) {
  const start = Date.now();
  const attempt = async (method) => {
    const controller = new AbortController();
    const timer = setTimeout(() => controller.abort(), TIMEOUT_MS);
    try {
      const res = await fetch(url, {
        method,
        redirect: 'follow',
        headers: { 'User-Agent': USER_AGENT },
        signal: controller.signal
      });
      let pageTitle = '';
      if (method === 'GET' && res.ok) {
        const ct = res.headers.get('content-type') || '';
        if (ct.includes('text/html')) {
          const text = (await res.text()).slice(0, 8192);
          const tm = text.match(/<title[^>]*>([^<]{1,120})<\/title>/i);
          if (tm) pageTitle = tm[1].replace(/\s+/g, ' ').trim();
        }
      }
      return {
        alive: res.status >= 200 && res.status < 400,
        httpStatus: res.status,
        finalUrl: res.url || url,
        responseMs: Date.now() - start,
        pageTitle
      };
    } finally {
      clearTimeout(timer);
    }
  };

  try {
    const head = await attempt('HEAD');
    if (head.alive) return head;
    if (head.httpStatus === 405 || head.httpStatus === 403 || head.httpStatus === 400) {
      return await attempt('GET');
    }
    return head;
  } catch {
    try {
      return await attempt('GET');
    } catch (err) {
      return {
        alive: false,
        httpStatus: 0,
        finalUrl: url,
        responseMs: Date.now() - start,
        error: err.name === 'AbortError' ? 'Timeout' : err.message
      };
    }
  }
}

async function mapWithConcurrency(items, worker, concurrency) {
  const out = new Array(items.length);
  let idx = 0;
  const runners = Array.from({ length: Math.min(concurrency, items.length) }, async () => {
    while (idx < items.length) {
      const current = idx++;
      out[current] = await worker(items[current], current);
    }
  });
  await Promise.all(runners);
  return out;
}

function slugifyId(name, url) {
  const base = (name || 'item')
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')
    .slice(0, 32) || 'vibe';
  let hash = 0;
  for (let i = 0; i < url.length; i++) hash = ((hash << 5) - hash + url.charCodeAt(i)) | 0;
  return `auto-${base}-${Math.abs(hash).toString(36).slice(0, 5)}`;
}

function sqlEsc(s) {
  return "'" + String(s ?? '').replace(/'/g, "''") + "'";
}

function writeOutputs(aliveItems, deadCount, skippedCount) {
  fs.mkdirSync(OUT_DIR, { recursive: true });
  const nowIso = new Date().toISOString();

  fs.writeFileSync(
    path.join(OUT_DIR, 'latest.json'),
    JSON.stringify({
      generatedAt: nowIso,
      aliveCount: aliveItems.length,
      deadCount,
      skippedAlreadyListed: skippedCount,
      items: aliveItems
    }, null, 2),
    'utf8'
  );

  const md = [
    `# VibeDrop 自动发现候选清单`,
    ``,
    `- 生成时间：\`${nowIso}\``,
    `- 存活候选：**${aliveItems.length}** 款 ｜ 死链过滤：${deadCount} 款 ｜ 已收录跳过：${skippedCount} 款`,
    ``,
    `| 作品名 | 类型 | 分类 | AI 工具栈 | 来源 | 热度 | HTTP / 耗时 | 链接 |`,
    `| :--- | :--- | :--- | :--- | :--- | ---: | :--- | :--- |`,
    ...aliveItems.map((it) => {
      const safeName = it.name.replace(/\|/g, ' ');
      const stackStr = it.stack.slice(0, 3).join(', ');
      return `| ${safeName} | ${it.type === 'Indie Game' ? '独立游戏' : 'App'} | ${it.category} | ${stackStr} | [${it.source}](${it.sourceUrl}) | ${it.popularity} | ${it.health.httpStatus} (${it.health.responseMs}ms) | [直达](${it.url}) |`;
    }),
    ``
  ].join('\n');
  fs.writeFileSync(path.join(OUT_DIR, 'latest.md'), md, 'utf8');

  const sqlLines = [
    `-- VibeDrop 自动发现候选导入 SQL (${nowIso})`,
    `-- 默认以 status = 'pending' 导入，核验后在 Supabase Table Editor 改为 'approved' 即可全站展示`,
    ``
  ];
  for (const it of aliveItems) {
    const id = slugifyId(it.name, it.url);
    const stackSql = `ARRAY[${it.stack.map(sqlEsc).join(', ')}]::text[]`;
    const story = `自动发现自 ${it.source}（原帖热度 ${it.popularity}，链接检测 HTTP ${it.health.httpStatus}，响应 ${it.health.responseMs}ms）。原帖：${it.sourceUrl}`;
    sqlLines.push(
`insert into public.projects (id, name, type, region, category, pitch, stack, creator, source, url, story, badge, featured, upvotes, status, hygiene_live_checked, hygiene_safe_checked, added_at)
values (${sqlEsc(id)}, ${sqlEsc(it.name)}, ${sqlEsc(it.type)}, ${sqlEsc(it.region)}, ${sqlEsc(it.category)}, ${sqlEsc(it.pitch)}, ${stackSql}, ${sqlEsc(it.creator)}, ${sqlEsc(it.source)}, ${sqlEsc(it.url)}, ${sqlEsc(story.slice(0, 580))}, '新发现候选', false, 1, 'pending', true, false, ${sqlEsc(it.discoveredAt)})
on conflict (id) do nothing;`
    );
  }
  fs.writeFileSync(path.join(OUT_DIR, 'import_candidates.sql'), sqlLines.join('\n\n') + '\n', 'utf8');
}

async function main() {
  const args = parseArgs();
  console.log(`开始扫描 Reddit / Show HN / GitHub（每源上限 ${args.limit} 条，近 ${args.days} 天）...`);

  const existingUrls = loadExistingUrls();
  const [reddit, hn, github] = await Promise.all([
    fetchReddit(args.limit),
    fetchShowHN(args.limit),
    fetchGitHub(args.limit, args.days)
  ]);

  const rawAll = [...reddit, ...hn, ...github];
  const seen = new Set();
  const unique = [];
  let skippedCount = 0;

  for (const item of rawAll) {
    const key = item.url.toLowerCase();
    if (existingUrls.has(key)) {
      skippedCount++;
      continue;
    }
    if (seen.has(key)) continue;
    seen.add(key);
    unique.push(item);
  }

  console.log(`共抓到 ${rawAll.length} 条，去重后 ${unique.length} 条新候选（跳过已收录 ${skippedCount} 条）。开始存活检测...`);

  const checked = args.skipCheck
    ? unique.map((it) => ({ ...it, health: { alive: true, httpStatus: 200, responseMs: 0 } }))
    : await mapWithConcurrency(
        unique,
        async (it) => ({ ...it, health: await checkUrlHealth(it.url) }),
        CONCURRENCY
      );

  const aliveItems = checked
    .filter((it) => it.health.alive)
    .sort((a, b) => (b.popularity || 0) - (a.popularity || 0));
  const deadCount = checked.length - aliveItems.length;

  writeOutputs(aliveItems, deadCount, skippedCount);
  console.log(`完成！存活候选 ${aliveItems.length} 款，已过滤死链 ${deadCount} 款。`);
  console.log(`输出文件：candidates/latest.md | candidates/latest.json | candidates/import_candidates.sql`);
}

main().catch((err) => {
  console.error('运行异常:', err);
  process.exit(1);
});
