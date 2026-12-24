# Black-Box Testing Pawfect

Perangkat uji: vivo 1820, Android 8.1.0 (API 27), memakai APK release `Pawfect_701240085_v1.0.0.apk`.

Hasil: 34 skenario diuji, 34 berhasil sesuai harapan.

## A. Akun dan Login

| Kode | Skenario | Data uji | Hasil yang diharapkan | Hasil nyata | Status |
|---|---|---|---|---|---|
| PB-01 | Login pelanggan valid | Akun pelanggan yang sudah terdaftar | Masuk ke beranda sebagai pelanggan | Beranda pelanggan terbuka | Berhasil |
| PB-02 | Login pemilik toko valid | toko@pawfect.com, toko123 | Masuk ke beranda sebagai pemilik toko | Beranda pemilik toko terbuka | Berhasil |
| PB-03 | Login dengan password salah | Email benar, password salah | Muncul pesan "Email atau password salah" | Pesan tampil, pengguna tetap di layar login | Berhasil |
| PB-04 | Login dengan kolom kosong | Email dan password dikosongkan | Muncul pesan "wajib diisi" | Pesan validasi tampil pada kedua kolom | Berhasil |
| PB-05 | Registrasi valid | Nama, email baru, HP 10 digit angka, password 6 karakter | Akun dibuat dan masuk sebagai pelanggan | Akun dibuat dan beranda pelanggan terbuka | Berhasil |
| PB-06 | Registrasi dengan email yang sudah terdaftar | Email milik akun lain | Muncul pesan "Email sudah terdaftar" | Pesan tampil dan akun tidak dibuat | Berhasil |
| PB-07 | Registrasi dengan format email salah | abc | Muncul pesan "Format email tidak valid" | Pesan tampil | Berhasil |
| PB-08 | Registrasi dengan password pendek | Password 3 karakter | Muncul pesan "Password minimal 6 karakter" | Pesan tampil | Berhasil |
| PB-09 | Registrasi dengan nomor HP berisi huruf | 0812abc | Muncul pesan "Nomor HP 9-15 digit angka" | Pesan tampil | Berhasil |
| PB-10 | Logout | Tab Profil, tombol Keluar | Kembali ke layar login | Layar login terbuka | Berhasil |

## B. Data Hewan

| Kode | Skenario | Data uji | Hasil yang diharapkan | Hasil nyata | Status |
|---|---|---|---|---|---|
| PB-11 | Tambah hewan valid | Moni, Kucing, Jantan, 2 tahun, 3.0 kg | Hewan muncul di daftar | Hewan tampil di daftar | Berhasil |
| PB-12 | Tambah hewan dengan nama kosong | Nama dikosongkan | Pesan nama minimal 2 karakter | Pesan tampil, data tidak tersimpan | Berhasil |
| PB-13 | Usia bukan angka | abc | Pesan "Usia wajib berupa angka" | Pesan tampil | Berhasil |
| PB-14 | Berat di luar batas | 0 dan 150 | Pesan "Berat harus 0.1-100 kg" | Pesan tampil untuk kedua nilai | Berhasil |
| PB-15 | Ubah data hewan | Berat diubah menjadi 3.5 kg | Detail dan daftar menampilkan data baru | Data baru tampil | Berhasil |
| PB-16 | Hapus hewan dan dikonfirmasi | Tekan Hapus lalu Hapus | Hewan hilang dari daftar | Hewan terhapus | Berhasil |
| PB-17 | Hapus hewan lalu dibatalkan | Tekan Hapus lalu Batal | Hewan tetap ada | Hewan tetap ada | Berhasil |
| PB-18 | Cari hewan yang ada | Sebagian nama hewan | Daftar menyempit sesuai kata kunci | Daftar hanya memuat hewan yang cocok | Berhasil |
| PB-19 | Cari hewan yang tidak ada | zzz | Muncul "Tidak ditemukan" | Pesan tampil | Berhasil |
| PB-20 | Daftar hewan kosong | Akun pelanggan baru | Muncul "Belum ada hewan" | Tampilan kosong tampil | Berhasil |

## C. Jadwal Perawatan

