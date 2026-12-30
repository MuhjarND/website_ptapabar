# Modul Dokumen Transparansi

Modul ini mengisi halaman Transparansi yang sudah ada. Tidak ada katalog unduhan atau menu publik baru. Untuk daftar sumber dan data yang masih kurang, lihat [inventaris dokumen SINOVA](inventaris-dokumen-sinova.md).

## Aktivasi di staging

1. Cadangkan database staging, pastikan `php artisan env` dan koneksi database yang aktif bukan lingkungan atau database produksi, lalu jalankan migrasi modul saja:

   ```powershell
   php artisan migrate --path=database/migrations/2026_11_19_000001_create_transparency_documents_table.php
   ```

   Migrasi hanya membuat tabel `transparency_documents` dan membutuhkan tabel `pages` yang sudah ada. Jangan gunakan `migrate:fresh`. Jangan rollback tabel ini jika sudah berisi dokumen, kecuali ada prosedur pemulihan yang disetujui.
2. Arahkan document root web server ke folder Laravel `public`, bukan root proyek. Apache dengan `AllowOverride` yang mengizinkan aturan akses juga mendapat lapisan tambahan dari `storage/app/transparency-documents/.htaccess`. Aturan tersebut tidak berlaku untuk Nginx. Pastikan URL langsung ke folder penyimpanan privat ditolak dan unduhan resmi membaca berkas melalui aplikasi.
3. Akses **Admin > Dokumen Transparansi**. Tambahkan dokumen dan pilih **Renstra** atau **DIPA** pada kategori. Jika salah satu tidak ada, periksa kelompok menu Transparansi di admin Halaman; jangan jalankan ulang seeder utama hanya untuk menambahnya.
4. Masukkan tahun, periode dan versi yang tertera pada berkas, kode anggaran bila relevan, serta catatan sumber internal. Pilih satu sumber: PDF lokal sampai 10 MB atau tautan HTTPS. Batas PHP/web server perlu mengizinkan unggahan tersebut. Gunakan berkas atau tautan yang disetujui unit pemilik, bukan konten dummy.
5. Simpan draf, pilih **Cek Sumber**, lalu **Terbitkan**. Buka halaman Renstra/DIPA tanpa login untuk menguji daftar dan unduhan. **Tarik ke Draf** menyembunyikan entri tanpa menghapus dokumen. Setiap edit mengembalikan entri ke draf. Tautan eksternal yang sudah publik di server asal tidak bisa dicabut dari server tersebut melalui modul ini.

PDF unggahan disimpan di `storage/app/transparency-documents`, di luar disk Laravel `public`. Sertakan folder tersebut dalam backup. Jika halaman tujuan dihapus, dokumen dipertahankan dan tidak dapat diakses publik sampai dipindahkan ke halaman Transparansi yang aktif dan diterbitkan kembali.

## Arsip tahunan dari WordPress

PDF lama serta berkas dan folder Google Drive yang tertanam di halaman laporan masuk ke daftar dokumen dan filter periode tanpa mengubah isi HTML di database. Klik nama berkas untuk membuka popup pratinjau; jika browser tidak bisa menampilkannya, gunakan tautan **Buka di tab baru** atau **Buka di Google Drive**. Folder menampilkan daftar berkas Drive, bukan satu PDF. Jika tahun tidak tertulis, pilih **Tanpa tahun**. Dokumen yang sudah tercatat di Arsip Dokumen tetap memakai data dan status terbit dari admin. Google Drive mengikuti izin berbagi aslinya; gunakan akses pelihat publik hanya untuk laporan yang memang boleh dipublikasikan.

Untuk menjadikan arsip yang ditemukan di backup WordPress bisa dikelola dari admin, cadangkan database Laravel lalu impor [`pta-arsip-pdf-tahunan.sql`](../database/sql/pta-arsip-pdf-tahunan.sql) lewat phpMyAdmin. SQL memilih halaman Transparansi aktif berdasarkan slug, hanya menambah tautan yang belum tercatat, dan memerlukan tabel `transparency_documents` yang sudah ada. Impor tidak memindahkan file atau mengubah status dokumen yang sudah terdaftar.

Untuk tahap awal saja, gunakan [`pta-transparansi-dipa-tahunan-realisasi.sql`](../database/sql/pta-transparansi-dipa-tahunan-realisasi.sql): 6 DIPA (2024–2026), 3 Laporan Tahunan (2023–2025), dan 45 Realisasi Anggaran (2024–2025). Tautan yang sudah ada, termasuk berkas draf, tetap dipertahankan. Folder Realisasi Anggaran 2026 tidak dimasukkan ke SQL ini sebagai satu PDF.

Untuk berkas Drive yang ditanam dalam iframe lama, gunakan juga [`pta-pdf-google-drive-iframe.sql`](../database/sql/pta-pdf-google-drive-iframe.sql). SQL ini mencakup 18 berkas, tidak termasuk folder, dan melewati berkas yang sudah tercatat melalui URL `/view`, `/preview`, atau tautan Drive lama. Tahun yang tidak tertulis tampil sebagai **Tanpa tahun**. SQL tidak membuat halaman yang belum ada dan tidak mengubah pengaturan berbagi Drive.

Untuk pratinjau PDF di subdomain, set `WORDPRESS_UPLOADS_ROOT` ke path absolut folder lama, misalnya `/home/USER/public_html/wp-content/uploads`, lalu jalankan `php artisan config:clear` dengan PHP yang sesuai. Folder harus dapat dibaca oleh PHP. Pembaca akan memakai alamat subdomain sendiri supaya pembatasan `SAMEORIGIN` pada PDF lama tidak memblokir pratinjau. Jika file tidak tersedia di folder itu, pengunjung masih dapat membukanya lewat tautan sumber.

## Pengujian lokal

```powershell
php vendor/phpunit/phpunit/phpunit --do-not-cache-result --filter TransparencyDocumentTest
```

Tes modul memakai SQLite in-memory, bukan database lokal atau produksi.
