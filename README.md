Kasirku Mini 2

Aplikasi Kasir berbasis Flutter yang menggunakan Supabase sebagai backend untuk mengelola data aplikasi.

1. Anggota Kelompok

No| Nama| NIM| Peran
1| Mohammad Subkhi A| 25090050| Mahasiswa A
2| Mohammad Nashiruddin Albani B| 25090044|  Mahasiswa B
3| Tubagus Dwi P  C| 25090056l|  Mahasiswa C

2. Teknologi yang Digunakan

- Flutter
- Dart
- Supabase
- GitHub

3. Cara Setup Supabase

1. Buat project baru di Supabase.
2. Buka bagian Project Settings.
3. Pilih menu API.
4. Salin Project URL dan Anon Key.
5. Masukkan konfigurasi tersebut ke file "env.json".

4. Konfigurasi env.json

Buat file "env.json" pada folder utama proyek.

Isi dengan konfigurasi berikut:

{
  "SUPABASE_URL": "URL_SUPABASE_KAMU",
  "SUPABASE_ANON_KEY": "ANON_KEY_SUPABASE_KAMU"
}

Ganti nilai tersebut dengan URL dan Anon Key dari project Supabase.

Jangan membagikan API key rahasia atau Service Role Key ke publik.

5. Cara Menjalankan Aplikasi

1. Pastikan Flutter sudah terinstal.
2. Buka folder proyek.
3. Jalankan perintah:

flutter pub get

4. Jalankan aplikasi menggunakan konfigurasi "env.json" sesuai pengaturan proyek.
5. Past
