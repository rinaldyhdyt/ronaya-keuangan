-- Keuangan Ronaya: jalankan sekali di Supabase → SQL Editor.
create table if not exists public.docs (
  path text primary key,
  body jsonb not null,
  updated_at timestamptz not null default now()
);
create table if not exists public.app_admins (
  email text primary key
);

alter table public.docs enable row level security;
alter table public.app_admins enable row level security;

-- Admin hanya bisa melihat barisnya sendiri di daftar admin.
drop policy if exists "admin lihat diri" on public.app_admins;
create policy "admin lihat diri" on public.app_admins
  for select to authenticated using (email = auth.jwt() ->> 'email');

-- Hanya email yang terdaftar di app_admins yang boleh membaca dan menulis data.
drop policy if exists "admin baca" on public.docs;
drop policy if exists "admin tambah" on public.docs;
drop policy if exists "admin ubah" on public.docs;
drop policy if exists "admin hapus" on public.docs;
create policy "admin baca" on public.docs for select to authenticated
  using ((auth.jwt() ->> 'email') in (select email from public.app_admins));
create policy "admin tambah" on public.docs for insert to authenticated
  with check ((auth.jwt() ->> 'email') in (select email from public.app_admins));
create policy "admin ubah" on public.docs for update to authenticated
  using ((auth.jwt() ->> 'email') in (select email from public.app_admins))
  with check ((auth.jwt() ->> 'email') in (select email from public.app_admins));
create policy "admin hapus" on public.docs for delete to authenticated
  using ((auth.jwt() ->> 'email') in (select email from public.app_admins));

-- Ganti dengan email admin Ronaya (harus sama dengan user yang dibuat di Authentication → Users).
insert into public.app_admins (email) values ('EMAIL_ADMIN@contoh.com') on conflict do nothing;
