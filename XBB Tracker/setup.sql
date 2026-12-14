-- Run once in Supabase: SQL Editor > New query > paste > Run.
-- One row per day. The whole day's log is stored as JSON in "data".

create table if not exists public.days (
  id         text primary key,            -- the date, e.g. 2026-12-14
  data       jsonb not null default '{}',
  updated_at timestamptz not null default now()
);

alter table public.days enable row level security;

-- Let the page's public key reach the table (no delete).
grant usage on schema public to anon;
grant select, insert, update on public.days to anon;

-- Anyone holding the page link (it carries the public "anon" key) may read and write.
-- The link is the only lock: do not post it publicly.
drop policy if exists "link holders read"  on public.days;
drop policy if exists "link holders write" on public.days;
drop policy if exists "link holders edit"  on public.days;

create policy "link holders read"  on public.days for select to anon using (true);
create policy "link holders write" on public.days for insert to anon with check (id ~ '^\d{4}-\d{2}-\d{2}$');
create policy "link holders edit"  on public.days for update to anon using (true) with check (id ~ '^\d{4}-\d{2}-\d{2}$');
-- No delete policy: entries cannot be deleted from the page.
