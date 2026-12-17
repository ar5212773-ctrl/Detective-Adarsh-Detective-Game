-- Detective Mehul player identity and progress tables.
-- Apply through Supabase migrations / SQL editor. Only authenticated users can access their own rows.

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

revoke all on table public.player_profiles, public.game_progress from anon, public;
grant select, insert, update on table public.player_profiles to authenticated;
grant select, insert, update on table public.game_progress to authenticated;

drop policy if exists "Players can read own profile" on public.player_profiles;
create policy "Players can read own profile"
  on public.player_profiles for select to authenticated
  using ((select auth.uid()) = id);

drop policy if exists "Players can create own profile" on public.player_profiles;
create policy "Players can create own profile"
  on public.player_profiles for insert to authenticated
  with check ((select auth.uid()) = id);

drop policy if exists "Players can update own profile" on public.player_profiles;
create policy "Players can update own profile"
  on public.player_profiles for update to authenticated
  using ((select auth.uid()) = id)
  with check ((select auth.uid()) = id);

drop policy if exists "Players can read own game progress" on public.game_progress;
create policy "Players can read own game progress"
  on public.game_progress for select to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "Players can create own game progress" on public.game_progress;
create policy "Players can create own game progress"
  on public.game_progress for insert to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "Players can update own game progress" on public.game_progress;
create policy "Players can update own game progress"
  on public.game_progress for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
