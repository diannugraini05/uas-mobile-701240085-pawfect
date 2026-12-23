# Black-Box Testing Pawfect

Perangkat uji: vivo 1820, Android 8.1.0 (API 27), memakai APK release `Pawfect_701240085_v1.0.0.apk`.

Isi kolom **Hasil nyata** dan **Status** (Berhasil / Gagal) setelah mencoba tiap skenario di HP.

## A. Akun dan Login

| No | Skenario | Data uji | Hasil yang diharapkan | Hasil nyata | Status |
|---|---|---|---|---|---|
| 1 | Login pelanggan valid | Akun pelanggan yang sudah didaftarkan | Masuk ke beranda, peran pelanggan | | |
| 2 | Login pemilik toko valid | toko@pawfect.com / toko123 | Masuk ke beranda, peran pemilik | | |
| 3 | Login password salah | Email benar, password salah | Muncul pesan "Email atau password salah" | | |
| 4 | Login kolom kosong | Email dan password dikosongkan | Muncul pesan "wajib diisi" | | |
| 5 | Daftar akun valid | Nama, email baru, HP 10 digit angka, password 6 karakter | Akun dibuat dan langsung masuk sebagai pelanggan | | |
| 6 | Daftar email sudah terdaftar | Email yang sama dengan akun lain | Muncul pesan "Email sudah terdaftar" | | |
| 7 | Daftar format email salah | `abc` tanpa @ | Muncul pesan "Format email tidak valid" | | |
| 8 | Daftar password pendek | Password 3 karakter | Muncul pesan "Password minimal 6 karakter" | | |
| 9 | Daftar nomor HP berisi huruf | `0812abc` | Muncul pesan "Nomor HP 9-15 digit angka" | | |
| 10 | Logout | Tab Profil, tombol Keluar | Kembali ke layar login | | |

## B. Data Hewan

| No | Skenario | Data uji | Hasil yang diharapkan | Hasil nyata | Status |
|---|---|---|---|---|---|
| 11 | Tambah hewan valid | Moni, Kucing, Jantan, 2 tahun, 3.0 kg | Hewan muncul di daftar | | |
| 12 | Tambah hewan nama kosong | Nama dikosongkan | Muncul pesan nama minimal 2 karakter | | |
| 13 | Usia bukan angka | `abc` | Muncul pesan "Usia wajib berupa angka" | | |
| 14 | Berat di luar batas | `0` dan `150` | Muncul pesan "Berat harus 0.1-100 kg" | | |
| 15 | Edit hewan | Ubah berat jadi 3.5 kg | Detail hewan menampilkan data baru | | |
| 16 | Hapus hewan dikonfirmasi | Tekan Hapus lalu Hapus | Hewan hilang dari daftar | | |
| 17 | Hapus hewan dibatalkan | Tekan Hapus lalu Batal | Hewan tetap ada | | |
| 18 | Cari hewan ditemukan | Ketik sebagian nama hewan | Daftar menyempit sesuai kata kunci | | |
| 19 | Cari hewan tidak ditemukan | Ketik `zzz` | Muncul "Tidak ditemukan" | | |
| 20 | Daftar hewan kosong | Akun pelanggan baru | Muncul "Belum ada hewan" | | |

## C. Jadwal Perawatan

| No | Skenario | Data uji | Hasil yang diharapkan | Hasil nyata | Status |
|---|---|---|---|---|---|
| 21 | Tambah jadwal valid | Hewan, Grooming, tanggal besok, jam 09.00 | Jadwal muncul dengan status Terjadwal | | |
| 22 | Tambah jadwal tanpa tanggal | Tanggal tidak dipilih | Muncul pesan "Tanggal wajib dipilih" | | |
| 23 | Tambah jadwal waktu lewat | Tanggal hari ini, jam yang sudah lewat | Muncul pesan "Waktu jadwal sudah lewat" | | |
| 24 | Pelanggan membatalkan jadwal | Jadwal Terjadwal, Batalkan | Jadwal hilang setelah konfirmasi | | |
| 25 | Toko mengubah status ke Diproses | Login toko, buka jadwal | Status berubah dan label menjadi biru | | |
| 26 | Toko mengubah status ke Selesai | Lanjutan skenario 25 | Jadwal pindah ke tab Riwayat | | |
| 27 | Riwayat tampil di sisi pelanggan | Login pelanggan | Jadwal selesai ada di tab Riwayat | | |
| 28 | Filter jadwal berdasarkan jenis | Pilih chip Mandi | Hanya jadwal Mandi yang tampil | | |
| 29 | Pelanggan hanya melihat jadwalnya | Dua akun pelanggan berbeda | Tiap akun hanya melihat jadwal hewannya | | |
| 30 | Hapus hewan menghapus jadwalnya | Hapus hewan yang punya jadwal | Jadwal hewan itu ikut hilang | | |

## D. Lain-lain

| No | Skenario | Data uji | Hasil yang diharapkan | Hasil nyata | Status |
|---|---|---|---|---|---|
| 31 | Pemilik tidak punya tombol tambah | Login toko, tab Hewan dan Jadwal | Tidak ada tombol Tambah Hewan atau Tambah Jadwal | | |
| 32 | Ringkasan beranda sesuai data | Beranda setelah menambah data | Angka Hewan, Jadwal aktif, dan Selesai sesuai | | |
| 33 | Info Toko | Menu Info Toko di beranda | Alamat, jam buka, dan layanan tampil | | |
| 34 | Nama dan ikon aplikasi | Daftar aplikasi di HP | Nama Pawfect dan ikon cakar pink | | |

## Bug yang Ditemukan dan Perbaikannya

| No | Bug | Penyebab | Perbaikan |
|---|---|---|---|
| 1 | | | |
