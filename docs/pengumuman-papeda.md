# Sinkronisasi Pengumuman PAPEDA

Di PAPEDA, buka **Surat Masuk**, pilih pengirim **Mahkamah Agung**, **Badilag**, atau **Non Mahkamah Agung**, lalu centang **Publikasikan sebagai pengumuman di web PTA** untuk surat bersifat Biasa. Non Mahkamah Agung tampil sebagai **Lain-lain**. Hanya perihal serta metadata publikasi yang dikirim. Nomor surat, nama pengirim, dokumen, dan disposisi tidak dikirim.

Saat disimpan, PAPEDA menyimpan surat lebih dulu, lalu langsung mengirim pengumumannya ke web PTA. Status di PAPEDA membedakan pengumuman yang sudah terbit dari perubahan yang belum dikonfirmasi. Edit, cabut centang, atau hapus di PAPEDA untuk memperbarui atau menarik pengumuman tanpa menunggu cron saat koneksi berfungsi.

Untuk **Surat Keluar** berstatus **Lengkap**, pengelola surat membuka tanda **+**, memilih **Pengumuman**, lalu mengisi judul publik. Centang **Sertakan PDF surat** agar PDF bisa dipratinjau dan diunduh di halaman pengumuman. PAPEDA menyimpan salinan saat PDF disertakan. Untuk pengumuman lama, buka kembali pengaturannya dan centang pilihan tersebut.

Pengumuman tampil pada kategori **PTA Papua Barat** dan bisa ditarik dari tombol yang sama. Menarik pengumuman juga menutup akses ke PDF publik. Sinkronisasi memakai pengenal terpisah untuk Surat Masuk dan Surat Keluar.

## Aktivasi di hosting

1. Deploy dan jalankan migrasi di web PTA terlebih dahulu, lalu di PAPEDA. Cadangkan basis data dan jalankan `php artisan migrate --force` di tiap proyek (web PTA 8.5, PAPEDA 7.4). Jangan jalankan `migrate:fresh`.
2. Buat token tulis acak (misalnya `openssl rand -hex 32`). Simpan sebagai `PAPEDA_ANNOUNCEMENT_PUSH_TOKEN` dengan nilai yang sama di `.env` PAPEDA dan web PTA. Token ini harus berbeda dari `PAPEDA_ANNOUNCEMENT_TOKEN`, token kalender, dan kunci aplikasi.
3. Di `.env` **PAPEDA**, isi `PTA_ANNOUNCEMENT_PUSH_URL=https://pta-papuabarat.go.id/api/papeda/pengumuman`. PAPEDA menambahkan akhiran `/surat-keluar` untuk publikasi Surat Keluar. Untuk uji coba, gunakan URL subdomain tes dan token tulis khusus tes. Setelah mengubah konfigurasi, jalankan `php artisan config:cache` di kedua proyek.

## Sinkronisasi Cadangan

Biarkan cron web PTA aktif bila sudah disetel. Jika pengiriman langsung gagal, cron membaca ulang surat yang dipublikasikan menggunakan token baca `PAPEDA_ANNOUNCEMENT_TOKEN` yang sama di kedua aplikasi. URL feed bawaan adalah `https://papeda.pta-papuabarat.go.id/api/pengumuman-pta`; override dengan `PAPEDA_ANNOUNCEMENT_URL` di web PTA bila diperlukan. Jalankan `php artisan papeda:sync-announcements` di web PTA untuk sinkronisasi ulang manual. Contoh cron (sesuaikan path PHP dan proyek):

```cron
* * * * * cd /home/USER/public_html/web_baru && /opt/alt/php85/usr/bin/php artisan schedule:run
```

Jika kedua jalur belum berhasil, web PTA mempertahankan salinan terakhir yang berhasil disinkronkan. Pengumuman manual tidak diubah.
