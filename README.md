# Pawfect

Aplikasi mobile Flutter untuk membantu pemilik hewan peliharaan dan toko perawatan hewan mengelola data hewan, jadwal perawatan, dan riwayat perawatan.

> Care Today, Happy Tomorrow

## Masalah yang Diselesaikan

Pemilik hewan peliharaan sering lupa jadwal grooming, mandi, dan vaksinasi, sementara toko perawatan masih mencatat jadwal dan status perawatan secara manual. Pawfect mempertemukan keduanya dalam satu aplikasi: pelanggan mengelola data hewan dan mengajukan jadwal, sedangkan pemilik toko memantau seluruh jadwal dan memperbarui status perawatannya.

## Identitas

| | |
|---|---|
| Nama | Dian Nugraini Syafitri |
| NIM | 701240085 |
| Kelas | SI 5C, Program Studi Sistem Informasi |
| Mata kuliah | Pemrograman Mobile (UAS) |
| Kampus | UIN Sulthan Thaha Saifuddin Jambi |
| Dosen pengampu | Ahmad Nasukha, S.Hum., M.S.I |

## Fitur

**Pelanggan**
- Registrasi dan login dengan validasi form
- Kelola data hewan: tambah, lihat, ubah, hapus (dengan dialog konfirmasi hapus)
- Cari hewan berdasarkan nama atau jenis
- Ajukan jadwal perawatan (grooming, mandi, vaksinasi) dengan pilihan tanggal dan jam
- Lihat jadwal dan riwayat perawatan, serta batalkan jadwal yang belum diproses
- Filter jadwal berdasarkan jenis perawatan
- Beranda berisi ringkasan, jadwal terdekat, dan grafik perawatan per jenis
- Halaman info toko (alamat, jam buka, layanan, dan harga)

**Pemilik toko**
- Melihat seluruh hewan dan jadwal dari semua pelanggan
- Mengubah status perawatan: Terjadwal, Diproses, Selesai
- Menghapus jadwal

Aplikasi juga menangani keadaan memuat (loading), data kosong (empty), dan galat (error).

## Screenshot

| Login | Daftar Akun | Beranda |
|---|---|---|
| ![Login](screenshots/01_login.jpg) | ![Daftar](screenshots/02_daftar.jpg) | ![Beranda](screenshots/03_beranda.jpg) |

| Daftar Hewan | Form Hewan | Jadwal |
|---|---|---|
| ![Hewan](screenshots/04_hewan.jpg) | ![Form Hewan](screenshots/05_form_hewan.jpg) | ![Jadwal](screenshots/06_jadwal.jpg) |

| Form Tambah Jadwal | Riwayat | Profil |
|---|---|---|
| ![Form Jadwal](screenshots/07_form_jadwal.jpg) | ![Riwayat](screenshots/08_riwayat.jpg) | ![Profil](screenshots/09_profil.jpg) |

## Teknologi

- Flutter 3.47.4 dan Dart 3.13.3 (null safety, Material 3)
- Penyimpanan data: SQLite (paket `sqflite`)
- State management: Provider
- Paket pub.dev: `provider`, `sqflite`, `path`, `crypto`, `flutter_launcher_icons` (dev)
- Ikon: bawaan Material Icons. Ikon aplikasi dibuat dengan bantuan AI (Claude).

## Struktur Folder

```
lib/
├── main.dart
├── models/        # AppUser, Pet, Schedule (fromMap/toMap)
├── services/      # DatabaseService (SQLite)
├── providers/     # AuthProvider, PetProvider, ScheduleProvider
├── screens/       # login, register, home, pets/, schedules/, profil, info toko
├── widgets/       # PetCard, ScheduleCard, StatusChip, state views, ringkasan
├── theme/         # AppTheme
└── utils/         # format tanggal dan jam
```

## Cara Menjalankan

1. Pasang Flutter SDK, lalu pastikan `flutter doctor` tidak menampilkan masalah pada Android toolchain.
2. Unduh kode:
   ```
   git clone https://github.com/diannugraini05/uas-mobile-701240085-pawfect.git
   cd uas-mobile-701240085-pawfect
   ```
3. Pasang dependensi:
   ```
   flutter pub get
   ```
4. Sambungkan HP Android (Debugging USB aktif) atau jalankan emulator, lalu:
   ```
   flutter run
   ```

Aplikasi memakai SQLite lokal sehingga tidak butuh konfigurasi Firebase atau API. Aplikasi ini ditujukan untuk Android, bukan untuk dijalankan di browser.

## Akun Uji

| Peran | Email | Password |
|---|---|---|
| Pemilik toko | toko@pawfect.com | toko123 |
| Pelanggan | daftar sendiri lewat tombol **Daftar** | |

## Unduh APK dan Video

- APK release: [Pawfect_701240085_v1.0.0.apk](https://github.com/diannugraini/uas-mobile-701240085-pawfect/releases/tag/v1.0.0) (GitHub Releases, tag `v1.0.0`)
- Video penjelasan: _isi tautan YouTube atau Google Drive di sini_

## Pengujian

- `flutter analyze`: tanpa error
- `flutter test`: widget test layar login dan unit test model
- Uji black-box dan uji APK release di HP: lihat [docs/black-box-testing.md](docs/black-box-testing.md)

## Pemakaian AI

Selama pengembangan, penulis memakai Claude (Anthropic) sebagai alat bantu belajar dan penulisan kode. Rincian bagian yang dibantu AI ada di Lampiran laporan.
