-- Sunrise Ladder — run once in Supabase → SQL Editor (same project as PYS Open / Sunrise Anniversary).
-- Uses the existing public.pys_is_official() function, so the same official emails can run the ladder.

create table if not exists public.ladder_kv (
  key        text primary key,          -- 'state' (players + games) or 'photo:<playerId>'
  value      jsonb not null,
  rev        integer not null default 0, -- bumps on every save; stops two helpers overwriting each other
  updated_at timestamptz not null default now()
);

alter table public.ladder_kv enable row level security;

drop policy if exists "ladder read"   on public.ladder_kv;
drop policy if exists "ladder insert" on public.ladder_kv;
drop policy if exists "ladder update" on public.ladder_kv;
drop policy if exists "ladder delete" on public.ladder_kv;

create policy "ladder read"   on public.ladder_kv for select using (true);
create policy "ladder insert" on public.ladder_kv for insert to authenticated with check (public.pys_is_official());
create policy "ladder update" on public.ladder_kv for update to authenticated using (public.pys_is_official()) with check (public.pys_is_official());
create policy "ladder delete" on public.ladder_kv for delete to authenticated using (public.pys_is_official());

grant usage on schema public to anon, authenticated;
grant select on public.ladder_kv to anon, authenticated;
grant insert, update, delete on public.ladder_kv to authenticated;

-- Live updates for players' phones and the TV
do $$
begin
  alter publication supabase_realtime add table public.ladder_kv;
exception when duplicate_object then null;
end $$;
