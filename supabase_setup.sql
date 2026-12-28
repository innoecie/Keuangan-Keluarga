-- ============================================================
-- SETUP DATABASE SUPABASE UNTUK INNOECIE
-- Jalankan seluruh isi file ini di:
-- Supabase Dashboard -> SQL Editor -> New query -> Run
-- ============================================================

-- 1. Tabel utama untuk sinkronisasi real-time HP Adit & Dinda
create table if not exists public.app_state (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

-- 2. Tabel catatan cepat (opsional, untuk integrasi iOS Shortcuts)
create table if not exists public.quick_entries (
  id uuid primary key default gen_random_uuid(),
  person text not null default 'Adit',
  kind text not null default 'cc', -- 'cc' | 'budget' | 'fuel' | 'health'
  title text not null,
  amount bigint not null default 0,
  note text,
  processed boolean not null default false,
  created_at timestamptz not null default now()
);

-- Aktifkan RLS & izin akses dasar via anon key
-- Catatan keamanan: untuk pemakaian pribadi keluarga, ini langsung jalan.
-- Jika nanti ingin lebih ketat, bisa upgrade ke Supabase Auth per email.
alter table public.app_state enable row level security;
alter table public.quick_entries enable row level security;

drop policy if exists "Allow family app_state access" on public.app_state;
create policy "Allow family app_state access"
  on public.app_state
  for all
  using (true)
  with check (true);

drop policy if exists "Allow family quick_entries access" on public.quick_entries;
create policy "Allow family quick_entries access"
  on public.quick_entries
  for all
  using (true)
  with check (true);
