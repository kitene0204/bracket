-- 대진표 매니저: Supabase(에듀랩) SQL Editor에서 한 번만 실행하세요.
create table if not exists public.bracket_events (
  id         text primary key,
  name       text not null default '',
  sport      text not null default 'badminton',
  format     text not null default 'tournament',
  data       jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.bracket_events enable row level security;

drop policy if exists "bracket_events_anon_all" on public.bracket_events;
create policy "bracket_events_anon_all" on public.bracket_events
  for all to anon, authenticated using (true) with check (true);

grant select, insert, update, delete on public.bracket_events to anon, authenticated;

notify pgrst, 'reload schema';
