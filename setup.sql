-- Parle! Online-Speicher: im Supabase "SQL Editor" einfügen und "Run" drücken.
create table if not exists public.parle_data (
  user_id    uuid not null default auth.uid() references auth.users on delete cascade,
  id         text not null,
  data       jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);
alter table public.parle_data enable row level security;
drop policy if exists "eigene Daten" on public.parle_data;
create policy "eigene Daten" on public.parle_data
  for all to authenticated
  using (user_id = auth.uid())
  with check (user_id = auth.uid());

-- Neuere Supabase-Projekte vergeben Tabellenrechte nicht mehr automatisch:
grant select, insert, update, delete on public.parle_data to authenticated;
