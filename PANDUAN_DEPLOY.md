# Panduan Deploy **innoecie** ke Cloud + iPhone PWA

Semua layanan yang dipakai di bawah ini **gratis** untuk pemakaian keluarga (Adit & Dinda).

---

## Langkah 1 — Buat Database Gratis di Supabase

1. Buka [supabase.com](https://supabase.com), klik **Start your project**, login pakai akun Google/GitHub.
2. Klik **New Project**:
   - **Name**: `innoecie`
   - **Database Password**: bebas (simpan di catatan pribadi)
   - **Region**: pilih **Southeast Asia (Singapore)** biar cepat dari Indonesia.
3. Tunggu ±2 menit sampai project siap.
4. Di menu kiri, klik **SQL Editor** → **New query**.
5. Buka file **`supabase_setup.sql`** dari ZIP ini, copy seluruh isinya, paste ke SQL Editor, lalu klik **Run**.

---

## Langkah 2 — Sambungkan Aplikasi ke Supabase

1. Di Supabase, buka menu kiri **Project Settings** → **API** (atau **Data API**).
2. Copy dua nilai ini:
   - **Project URL** (contoh: `https://xyzabc.supabase.co`)
   - **anon / public key** (string panjang berawalan `eyJ...`)
3. Buka file **`supabase-config.js`** pakai Notepad / TextEdit / VS Code, lalu tempel di dalam tanda kutip:
   ```js
   window.INNOECIE_CLOUD = {
     SUPABASE_URL: 'https://xyzabc.supabase.co',
     SUPABASE_ANON_KEY: 'eyJ...',
     ROW_ID: 'innoecie_main',
     SYNC_INTERVAL_MS: 25000
   };
   ```
4. Simpan file **`supabase-config.js`**.

> **Catatan:** Jangan lupa cek indikator kecil di sebelah bulan pada header **innoecie**—kalau sudah terhubung ke cloud, tulisannya otomatis berubah jadi **`Cloud OK`**.

---

## Langkah 3 — Upload & Online-kan (HTTPS Gratis) di Vercel

Cara paling gampang tanpa terminal:

1. Buat repository baru di [github.com](https://github.com) (set ke **Private** biar aman).
2. Klik **uploading an existing file**, lalu drag & drop **semua isi folder ini**:
   - `index.html`
   - `manifest.json`
   - `sw.js`
   - `supabase-config.js`
   - folder `icons/`
3. Klik **Commit changes**.
4. Buka [vercel.com](https://vercel.com), login pakai akun GitHub.
5. Klik **Add New... → Project** → pilih repo `innoecie` → klik **Deploy**.
6. Dalam ±30 detik kamu dapat link resmi `https://innoecie-xxx.vercel.app`.

*(Alternatif lebih instan: drag & drop folder ini langsung ke [app.netlify.com/drop](https://app.netlify.com/drop)!)*

---

## Langkah 4 — Pasang **innoecie** di Home Screen iPhone (Adit & Dinda)

1. Buka link HTTPS `https://...vercel.app` di **Safari** (wajib Safari di iPhone).
2. Tap tombol **Share** (ikon kotak dengan panah ke atas di bawah layar).
3. Scroll ke bawah, pilih **Add to Home Screen** (Tambah ke Layar Utama).
4. Pastikan namanya **`innoecie`**, lalu tap **Add**.
5. Selesai! Ikon **in** bakal muncul di Home Screen dan kebuka full-screen kayak aplikasi beneran.

- Login **Adit**: PIN default **`1234`**
- Login **Dinda**: PIN default **`5678`**
- Kode pemulihan jika lupa PIN: **`innoecie`** *(bisa diubah di menu Pengaturan)*

---

## Langkah 5 — (Opsional) Setup **iOS Shortcuts** untuk Catat Cepat

Tabel `quick_entries` sudah otomatis dibuat oleh `supabase_setup.sql`!

1. Buka aplikasi **Shortcuts** di iPhone → **+** (Shortcut baru).
2. Tambahkan aksi **Ask for Input**:
   - `Judul / Keterangan` (Text)
   - `Nominal (Rp)` (Number)
3. Tambahkan aksi **Get Contents of URL**:
   - **URL**: `https://<PROJECT-ID>.supabase.co/rest/v1/quick_entries`
   - **Method**: `POST`
   - **Headers**:
     - `apikey`: *(anon public key kamu)*
     - `Authorization`: `Bearer <anon public key kamu>`
     - `Content-Type`: `application/json`
   - **Request Body** (JSON):
     - `person`: `Adit` (atau `Dinda`)
     - `kind`: `cc`
     - `title`: *(variabel Judul)*
     - `amount`: *(variabel Nominal)*
4. Simpan shortcut sebagai **"Catat innoecie"** (bisa dipasang di Widget Home Screen atau Back Tap iPhone!).

---

## Tips Keamanan
- Karena repository GitHub diset **Private**, hanya kamu yang bisa melihat file config.
- Untuk perlindungan ekstra nanti setelah terbiasa, aktifkan **Supabase Auth (Email/Password)** di Dashboard Supabase.
