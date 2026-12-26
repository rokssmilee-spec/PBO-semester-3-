# Galeri Foto

Aplikasi Galeri Foto berbasis Flutter yang menggunakan Supabase sebagai backend untuk menyimpan dan mengelola foto.

## 1. Anggota Kelompok

| No | Nama | NIM | Peran |
|---|---|---|---|
| 1 | Mohammad Subkhi | 25090050 | Mahasiswa A |
| 2 | Mohammad Nashiruddin Albani | 25090044 | Mahasiswa B |
| 3 | Tubagus Dwi P | 25090056 | Mahasiswa C |

## 2. Teknologi yang Digunakan

- Flutter
- Dart
- Supabase
- GitHub

## 3. Cara Setup Supabase

1. Buat project baru di Supabase.
2. Buka bagian Project Settings.
3. Pilih menu API.
4. Salin Project URL dan Anon Key.
5. Masukkan konfigurasi ke file `env.json`.

## 4. Konfigurasi env.json

Buat file `env.json` pada folder utama proyek.

Contoh isi konfigurasi:

```json
{
  "SUPABASE_URL": "URL_SUPABASE_KAMU",
  "SUPABASE_ANON_KEY": "ANON_KEY_SUPABASE_KAMU"
}
```

Ganti nilai tersebut dengan URL dan Anon Key dari project Supabase.

Jangan membagikan Service Role Key atau kunci rahasia ke publik.

## 5. Cara Menjalankan Aplikasi

1. Pastikan Flutter sudah terinstal.
2. Buka folder proyek.
3. Jalankan perintah:

```bash
flutter pub get
```

4. Pastikan file `env.json` sudah tersedia dan sesuai konfigurasi proyek.
5. Jalankan aplikasi menggunakan perintah:

```bash
flutter run
```

## 6. Struktur Folder

```text
lib/
├── models/
├── services/
├── pages/
└── app_info.dart
```

