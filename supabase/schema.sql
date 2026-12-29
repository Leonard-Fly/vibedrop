-- ============================================================================
-- VibeDrop (vibe.recodot.app) — Supabase 建表与严格 RLS 安全策略
-- 在 Supabase Dashboard -> SQL Editor 中完整运行本脚本
-- ============================================================================

-- 1. 作品主表
create table if not exists public.projects (
  id text primary key,
  name text not null check (char_length(trim(name)) between 1 and 100),
  type text not null check (type in ('App', 'Indie Game')),
  region text not null check (region in ('CN', 'Global')),
  category text not null check (category in ('游戏', '创意设计', '效率工具', '开发与安全', '生活与出行', 'AI与学习')),
  pitch text not null check (char_length(trim(pitch)) between 1 and 240),
  stack text[] not null default '{}',
  creator text not null check (char_length(trim(creator)) between 1 and 80),
  source text not null default '自主上架' check (char_length(trim(source)) between 1 and 40),
  url text not null check (url ~ '^https?://'),
  story text not null default '' check (char_length(story) <= 600),
  badge text default '新上架作品' check (badge is null or char_length(badge) <= 40),
  featured boolean not null default false,
  upvotes integer not null default 0 check (upvotes >= 0),
  status text not null default 'pending' check (status in ('pending', 'approved', 'rejected')),
  hygiene_live_checked boolean not null default false,
  hygiene_safe_checked boolean not null default false,
  added_at date not null default current_date,
  created_at timestamptz not null default now()
);

create index if not exists idx_projects_status_upvotes
  on public.projects (status, featured desc, upvotes desc, added_at desc);

-- 2. 点赞去重记录表（禁止前端直接读写，仅通过下方安全 RPC 操作）
create table if not exists public.project_upvotes (
  project_id text not null references public.projects(id) on delete cascade,
  voter_token text not null check (char_length(voter_token) between 16 and 64),
  created_at timestamptz not null default now(),
  primary key (project_id, voter_token)
);

-- 3. 启用行级安全（RLS）—— 默认拒绝一切未授权访问
alter table public.projects enable row level security;
alter table public.project_upvotes enable row level security;

-- 清理旧策略（支持重复执行脚本）
drop policy if exists "Public can read approved projects" on public.projects;
drop policy if exists "Public can submit pending projects" on public.projects;

-- 策略 A：任何人只能读取已审核通过（approved）的作品，无法偷看待审或拒绝记录
create policy "Public can read approved projects"
  on public.projects
  for select
  to anon, authenticated
  using (status = 'approved');

-- 策略 B：允许匿名访客自主投稿，但强制锁定：
--   1) 必须进入 pending 待审核（防垃圾广告直接刷屏）
--   2) featured 必须为 false（防伪造官方精选）
--   3) upvotes 必须从 0 开始（防刷票；暂时允许 1，兼容访客浏览器里缓存的旧页面）
--   4) 必须勾选两项上架健康自检
-- 注：如果你冷启动初期想“免审即发”，把下方 status = 'pending' 改为 status = 'approved' 即可
create policy "Public can submit pending projects"
  on public.projects
  for insert
  to anon, authenticated
  with check (
    status = 'pending'
    and featured = false
    and upvotes in (0, 1)
    and hygiene_live_checked = true
    and hygiene_safe_checked = true
    and url ~ '^https?://'
  );

-- 注意：故意不为 anon/authenticated 创建 UPDATE 或 DELETE 策略，防止篡改或删库！
-- project_upvotes 表不创建任何 anon 策略，彻底隔绝外部直接遍历投票者 token。

-- 4. 原子化安全点赞 RPC（前端只允许调用此函数，不能直接 UPDATE upvotes 字段）
create or replace function public.toggle_project_upvote(
  p_project_id text,
  p_voter_token text
)
returns jsonb
language plpgsql
security definer
set search_path = public
as $$
declare
  v_exists boolean;
  v_new_count integer;
begin
  if p_voter_token is null or char_length(p_voter_token) < 16 or char_length(p_voter_token) > 64 then
    raise exception 'Invalid voter token';
  end if;

  -- 只允许对已上架（approved）的作品点赞
  if not exists (
    select 1 from public.projects where id = p_project_id and status = 'approved'
  ) then
    raise exception 'Project not found or not approved';
  end if;

  select exists (
    select 1 from public.project_upvotes
    where project_id = p_project_id and voter_token = p_voter_token
  ) into v_exists;

  if v_exists then
    delete from public.project_upvotes
    where project_id = p_project_id and voter_token = p_voter_token;

    update public.projects
    set upvotes = greatest(0, upvotes - 1)
    where id = p_project_id
    returning upvotes into v_new_count;

    return jsonb_build_object('upvoted', false, 'upvotes', v_new_count);
  else
    insert into public.project_upvotes (project_id, voter_token)
    values (p_project_id, p_voter_token)
    on conflict do nothing;

    update public.projects
    set upvotes = upvotes + 1
    where id = p_project_id
    returning upvotes into v_new_count;

    return jsonb_build_object('upvoted', true, 'upvotes', v_new_count);
  end if;
end;
$$;

revoke all on function public.toggle_project_upvote(text, text) from public;
grant execute on function public.toggle_project_upvote(text, text) to anon, authenticated;

-- 5. 访问量统计：按天汇总，只存次数，不存 IP 或任何访客标识
create table if not exists public.site_visits (
  day date primary key,
  visits bigint not null default 0 check (visits >= 0)
);

-- 启用 RLS 且不创建任何策略：前端只能通过下方函数读写
alter table public.site_visits enable row level security;

create or replace function public.track_visit(p_new_visit boolean default false)
returns jsonb
language plpgsql
security definer
set search_path = public
as $$
declare
  v_today date := (now() at time zone 'Asia/Shanghai')::date; -- 以北京时间划分日期
begin
  if p_new_visit then
    insert into public.site_visits as s (day, visits)
    values (v_today, 1)
    on conflict (day) do update set visits = s.visits + 1;
  end if;

  return (
    select jsonb_build_object(
      'total', coalesce(sum(visits), 0),
      'today', coalesce(sum(visits) filter (where day = v_today), 0)
    )
    from public.site_visits
  );
end;
$$;

revoke all on function public.track_visit(boolean) from public;
grant execute on function public.track_visit(boolean) to anon, authenticated;

-- ============================================================================
-- 站长日常审核快捷 SQL（在 Supabase SQL Editor 中按需运行）
-- 查看待审核投稿：
--   select id, name, type, creator, url, stack, created_at from public.projects where status = 'pending' order by created_at desc;
-- 审核通过某条投稿：
--   update public.projects set status = 'approved', badge = '社区精选' where id = '替换为项目id';
-- 查看最近 30 天访问量：
--   select day, visits from public.site_visits order by day desc limit 30;
-- 拒绝某条投稿：
--   update public.projects set status = 'rejected' where id = '替换为项目id';
-- ============================================================================
