-- Supabase SQL Editor'da bir kez çalıştır.
create table if not exists public.sule_scores (
  id bigint generated always as identity primary key,
  player_name text not null check (char_length(player_name) between 2 and 18),
  score integer not null check (score between 0 and 10000000),
  wave integer not null check (wave between 1 and 100000),
  created_at timestamptz not null default now()
);

alter table public.sule_scores enable row level security;
revoke all on table public.sule_scores from anon, authenticated;
grant select, insert on table public.sule_scores to anon, authenticated;

drop policy if exists "Scores are public to read" on public.sule_scores;
create policy "Scores are public to read"
on public.sule_scores for select
to anon, authenticated
using (true);

drop policy if exists "Players can submit valid scores" on public.sule_scores;
create policy "Players can submit valid scores"
on public.sule_scores for insert
to anon, authenticated
with check (
  char_length(player_name) between 2 and 18
  and score between 0 and 10000000
  and wave between 1 and 100000
);
