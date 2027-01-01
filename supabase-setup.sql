-- Pause: private per-user cloud storage
-- Run this in Supabase Dashboard > SQL Editor.
create table if not exists public.pause_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.pause_data enable row level security;
revoke all on table public.pause_data from anon;
grant select, insert, update on table public.pause_data to authenticated;
drop policy if exists "Users can read their own Pause data" on public.pause_data;
create policy "Users can read their own Pause data"
  on public.pause_data for select to authenticated
  using (auth.uid() = user_id);
drop policy if exists "Users can insert their own Pause data" on public.pause_data;
create policy "Users can insert their own Pause data"
  on public.pause_data for insert to authenticated
  with check (auth.uid() = user_id);
drop policy if exists "Users can update their own Pause data" on public.pause_data;
create policy "Users can update their own Pause data"
  on public.pause_data for update to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
