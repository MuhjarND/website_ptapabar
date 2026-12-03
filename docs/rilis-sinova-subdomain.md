# Pemasangan Arsip SINOVA di Subdomain Tes

Paket `pta-sinova-pdf-resmi-2026-11-24.zip` berisi 30 PDF yang sudah dipublikasikan pada website resmi sebelumnya. Tidak ada data dummy, database, atau kredensial di dalam ZIP. Sumber dan SHA-256 tiap berkas ada di `config/sinova-archive.php`. Berkas akan disajikan Laravel dari subdomain yang sama dan tidak memerlukan WordPress, Google Drive, atau `php artisan storage:link` saat dibuka.

## 1. Siapkan hosting

- Cadangkan database dan folder `storage/app` subdomain tes. Pastikan document root adalah `web_baru/public`; jangan taruh ZIP di direktori publik.
- Unggah perubahan aplikasi dan pasang dependensi sesuai `composer.lock` menggunakan PHP 8.5. Jika hosting memerlukan Composer `--no-scripts`, jalankan `php artisan package:discover` sendiri setelahnya.
- Pastikan `APP_URL=https://tes.pta-papuabarat.go.id`, `APP_DEBUG=false`, dan database yang aktif benar-benar database tes. URL laporan survei dibentuk dari `APP_URL` saat impor; jalankan impor terpisah pada tiap lingkungan jika domainnya berbeda.

## 2. Impor dan periksa PDF

Ekstrak ZIP ke folder nonpublik `~/arsip-sinova`. Dari folder proyek, contoh dengan PHP CLI hosting:

```bash
cd ~/public_html/web_baru
/opt/alt/php85/usr/bin/php artisan config:clear
/opt/alt/php85/usr/bin/php artisan migrate:status
/opt/alt/php85/usr/bin/php artisan sinova:import-archive "$HOME/arsip-sinova" --dry-run
/opt/alt/php85/usr/bin/php artisan sinova:import-archive "$HOME/arsip-sinova" --publish
```

Pastikan migrasi tabel dokumen dan kolom laporan survei sudah berstatus **Ran**. Jika belum, jalankan migrasi aditif yang masih tertunda setelah mengecek `migrate:status` dan backup. Jangan jalankan `migrate:fresh`. Tanpa `--publish`, dokumen impor baru menjadi draf. Draf yang sudah ada diterbitkan dari admin bila sudah siap; impor ulang tidak memaksa publikasi ulang. Perintah tidak menimpa berkas berbeda dan tidak mengaktifkan paksa halaman yang dinonaktifkan.

Buka `/halaman/renstra`, `/halaman/dipa`, dan `/hasil-survei-pelayanan` dalam jendela privat. Klik masing-masing satu tautan PDF. Untuk cek teknis, pakai **salah satu URL PDF yang dicetak perintah impor**, bukan URL WordPress lama:

```bash
curl -fsS -D - -r 0-4 'URL_PDF_DARI_HASIL_IMPOR'
```

Hasil yang diharapkan: `206 Partial Content`, `Content-Type: application/pdf`, dan isi `%PDF-`. Akses normal di browser menampilkan PDF langsung. Simpan folder `storage/app/transparency-documents` dalam backup dan migrasikan folder tersebut bersama database bila pindah hosting.

## 3. Aktifkan MFA admin

Panel terbaru: **Akun > Keamanan Akun**. Setiap akun panel dapat memasukkan kata sandinya, menambahkan kunci TOTP secara manual ke autentikator, dan mengaktifkan MFA dengan kode 6 digit. Simpan delapan kode pemulihan sekali pakai yang ditampilkan setelah aktivasi. Jangan menyalin kunci atau kode ke log atau tiket.

Untuk pembaruan role, setelah cadangan dan `migrate:status`, jalankan migrasi aditif yang belum terpasang: `2026_11_24_000001_add_admin_mfa_to_users` jika masih pending, lalu `2026_12_03_000001_extend_panel_roles_and_mfa`. Migrasi role menjadikan admin lama dengan ID terkecil sebagai Super Admin pertama. Super Admin dapat menambah kombinasi role di **Pengguna**. Editor tidak memiliki akses ke pengelolaan akun, pengaturan situs, atau inbox PPID kecuali mendapat role yang sesuai. Jangan jalankan `migrate:fresh`.

Setelah cadangan dan instalasi dependensi:

```bash
/opt/alt/php85/usr/bin/php artisan migrate --path=database/migrations/2026_11_24_000001_add_admin_mfa_to_users.php --force
/opt/alt/php85/usr/bin/php artisan admin:mfa EMAIL_ADMIN
```

Tambahkan kunci yang tampil hanya sekali ke aplikasi autentikator (jenis berbasis waktu, 6 digit, 30 detik). Uji login melalui jendela privat. Setelah semua Super Admin, Editor, dan PPID memiliki MFA dan telah diuji, set `ADMIN_MFA_REQUIRED=true` dan jalankan `artisan config:cache`. Author dapat mengaktifkan MFA sendiri walau tidak diwajibkan. Simpan akses CLI untuk pemulihan: `artisan admin:mfa EMAIL_AKUN --reset` mengganti kunci dan mencabut sesi MFA beserta kode pemulihan lama. Jangan merotasi `APP_KEY` tanpa rencana pemulihan kunci terenkripsi.

## 4. Isi halaman menu dari WordPress lama

Setelah deploy, simpan dump SQL WordPress di luar `public_html`. Jalankan dari folder Laravel dan gunakan nama database Laravel yang aktif sebagai `--expect-database`:

```bash
PHP=/opt/alt/php85/usr/bin/php
"$PHP" artisan wordpress:import-pages "$HOME/u1483703_dbptapapuabarat.sql"
"$PHP" artisan wordpress:import-pages "$HOME/u1483703_dbptapapuabarat.sql" --apply --expect-database=NAMA_DB_LARAVEL
```

Perintah pertama hanya menampilkan pratinjau. Cadangkan database sebelum perintah kedua. Gunakan `--slug=visi-dan-misi` untuk mencoba satu halaman. Hanya halaman menu aktif yang masih kosong atau memakai teks sementara bawaan yang diisi. Struktur menu dan konten Laravel yang sudah dikelola tidak diubah; halaman dengan beberapa kandidat yang berbeda atau dokumen yang perlu peninjauan dilaporkan. Gambar dan PDF tetap dirujuk dari `WORDPRESS_MEDIA_URL`, bukan ditulis ulang ke database sebagai berkas. Tidak perlu migrasi untuk impor ini.

## 5. Aktifkan pilihan satker pada berita

Jika status migrasi `2026_12_03_000002_add_satker_name_to_posts` masih **Pending**, cadangkan database lalu jalankan hanya migrasi itu dari folder Laravel:

```bash
PHP=/opt/alt/php85/usr/bin/php
"$PHP" artisan migrate:status --path=database/migrations/2026_12_03_000002_add_satker_name_to_posts.php
"$PHP" artisan migrate --path=database/migrations/2026_12_03_000002_add_satker_name_to_posts.php --force
```

Migrasi ini menambah kolom `posts.satker_name` tanpa menghapus berita. Tidak perlu `migrate:fresh`.
