-- Trevia Online: perfis individuais persistentes
-- Execute uma vez no Supabase Dashboard > SQL Editor.
create table if not exists public.trv_profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  profile jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.trv_profiles enable row level security;

drop policy if exists "Players can read their own Trevia profile" on public.trv_profiles;
create policy "Players can read their own Trevia profile"
  on public.trv_profiles for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Players can create their own Trevia profile" on public.trv_profiles;
create policy "Players can create their own Trevia profile"
  on public.trv_profiles for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Players can update their own Trevia profile" on public.trv_profiles;
create policy "Players can update their own Trevia profile"
  on public.trv_profiles for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Players can delete their own Trevia profile" on public.trv_profiles;
create policy "Players can delete their own Trevia profile"
  on public.trv_profiles for delete
  to authenticated
  using (auth.uid() = user_id);

grant select, insert, update, delete on public.trv_profiles to authenticated;
