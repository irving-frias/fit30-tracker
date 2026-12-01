-- Fit30 v2 Supabase schema. Run in Supabase SQL Editor.
create table if not exists public.fit30_entries (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  challenge_day integer not null check (challenge_day between 1 and 30),
  entry_date date not null,
  workout_done boolean not null default false,
  body_weight_kg numeric(5,2),
  glucose_before numeric(6,2),
  glucose_after numeric(6,2),
  hydration_ml integer,
  energy integer check (energy between 1 and 5),
  rpe integer check (rpe between 1 and 10),
  feet_checked boolean not null default false,
  symptoms text,
  notes text,
  exercise_data jsonb not null default '[]'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique(user_id, entry_date)
);

alter table public.fit30_entries enable row level security;
create policy "Users read own Fit30 entries" on public.fit30_entries for select using (auth.uid() = user_id);
create policy "Users insert own Fit30 entries" on public.fit30_entries for insert with check (auth.uid() = user_id);
create policy "Users update own Fit30 entries" on public.fit30_entries for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users delete own Fit30 entries" on public.fit30_entries for delete using (auth.uid() = user_id);
create index if not exists fit30_user_date_idx on public.fit30_entries(user_id, entry_date desc);
