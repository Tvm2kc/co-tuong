-- Chạy toàn bộ file này trong Supabase > SQL Editor
create table if not exists public.tables (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  red jsonb,
  black jsonb,
  board text not null,
  turn int not null default 1,
  last jsonb,
  status text not null default 'wait' check (status in ('wait','play','over')),
  result text not null default '',
  tl int not null default 0,
  inc int not null default 0,
  clk jsonb not null,
  v int not null default 0,
  ts timestamptz not null default now()
);

create or replace function public.touch_ts() returns trigger language plpgsql as $$
begin new.ts := now(); return new; end $$;
drop trigger if exists tables_ts on public.tables;
create trigger tables_ts before update on public.tables
  for each row execute function public.touch_ts();

alter table public.tables enable row level security;
drop policy if exists "tables_read"   on public.tables;
drop policy if exists "tables_insert" on public.tables;
drop policy if exists "tables_update" on public.tables;
drop policy if exists "tables_delete" on public.tables;
create policy "tables_read"   on public.tables for select to anon using (true);
create policy "tables_insert" on public.tables for insert to anon with check (true);
create policy "tables_update" on public.tables for update to anon using (true) with check (true);
create policy "tables_delete" on public.tables for delete to anon using (true);

do $$ begin
  alter publication supabase_realtime add table public.tables;
exception when duplicate_object then null; end $$;

-- ===== Chat trong bàn =====
create table if not exists public.messages (
  id bigint generated always as identity primary key,
  table_id uuid not null references public.tables(id) on delete cascade,
  uid text not null,
  name text not null check (char_length(name) between 1 and 20),
  side smallint not null default 0 check (side in (-1,0,1)),
  body text not null check (char_length(body) between 1 and 200),
  ts timestamptz not null default now()
);
create index if not exists messages_table_ts on public.messages (table_id, ts desc);

alter table public.messages enable row level security;
drop policy if exists "messages_read"   on public.messages;
drop policy if exists "messages_insert" on public.messages;
create policy "messages_read"   on public.messages for select to anon using (true);
create policy "messages_insert" on public.messages for insert to anon with check (true);

do $$ begin
  alter publication supabase_realtime add table public.messages;
exception when duplicate_object then null; end $$;

-- (Tùy chọn) tự xóa bàn cũ mỗi ngày, cần bật extension pg_cron:
-- select cron.schedule('xoa-ban-cu','0 3 * * *',$$delete from public.tables where ts < now() - interval '2 days'$$);
