-- Academia Bufnițelor 2.0 – Supabase SQL
-- Rulează integral în Supabase Dashboard → SQL Editor.
-- Datele copilului sunt limitate la un pseudonim; fără nume real sau e-mail al copilului.

create extension if not exists pgcrypto;

create table if not exists public.child_profiles (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  display_name text not null default 'Exploratoarea' check (char_length(display_name) <= 30),
  created_at timestamptz not null default now(),
  unique(owner_id)
);

create table if not exists public.learning_events (
  event_id uuid primary key,
  profile_id uuid not null references public.child_profiles(id) on delete cascade,
  event_type text not null check (event_type in ('answer','mission_completed')),
  question_id text,
  topic text,
  correct boolean,
  session_id uuid,
  created_at timestamptz not null default now()
);

create index if not exists learning_events_profile_created_idx
  on public.learning_events(profile_id, created_at);

create table if not exists public.exercise_items (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  content jsonb not null,
  created_at timestamptz not null default now()
);

alter table public.child_profiles enable row level security;
alter table public.learning_events enable row level security;
alter table public.exercise_items enable row level security;

drop policy if exists "Parents manage own child profile" on public.child_profiles;
create policy "Parents manage own child profile" on public.child_profiles
for all to authenticated
using (owner_id = auth.uid())
with check (owner_id = auth.uid());

drop policy if exists "Parents manage events for own profile" on public.learning_events;
create policy "Parents manage events for own profile" on public.learning_events
for all to authenticated
using (exists(select 1 from public.child_profiles p where p.id = profile_id and p.owner_id = auth.uid()))
with check (exists(select 1 from public.child_profiles p where p.id = profile_id and p.owner_id = auth.uid()));

drop policy if exists "Parents manage own exercises" on public.exercise_items;
create policy "Parents manage own exercises" on public.exercise_items
for all to authenticated
using (owner_id = auth.uid())
with check (owner_id = auth.uid());

grant usage on schema public to authenticated;
grant select, insert, update, delete on public.child_profiles to authenticated;
grant select, insert, update, delete on public.learning_events to authenticated;
grant select, insert, update, delete on public.exercise_items to authenticated;
