-- Penyesuaian 18 berkas Google Drive dari iframe halaman laporan WordPress publik.
-- Impor ke database Laravel yang sudah memiliki tabel transparency_documents.
-- Hanya halaman yang sudah ada dan aktif. Tidak membuat halaman atau mengubah dokumen lama.
-- Tahun 0 = tahun tidak tercantum pada teks sumber. Folder Drive tidak termasuk.
START TRANSACTION;

INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, legacy.title, legacy.year, legacy.period, legacy.version, legacy.budget_code,
       legacy.url, legacy.url, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM (
    SELECT 'daftar-aset-dan-investasi' AS slug, 'Daftar Aset dan Inventaris' AS title, 0 AS year, NULL AS period, NULL AS version, NULL AS budget_code, 'https://drive.google.com/file/d/1KRHh-DTILz1WosKHxaU1bt54dNks1EMP/view' AS url, '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1KRHh-DTILz1WosKHxaU1bt54dNks1EMP([/?#]|$)|(open|uc)[?]([^#]*&)?id=1KRHh-DTILz1WosKHxaU1bt54dNks1EMP([&#]|$))' AS file_pattern
    UNION ALL
    SELECT 'iku', 'Reviu IKU 2023', 2023, NULL, 'Reviu', NULL, 'https://drive.google.com/file/d/1mLDMpkvKrSSwZPxu1RDGewfDiWKNnrhm/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1mLDMpkvKrSSwZPxu1RDGewfDiWKNnrhm([/?#]|$)|(open|uc)[?]([^#]*&)?id=1mLDMpkvKrSSwZPxu1RDGewfDiWKNnrhm([&#]|$))'
    UNION ALL
    SELECT 'iku', 'Reviu IKU 2024', 2024, NULL, 'Reviu', NULL, 'https://drive.google.com/file/d/1_1dwFK3HctfQodAk5cTptL-6TQm4j9tm/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1_1dwFK3HctfQodAk5cTptL-6TQm4j9tm([/?#]|$)|(open|uc)[?]([^#]*&)?id=1_1dwFK3HctfQodAk5cTptL-6TQm4j9tm([&#]|$))'
    UNION ALL
    SELECT 'laporan-penggunaan-biaya-perkara', 'Laporan Penggunaan Biaya Perkara per Bulan', 0, NULL, NULL, NULL, 'https://drive.google.com/file/d/1IjA6K4rWLtXaX1xtI6bsG317gv_ddIQe/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1IjA6K4rWLtXaX1xtI6bsG317gv_ddIQe([/?#]|$)|(open|uc)[?]([^#]*&)?id=1IjA6K4rWLtXaX1xtI6bsG317gv_ddIQe([&#]|$))'
    UNION ALL
    SELECT 'laporan-tahunan', 'Laporan Pelaksanaan Kegiatan 2023', 2023, NULL, NULL, NULL, 'https://drive.google.com/file/d/1HOaI1hBIeLG9Z-6hLlh6x7qi0rfbblxe/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1HOaI1hBIeLG9Z-6hLlh6x7qi0rfbblxe([/?#]|$)|(open|uc)[?]([^#]*&)?id=1HOaI1hBIeLG9Z-6hLlh6x7qi0rfbblxe([&#]|$))'
    UNION ALL
    SELECT 'laporan-tahunan', 'Laporan Pelaksanaan Kegiatan 2024', 2024, NULL, NULL, NULL, 'https://drive.google.com/file/d/1wikwUX9ZIHtCmVXS2yqvi1eC8jLLfIqw/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1wikwUX9ZIHtCmVXS2yqvi1eC8jLLfIqw([/?#]|$)|(open|uc)[?]([^#]*&)?id=1wikwUX9ZIHtCmVXS2yqvi1eC8jLLfIqw([&#]|$))'
    UNION ALL
    SELECT 'laporan-tahunan', 'Laporan Pelaksanaan Kegiatan 2025', 2025, NULL, NULL, NULL, 'https://drive.google.com/file/d/1MiWUtMvwPgQWyx_vbwbMetDwRrWiB-jc/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1MiWUtMvwPgQWyx_vbwbMetDwRrWiB-jc([/?#]|$)|(open|uc)[?]([^#]*&)?id=1MiWUtMvwPgQWyx_vbwbMetDwRrWiB-jc([&#]|$))'
    UNION ALL
    SELECT 'lkjip', 'LKJIP Tahun 2024', 2024, NULL, NULL, NULL, 'https://drive.google.com/file/d/1wYCqhy6NwdJw81eO7-be1yy0O6o9fa_Y/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1wYCqhy6NwdJw81eO7-be1yy0O6o9fa_Y([/?#]|$)|(open|uc)[?]([^#]*&)?id=1wYCqhy6NwdJw81eO7-be1yy0O6o9fa_Y([&#]|$))'
    UNION ALL
    SELECT 'lkjip', 'LKJIP Tahun 2025', 2025, NULL, NULL, NULL, 'https://drive.google.com/file/d/1Go81NOXpOHt_1oaWjYKmdQDBLDkBxmaA/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1Go81NOXpOHt_1oaWjYKmdQDBLDkBxmaA([/?#]|$)|(open|uc)[?]([^#]*&)?id=1Go81NOXpOHt_1oaWjYKmdQDBLDkBxmaA([&#]|$))'
    UNION ALL
    SELECT 'pengadaan-barang-dan-jasa', 'Pengadaan Barang dan Jasa', 0, NULL, NULL, NULL, 'https://drive.google.com/file/d/1-ZGtH0I28OsetK1FwtndABlzF68Fkv1E/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1-ZGtH0I28OsetK1FwtndABlzF68Fkv1E([/?#]|$)|(open|uc)[?]([^#]*&)?id=1-ZGtH0I28OsetK1FwtndABlzF68Fkv1E([&#]|$))'
    UNION ALL
    SELECT 'perjanjian-kinerja', 'Perjanjian Kinerja 2023', 2023, NULL, NULL, NULL, 'https://drive.google.com/file/d/1V64wn2xKPAtRvscKBn9SJMarKCn8YXS8/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1V64wn2xKPAtRvscKBn9SJMarKCn8YXS8([/?#]|$)|(open|uc)[?]([^#]*&)?id=1V64wn2xKPAtRvscKBn9SJMarKCn8YXS8([&#]|$))'
    UNION ALL
    SELECT 'perjanjian-kinerja', 'Perjanjian Kinerja 2024', 2024, NULL, NULL, NULL, 'https://drive.google.com/file/d/1dhC4o7TzxduIh3RG-fXPRmsb1R4YAUNu/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1dhC4o7TzxduIh3RG-fXPRmsb1R4YAUNu([/?#]|$)|(open|uc)[?]([^#]*&)?id=1dhC4o7TzxduIh3RG-fXPRmsb1R4YAUNu([&#]|$))'
    UNION ALL
    SELECT 'program-kerja-tahunan', 'Program Kerja Tahunan 2023', 2023, NULL, NULL, NULL, 'https://drive.google.com/file/d/1lie-Qa76crhBGUN3e7k-C6UWXCLv-VKG/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1lie-Qa76crhBGUN3e7k-C6UWXCLv-VKG([/?#]|$)|(open|uc)[?]([^#]*&)?id=1lie-Qa76crhBGUN3e7k-C6UWXCLv-VKG([&#]|$))'
    UNION ALL
    SELECT 'program-kerja-tahunan', 'Program Kerja Tahunan 2024', 2024, NULL, NULL, NULL, 'https://drive.google.com/file/d/1ZoTy_HGksqxaB-u8QqUQPHPbZBmp_GZU/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1ZoTy_HGksqxaB-u8QqUQPHPbZBmp_GZU([/?#]|$)|(open|uc)[?]([^#]*&)?id=1ZoTy_HGksqxaB-u8QqUQPHPbZBmp_GZU([&#]|$))'
    UNION ALL
    SELECT 'program-kerja-tahunan', 'Program Kerja Tahunan 2025', 2025, NULL, NULL, NULL, 'https://drive.google.com/file/d/1ZBzXwoE5Q103wpCA4BqWm_U-NjI1Fbc0/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1ZBzXwoE5Q103wpCA4BqWm_U-NjI1Fbc0([/?#]|$)|(open|uc)[?]([^#]*&)?id=1ZBzXwoE5Q103wpCA4BqWm_U-NjI1Fbc0([&#]|$))'
    UNION ALL
    SELECT 'renstra', 'Rancangan Renstra 2020-2024', 2020, '2020-2024', 'Rancangan', NULL, 'https://drive.google.com/file/d/17N5ljxu4z62k1T33OvKcwGFvF-eQsLW4/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/17N5ljxu4z62k1T33OvKcwGFvF-eQsLW4([/?#]|$)|(open|uc)[?]([^#]*&)?id=17N5ljxu4z62k1T33OvKcwGFvF-eQsLW4([&#]|$))'
    UNION ALL
    SELECT 'rkt', 'Rencana Kinerja Tahunan 2023', 2023, NULL, NULL, NULL, 'https://drive.google.com/file/d/1KjZXdclI7ZBfkc99eJRNs6LqLx401s77/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1KjZXdclI7ZBfkc99eJRNs6LqLx401s77([/?#]|$)|(open|uc)[?]([^#]*&)?id=1KjZXdclI7ZBfkc99eJRNs6LqLx401s77([&#]|$))'
    UNION ALL
    SELECT 'rkt', 'Rencana Kinerja Tahunan 2024', 2024, NULL, NULL, NULL, 'https://drive.google.com/file/d/1HJmEsFgHmAx_LEdOJ1PdZfTs03zEKZVt/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1HJmEsFgHmAx_LEdOJ1PdZfTs03zEKZVt([/?#]|$)|(open|uc)[?]([^#]*&)?id=1HJmEsFgHmAx_LEdOJ1PdZfTs03zEKZVt([&#]|$))'
) AS legacy
JOIN pages AS p ON p.slug = legacy.slug AND p.is_active = 1
    AND (p.menu_group = 'transparansi' OR p.slug IN ('laporan-penggunaan-biaya-perkara', 'program-kerja-tahunan'))
LEFT JOIN transparency_documents AS existing ON existing.page_id = p.id
    AND (existing.external_url REGEXP legacy.file_pattern OR existing.source REGEXP legacy.file_pattern)
WHERE existing.id IS NULL;

COMMIT;
