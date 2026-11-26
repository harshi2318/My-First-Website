-- Run this once in Supabase: SQL Editor > New query > paste > Run

create table if not exists public.posts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  author text not null,
  body text not null check (char_length(body) between 1 and 140),
  hue int not null default 260 check (hue between 0 and 360),
  created_at timestamptz not null default now()
);

alter table public.posts enable row level security;

-- Anyone can read the wall
create policy "read posts" on public.posts
  for select to anon, authenticated using (true);

-- Only signed-in people can post, and only as themselves
create policy "insert own posts" on public.posts
  for insert to authenticated with check (auth.uid() = user_id);

-- You can only delete your own posts
create policy "delete own posts" on public.posts
  for delete to authenticated using (auth.uid() = user_id);

-- Live updates on the wall
alter publication supabase_realtime add table public.posts;
