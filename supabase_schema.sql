-- 貓咪和室 Neko Tatami：Supabase 資料庫初始化
-- 在 Supabase Dashboard > SQL Editor 貼上並執行。
-- 本版網站可直接以 localStorage 遊玩；以下資料表供日後跨裝置保存玩家進度。

create extension if not exists pgcrypto;

create table if not exists public.neko_players (
  id uuid primary key references auth.users(id) on delete cascade,
  food_count integer not null default 12 check (food_count between 0 and 99),
  last_food_at timestamptz not null default now(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.neko_cat_collection (
  player_id uuid not null references public.neko_players(id) on delete cascade,
  cat_id text not null,
  first_seen_at timestamptz not null default now(),
  primary key (player_id, cat_id)
);

alter table public.neko_players enable row level security;
alter table public.neko_cat_collection enable row level security;

create policy "Players can view own progress"
on public.neko_players for select
using (auth.uid() = id);

create policy "Players can create own progress"
on public.neko_players for insert
with check (auth.uid() = id);

create policy "Players can update own progress"
on public.neko_players for update
using (auth.uid() = id)
with check (auth.uid() = id);

create policy "Players can view own cat collection"
on public.neko_cat_collection for select
using (auth.uid() = player_id);

create policy "Players can collect own cats"
on public.neko_cat_collection for insert
with check (auth.uid() = player_id);

create or replace function public.set_neko_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists trg_neko_players_updated_at on public.neko_players;
create trigger trg_neko_players_updated_at
before update on public.neko_players
for each row execute function public.set_neko_updated_at();
