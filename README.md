# Keuangan Ronaya

Aplikasi pembukuan Ronaya untuk TikTok Shop dan Shopee: import file ekspor marketplace, laba rugi per marketplace dan gabungan, produk terlaris, posisi uang, serta pengecekan otomatis. Berjalan di GitHub Pages dengan data tersimpan di Supabase.

## Setup Supabase (sekali saja)

1. Buat project gratis di [supabase.com](https://supabase.com).
2. Buka **SQL Editor**, tempel isi `supabase/schema.sql`, ganti `EMAIL_ADMIN@contoh.com` dengan email admin, lalu **Run**.
3. Buka **Authentication → Users → Add user**, buat user dengan email yang sama dan kata sandi. Centang *Auto Confirm User*.
4. Buka **Authentication → Sign In / Providers**, matikan **Allow new users to sign up** supaya orang lain tidak bisa mendaftar.
5. Buka **Project Settings → API Keys**, salin **publishable key** (atau **anon key** di tab Legacy API Keys) dan **Project URL** ke `config.js`.
6. Di **Authentication → URL Configuration**, isi **Site URL** dengan alamat GitHub Pages aplikasi ini.

## Menambah admin

Buat user di Authentication → Users, lalu jalankan:

```sql
insert into public.app_admins (email) values ('email.baru@contoh.com');
```

## Memindahkan data dari versi claude.ai

Di versi claude.ai buka **Input & master → Pengaturan → Unduh backup**. Lalu di versi GitHub, login dan buka menu yang sama, pilih **Pulihkan dari file**.

## Keamanan

- Kode aplikasi ini tidak berisi data keuangan; semua data ada di Supabase.
- Publishable/anon key boleh publik. Akses data dibatasi Row Level Security: hanya email di tabel `app_admins` yang bisa membaca dan menulis.
