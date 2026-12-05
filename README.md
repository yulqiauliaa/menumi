# Menumi

Aplikasi Android (Flutter + Supabase) untuk merekomendasikan resep dari bahan yang kamu punya,
lalu menyusunnya ke jadwal makan. Tugas Mata Kuliah Mobile Development.

**Alur inti:** masukkan bahan → lihat rekomendasi resep → masukkan ke jadwal makan.

## Fase pengerjaan

1. **Fase 1 – Kerangka dasar & autentikasi** ✅ (isi repo saat ini)
2. Fase 2 – My Ingredients (CRUD bahan) + upload pertama ke closed testing
3. Fase 3 – Resep, Rekomendasi, Meal Plan
4. Fase 4 – Home, penyempurnaan UI, store listing, rilis

Isi Fase 1:
- Struktur folder `lib/` (core, models, services, providers, screens, widgets)
- Koneksi Supabase, tema, navigasi GoRouter dengan proteksi login
- Login, Register, Logout, Hapus Akun (konfirmasi ketik "HAPUS")
- Bottom Navigation: Home · Bahan · Resep · Meal Plan · Profil (Bahan/Resep/Meal Plan masih placeholder)
- Model data semua tabel (dipakai di Fase 2–3)
- Skema database + RLS + fungsi `delete_user()` di `supabase/schema.sql`
- Halaman web Kebijakan Privasi & Hapus Akun di `docs/` (untuk GitHub Pages)

> Proyek ini memakai Flutter 3.47+, jadi widget Material diimpor dari
> `package:material_ui/material_ui.dart`, bukan `package:flutter/material.dart`.

## Setup

### 1. Install dependency

```bash
flutter pub get
```

### 2. Supabase

1. Buat project di https://supabase.com.
2. **SQL Editor** → tempel seluruh isi `supabase/schema.sql` → **Run**.
3. **Authentication > Sign In / Providers > Email**: selama development, matikan **Confirm email**
   supaya user langsung login setelah daftar. Kalau dinyalakan, aplikasi sudah menangani
   (user diminta cek email lalu login).
4. **Project Settings > API** → salin **Project URL** dan **anon public key**.

### 3. Konfigurasi

Salin `env.example.json` menjadi `env.json`, lalu isi nilainya.
`env.json` sudah masuk `.gitignore`, jadi **jangan di-commit**.

```bash
flutter run --dart-define-from-file=env.json
```

Build rilis untuk Google Play:

```bash
flutter build appbundle --dart-define-from-file=env.json
```

### 4. Halaman Kebijakan Privasi & Hapus Akun

1. Ganti teks `GANTI-DENGAN-...` di `docs/privacy.html` dan `docs/hapus-akun.html`.
2. GitHub repo → **Settings > Pages** → Branch `main`, folder `/docs`.
3. Halaman akan tersedia di:
   - https://yulqiauliaa.github.io/menumi/privacy.html
   - https://yulqiauliaa.github.io/menumi/hapus-akun.html

### 5. Sebelum upload pertama ke Google Play

- Ganti `applicationId` di `android/app/build.gradle.kts` dari `com.example.menumi`
  (Google Play menolak `com.example`). **Tidak bisa diubah setelah upload.**
- Pastikan `targetSdk` = 36.
- Buat upload keystore & signing release (simpan di luar repo).

## Checklist uji Fase 1

- [ ] Register dengan email baru → masuk ke Home
- [ ] Login dengan password salah → muncul "Email atau password salah."
- [ ] Tutup lalu buka lagi aplikasi → tetap login
- [ ] Pindah-pindah tab bottom navigation
- [ ] Profil > Kebijakan Privasi → membuka browser
- [ ] Logout → kembali ke Login
- [ ] Hapus Akun → kembali ke Login, dan tidak bisa login lagi dengan akun itu
- [ ] `flutter test` lulus
