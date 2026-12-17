-- Detective Mehul: private player profile and game progress.
-- Apply this file in Supabase Dashboard > SQL Editor.
-- The browser must use only the publishable (or legacy anon) key.
-- Never expose service_role keys in frontend code.

create table if not exists public.player_profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  avatar_url text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.game_progress (
  user_id uuid not null references auth.users(id) on delete cascade,
  case_id text not null,
  save_data jsonb not null default '{}'::jsonb,
  is_completed boolean not null default false,
  updated_at timestamptz not null default now(),
  primary key (user_id, case_id)
);

alter table public.player_profiles enable row level security;
alter table public.game_progress enable row level security;

drop policy if exists "Players can read own profile" on public.player_profiles;
create policy "Players can read own profile"
  on public.player_profiles for select
  using (auth.uid() = id);

drop policy if exists "Players can create own profile" on public.player_profiles;
create policy "Players can create own profile"
  on public.player_profiles for insert
  with check (auth.uid() = id);

drop policy if exists "Players can update own profile" on public.player_profiles;
create policy "Players can update own profile"
  on public.player_profiles for update
  using (auth.uid() = id)
  with check (auth.uid() = id);

drop policy if exists "Players can read own game progress" on public.game_progress;
create policy "Players can read own game progress"
  on public.game_progress for select
  using (auth.uid() = user_id);

drop policy if exists "Players can create own game progress" on public.game_progress;
create policy "Players can create own game progress"
  on public.game_progress for insert
  with check (auth.uid() = user_id);

drop policy if exists "Players can update own game progress" on public.game_progress;
create policy "Players can update own game progress"
  on public.game_progress for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create or replace function public.set_updated_at()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists player_profiles_set_updated_at on public.player_profiles;
create trigger player_profiles_set_updated_at
before update on public.player_profiles
for each row execute function public.set_updated_at();

drop trigger if exists game_progress_set_updated_at on public.game_progress;
create trigger game_progress_set_updated_at
before update on public.game_progress
for each row execute function public.set_updated_at();
