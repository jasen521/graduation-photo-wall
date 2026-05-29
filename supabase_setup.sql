-- 盛夏硕果·毕业照片星球 Supabase 初始化脚本
-- 使用方法：
-- Supabase Dashboard -> SQL Editor -> New query -> 粘贴本文件全部内容 -> Run
-- 说明：
-- 本版本是“无后台审核，直接上传上墙”方案。任何拿到链接的人都能上传和查看照片。
-- 正式活动建议只在现场二维码/活动群传播链接，并在大屏端保留“暂停接收”开关。

create extension if not exists pgcrypto;

-- 1. 创建照片记录表
create table if not exists public.graduation_photos (
  id uuid primary key default gen_random_uuid(),
  image_path text not null,
  image_url text not null,
  nickname text,
  message text,
  created_at timestamptz not null default now()
);

alter table public.graduation_photos enable row level security;

drop policy if exists "Anyone can view graduation photos" on public.graduation_photos;
drop policy if exists "Anyone can insert graduation photos" on public.graduation_photos;

create policy "Anyone can view graduation photos"
on public.graduation_photos
for select
to anon, authenticated
using (true);

create policy "Anyone can insert graduation photos"
on public.graduation_photos
for insert
to anon, authenticated
with check (
  image_path is not null
  and image_url is not null
  and length(coalesce(nickname, '')) <= 18
  and length(coalesce(message, '')) <= 60
);

-- 2. 创建公开图片桶
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'graduation-photos',
  'graduation-photos',
  true,
  10485760,
  array['image/jpeg', 'image/png', 'image/webp']
)
on conflict (id) do update
set public = true,
    file_size_limit = 10485760,
    allowed_mime_types = array['image/jpeg', 'image/png', 'image/webp'];

-- 3. 图片桶读写策略
drop policy if exists "Public can upload graduation photos" on storage.objects;
drop policy if exists "Public can read graduation photos" on storage.objects;

create policy "Public can upload graduation photos"
on storage.objects
for insert
to anon, authenticated
with check (
  bucket_id = 'graduation-photos'
  and (storage.foldername(name))[1] = 'public'
);

create policy "Public can read graduation photos"
on storage.objects
for select
to anon, authenticated
using (bucket_id = 'graduation-photos');

-- 4. 开启 Realtime 监听
do $$
begin
  alter publication supabase_realtime add table public.graduation_photos;
exception
  when duplicate_object then null;
  when undefined_object then null;
end $$;

-- 5. 可选：活动结束后如需清空测试数据，可手动运行：
-- delete from public.graduation_photos;
