-- =====================================================================
-- GIA PHẢ SỐ HỌ NGUYỄN NGỌC (TAM LỘNG, THỤY HƯNG, THÁI THỤY, THÁI BÌNH CŨ)
-- Script khởi tạo bảng lưu trữ đồng bộ trên Supabase
-- Hướng dẫn: Mở Supabase -> SQL Editor -> New query -> Dán toàn bộ -> Run
-- =====================================================================

create table if not exists public.gia_pha_state (
  id text primary key,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

grant usage on schema public to anon, authenticated;
grant select, insert, update on table public.gia_pha_state to anon, authenticated;

alter table public.gia_pha_state enable row level security;

drop policy if exists "Allow read gia_pha_state" on public.gia_pha_state;
create policy "Allow read gia_pha_state"
  on public.gia_pha_state
  for select
  to anon, authenticated
  using (id = 'ho_nguyen_ngoc_tam_long');

drop policy if exists "Allow insert gia_pha_state" on public.gia_pha_state;
create policy "Allow insert gia_pha_state"
  on public.gia_pha_state
  for insert
  to anon, authenticated
  with check (id = 'ho_nguyen_ngoc_tam_long');

drop policy if exists "Allow update gia_pha_state" on public.gia_pha_state;
create policy "Allow update gia_pha_state"
  on public.gia_pha_state
  for update
  to anon, authenticated
  using (id = 'ho_nguyen_ngoc_tam_long')
  with check (id = 'ho_nguyen_ngoc_tam_long');

notify pgrst, 'reload schema';
