# Inventaris Menu Transparansi WordPress

Sumber: backup WordPress `u1483703_dbptapapuabarat.sql` (tanggal berkas 3 Desember 2026). Acuan menu adalah blok navigasi **`navigation-standard-3` (ID 881)**, yang dirujuk oleh `header-with-bg-color` pada template beranda dan halaman. Pembanding struktur Laravel: `pta-papua-barat-laravel-bersih.sql`, bukan database hosting saat ini. Backup dibaca, tidak diimpor atau diubah.

Ada **24 entri menu, termasuk induk Transparansi**, dengan **23 tujuan unik**. Di isi halaman yang dirujuk, ada **151 referensi unik per halaman**: **65 PDF WordPress**, **72 berkas Google Drive**, dan **14 folder Drive**. Daftar URL sumber dan tahun yang terbaca ada di [inventaris tautan CSV](../output/inventaris-tautan-transparansi-wordpress.csv). Isi folder, izin Drive, dan status URL saat ini tidak diperiksa dari backup.

## Setiap tautan di menu header

Alamat di kolom WordPress adalah alamat lama, relatif terhadap `https://pta-papuabarat.go.id`. ID halaman dan jalur tersebut adalah rujukan untuk pencocokan, bukan jaminan URL lama masih aktif.

| Menu | Tautan WordPress | Tujuan Laravel | Isi dan rekomendasi |
|---|---|---|---|
| Transparansi | `/?page_id=1218` | Grup navbar **Transparansi** | Induk kosong. Gunakan sebagai pembuka submenu; tidak perlu menyalin halaman kosong. |
| Laporan Tahunan | `/?page_id=1220` | `/halaman/laporan-tahunan` | 3 berkas Drive: 2023, 2024, 2025. Masukkan ke Arsip Dokumen per tahun. |
| Laporan LHKPN dan LHKASN | `/?page_id=1222` | `/halaman/laporan-lhkpn-dan-lhkasn` | 60 tautan berkas Drive dalam tabel. Tahun tidak tercantum untuk tiap entri; angka 2022 pada pengantar bukan tahun semua berkas. Pertahankan konteks tabel dan cek tahun serta kelayakan publikasi tiap ikhtisar. |
| Anggaran | `/?page_id=1223` | `/halaman/anggaran` | Induk kosong. Pertahankan submenu atau tampilkan indeks laporan keuangan. |
| Anggaran / DIPA | `/?page_id=1225` | `/halaman/dipa` | 6 PDF: DIPA 01 dan 04 untuk 2024, 2025, 2026. Pisahkan menjadi dua dokumen per tahun. |
| Anggaran / POK | `/?page_id=1226` | `/halaman/pok` | 4 PDF untuk 2024–2025 dan 1 folder Drive 2026. Tampilkan PDF per tahun; ambil tautan berkas individual dari folder jika ingin pratinjau PDF 2026. |
| Anggaran / Neraca | `/?page_id=1227` | `/halaman/neraca` | 5 folder unik pada 2024–2026. Untuk 2025, tautan yang sama dipakai dua kali pada posisi DIPA 01 dan 04. Konfirmasi apakah satu folder memuat keduanya. |
| Anggaran / Realisasi Anggaran | `/?page_id=1228` | `/halaman/realisasi-anggaran` | 45 PDF: 24 untuk 2024, 21 untuk 2025; ditambah 1 folder Drive 2026. Pakai tahun, bulan, dan kode DIPA. Bedakan LRA, realisasi SP2D, ketersediaan dana, dan laporan akrual sesuai isi. |
| Anggaran / Realisasi PNBP | `/?page_id=1229` | `/halaman/realisasi-pnbp` | 4 folder Drive, satu per tahun 2023–2026. Untuk filter bulan, tentukan tautan masing-masing berkas setelah memeriksa folder. |
| Anggaran / CALK | `/catatan-atas-laporan-keuangan-calk/` | `/halaman/catatan-atas-laporan-keuangan-calk` | Tautan kustom ada di menu, tetapi halaman sumber dengan slug tersebut tidak ditemukan sebagai halaman terbit di dump. Ada [PDF CALK satker 526719 Semester I/Juni 2025](https://pta-papuabarat.go.id/wp-content/uploads/2025/08/CaLK_526719_2025_SEMESTER-I-JUNI.pdf) dalam arsip yang diverifikasi sebelumnya; URL ini tidak dihitung dalam CSV. |
| Anggaran / Dashboard Keuangan | `/dashboard-keuangan/` (ID rujukan 12928) | Usulan `/halaman/dashboard-keuangan` | ID 12928 tidak ditemukan di `wp_posts`; kandidat bernama Dashboard Keuangan (ID 12924) berstatus draf. Belum ada di pembanding Laravel. Tahan menu sampai sumber dashboard resmi dan akses publiknya jelas. |
| SAKIP | `/?page_id=1230` | `/halaman/sakip` | Induk `sakip-2` kosong. Gunakan sebagai indeks; menu klasik mengarah ke ID 1224 yang juga kosong. |
| SAKIP / IKU | `/?page_id=1231` | `/halaman/iku` | 2 berkas Drive 2023–2024 dan 1 PDF reviu 2025. Bedakan reviu dari dokumen penetapan bila tersedia. |
| SAKIP / Renstra | `/?page_id=1232` | `/halaman/renstra` | 1 berkas Drive periode 2020–2024 dan 1 PDF reviu 2025–2029. Simpan rentang sebagai periode, bukan tahun unggah. |
| SAKIP / RKT | `/?page_id=1233` | `/halaman/rkt` | 2 berkas Drive dan 1 PDF reviu 2026. Salah satu berkas Drive dilabeli 2024 di halaman lama, tetapi verifikasi terdahulu mencatat RKT 2025. Cocokkan sampul sebelum memilih tahun. |
| SAKIP / Perjanjian Kinerja | `/?page_id=1234` | `/halaman/perjanjian-kinerja` | 2 berkas Drive 2023–2024 dan 1 PDF reviu 2025. Pakai ini sebagai satu-satunya posisi menu. |
| SAKIP / LKJIP | `/?page_id=1235` | `/halaman/lkjip` | 2 PDF dengan label 2024–2025. Ada pula 2 halaman iframe LKJIP di luar menu (ID 10660 dan 10665), tidak dihitung dalam CSV. Verifikasi tahun kinerja dan halaman reviu. Jangan terbitkan berkas Drive dari ID 10660 sebagai 2025 hanya dari judul lamanya: catatan verifikasi terdahulu mengenalinya sebagai tahun kinerja 2024. |
| SAKIP / Rencana dan Kinerja | `/?page_id=1236` | `/halaman/rencana-dan-kinerja` | 3 PDF pada 2024–2026. Berkas 2026 berjudul Reviu Rencana Kinerja, bukan bukti Renaksi 2026. Pisahkan RKT dari Renaksi berdasarkan dokumen resmi. |
| Daftar Aset dan Investasi | `/?page_id=1237` | `/halaman/daftar-aset-dan-investasi` | PDF data aset per Desember 2024, 1 berkas Drive dan 1 folder Drive tanpa tahun yang jelas. Verifikasi klasifikasi dan periode sebelum terbit. |
| Pengadaan Barang dan Jasa | `/?page_id=1238` | `/halaman/pengadaan-barang-dan-jasa` | 1 berkas Drive tanpa tahun. Bukan tautan SiRUP/LPSE dalam dump. Bila ingin membuka RUP, minta tautan publik yang langsung menuju satker. |
| Arsip File-file Multimedia | `/arsip-file-file-multimedia/` (ID 4098) | `/halaman/arsip-file-file-multimedia` | 1 folder Drive. Pertahankan sebagai katalog folder; jangan menganggap seluruh isinya PDF. |
| Arsip Hasil Penelitian | `/arsip-hasil-penelitian/` (ID 4123) | `/halaman/arsip-hasil-penelitian` | Tidak ada tautan atau dokumen; hanya pemberitahuan lama bahwa belum ada penelitian. Cek apakah pernyataan itu masih benar. |
| Arsip Surat Perjanjian dengan Pihak Ketiga (MoU) | `/arsip-surat-perjanjian-dengan-pihak-ketiga-mou/` (ID 4127) | `/halaman/arsip-surat-perjanjian-dengan-pihak-ketiga-mou` | 1 folder Drive. Pilih MoU yang memang dapat dipublikasikan dan beri periode per dokumen jika diarsipkan. |
| Perjanjian Kinerja (tautan kustom di luar SAKIP) | `/perjanjian-kinerja/` | `/halaman/perjanjian-kinerja` | Duplikat tujuan submenu SAKIP. Jangan buat menu atau arsip kedua. |

## Urutan penambahan

1. **Gunakan halaman yang sudah ada:** 21 dari 23 tujuan unik cocok dengan halaman pada backup Laravel. Sisanya adalah induk Transparansi (sudah berupa grup navigasi) dan Dashboard Keuangan (perlu sumber resmi sebelum ditambahkan).
2. **Isi Arsip Dokumen lebih dulu:** prioritaskan DIPA, Laporan Tahunan, IKU, Renstra, Perjanjian Kinerja, serta PDF yang penamaan dan periodenya cocok. Untuk banyak versi dalam tahun yang sama, simpan per berkas. Untuk laporan bulanan, isi tahun, bulan, dan kode DIPA/satker yang relevan.
3. **Tahan entri yang butuh pemeriksaan:** cocokkan tahun pada RKT/LKJIP, jangan menganggap RKT sebagai Renaksi, dan periksa LHKPN/LHKASN sebelum terbit. Khusus [SQL iframe yang dibuat sebelumnya](../database/sql/pta-pdf-google-drive-iframe.sql), periksa kembali baris RKT serta LKJIP yang tahunnya berasal dari label lama sebelum digunakan. Folder Drive tidak memberi daftar isi atau tahun per berkas di dump.

**Perbedaan menu klasik:** `Navigation Standard` (term ID 10) juga memiliki **Laporan Keuangan** (`/?page_id=1219`), tetapi halamannya kosong dan tidak ada di menu header blok. Menu klasik juga mencantumkan **Pengadaan Barang dan Jasa** dua kali dengan tujuan yang sama. Tidak perlu menyalin kedua anomali itu.
