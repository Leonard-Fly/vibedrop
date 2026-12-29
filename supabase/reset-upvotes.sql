-- 把点赞数重置为真实投票记录的数量，去掉早期写入的初始热度值。
-- 在 Supabase SQL Editor 中完整运行一次；可重复运行，不会删除任何真实点赞。
begin;

-- 重算期间暂停新的点赞写入，避免漏算
lock table public.project_upvotes in share mode;

update public.projects p
set upvotes = (select count(*) from public.project_upvotes v where v.project_id = p.id);

-- 新投稿从 0 票开始
alter table public.projects alter column upvotes set default 0;

drop policy if exists "Public can submit pending projects" on public.projects;
create policy "Public can submit pending projects"
  on public.projects
  for insert
  to anon, authenticated
  with check (
    status = 'pending'
    and featured = false
    and upvotes in (0, 1) -- 1 仅用于兼容访客浏览器里缓存的旧页面
    and hygiene_live_checked = true
    and hygiene_safe_checked = true
    and url ~ '^https?://'
  );

commit;

-- 查看结果：总票数应等于真实投票记录数
select count(*) as projects,
       sum(upvotes) as total_upvotes,
       (select count(*) from public.project_upvotes) as real_votes
from public.projects;