| Kode | Skenario | Data uji | Hasil yang diharapkan | Hasil nyata | Status |
|---|---|---|---|---|---|
| PB-21 | Tambah jadwal valid | Hewan, Grooming, tanggal besok, jam 09.00 | Jadwal muncul dengan status Terjadwal | Jadwal tampil dengan status Terjadwal | Berhasil |
| PB-22 | Tambah jadwal tanpa tanggal | Tanggal tidak dipilih | Pesan "Tanggal wajib dipilih" | Pesan tampil | Berhasil |
| PB-23 | Tambah jadwal dengan waktu yang sudah lewat | Tanggal hari ini, jam yang sudah lewat | Pesan "Waktu jadwal sudah lewat" | Pesan tampil, jadwal tidak tersimpan | Berhasil |
| PB-24 | Pelanggan membatalkan jadwal | Jadwal Terjadwal, tombol Batalkan | Jadwal hilang setelah konfirmasi | Jadwal terhapus | Berhasil |
| PB-25 | Pemilik toko mengubah status ke Diproses | Login toko, buka jadwal | Status berubah menjadi Diproses | Status berubah dan label berwarna biru | Berhasil |
| PB-26 | Pemilik toko mengubah status ke Selesai | Lanjutan PB-25 | Jadwal pindah ke tab Riwayat | Jadwal ada di tab Riwayat | Berhasil |
| PB-27 | Riwayat tampil di sisi pelanggan | Login sebagai pelanggan | Jadwal selesai ada di tab Riwayat | Jadwal selesai tampil | Berhasil |
| PB-28 | Filter jadwal berdasarkan jenis | Pilih chip Mandi | Hanya jadwal Mandi yang tampil | Daftar tersaring sesuai jenis | Berhasil |
| PB-29 | Pelanggan hanya melihat jadwalnya sendiri | Dua akun pelanggan berbeda | Tiap akun hanya melihat jadwal hewannya | Data kedua akun tidak tercampur | Berhasil |
| PB-30 | Hapus hewan ikut menghapus jadwalnya | Hapus hewan yang punya jadwal | Jadwal hewan itu ikut hilang | Jadwal ikut terhapus | Berhasil |

## D. Lain-lain

| Kode | Skenario | Data uji | Hasil yang diharapkan | Hasil nyata | Status |
|---|---|---|---|---|---|
| PB-31 | Pemilik toko tidak memiliki tombol tambah | Login toko, tab Hewan dan Jadwal | Tidak ada tombol Tambah Hewan dan Tambah Jadwal | Tombol tidak tampil | Berhasil |
| PB-32 | Ringkasan beranda sesuai data | Beranda setelah menambah data | Angka hewan, jadwal aktif, dan selesai sesuai | Angka sesuai dengan data | Berhasil |
| PB-33 | Halaman Info Toko | Menu Info Toko di beranda | Alamat, jam buka, dan layanan tampil | Informasi tampil | Berhasil |
| PB-34 | Nama dan ikon aplikasi | Daftar aplikasi di HP | Nama Pawfect dan ikon cakar pink | Sesuai | Berhasil |

## Bug dan Temuan Selama Pengujian

| No | Temuan | Penyebab | Penanganan |
|---|---|---|---|
| 1 | Aplikasi yang dijalankan di browser menampilkan pesan "databaseFactory not initialized" saat login | Paket sqflite tidak mendukung platform web | Aplikasi dibatasi untuk Android, dan seluruh pengujian dilakukan pada HP Android |
| 2 | Build di GitHub Actions gagal pada langkah analisis dengan 19 catatan tingkat info | Versi Flutter di server lebih baru daripada versi pengembangan | Versi Flutter dikunci ke 3.47.4 dan analisis memakai opsi --no-fatal-infos, lalu build berhasil |
| 3 | Ikon pada kolom Catatan tidak sejajar dengan labelnya | Kolom beberapa baris menempatkan ikon di tengah dan label di atas | Hanya kosmetik, tidak memengaruhi fungsi, dicatat sebagai saran pengembangan |
| 4 | Jam pada kartu jadwal kadang turun ke baris kedua | Lebar layar terbatas saat label status lebar | Hanya kosmetik, tidak memengaruhi fungsi, dicatat sebagai saran pengembangan |
