-- Arsip PTA Papua Barat: 2 dokumen CaLK terbatas, diimpor sebagai DRAF. Jangan publikasikan sebelum izin diperiksa.
-- Pilih database Laravel. Hanya menambah arsip untuk halaman Transparansi yang sudah aktif.
-- Tidak memperbarui, menghapus, atau menerbitkan ulang entri lama.
-- Simpan SQL draf ini secara privat. Tautan sumber masih memerlukan akses Google Drive.

START TRANSACTION;

INSERT INTO transparency_documents (page_id, title, year, period, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, legacy.title, legacy.year, legacy.period, legacy.budget_code,
       legacy.source_url, legacy.external_url, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM (
    SELECT 'catatan-atas-laporan-keuangan-calk' AS slug, 'CaLK Satker 526718 - Semester I 2025' AS title, 2025 AS year, 'Semester I 2025' AS period, 'DIPA 01 / 526718' AS budget_code, 'https://drive.google.com/file/d/19PQKEYLmnYWR91-I-zWhfTf62QuyIFKJ/view' AS source_url, 'https://drive.google.com/file/d/19PQKEYLmnYWR91-I-zWhfTf62QuyIFKJ/view' AS external_url, '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/19PQKEYLmnYWR91-I-zWhfTf62QuyIFKJ([/?#]|$)|(open|uc)[?]([^#]*&)?id=19PQKEYLmnYWR91-I-zWhfTf62QuyIFKJ([&#]|$))' AS file_pattern
    UNION ALL
    SELECT 'catatan-atas-laporan-keuangan-calk', 'CaLK Satker 526719 - Semester I 2025', 2025, 'Semester I 2025', 'DIPA 04 / 526719', 'https://drive.google.com/file/d/1ZEGIegTwXENvaUEw_E6Tm-9-eMmASCY9/view', 'https://drive.google.com/file/d/1ZEGIegTwXENvaUEw_E6Tm-9-eMmASCY9/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1ZEGIegTwXENvaUEw_E6Tm-9-eMmASCY9([/?#]|$)|(open|uc)[?]([^#]*&)?id=1ZEGIegTwXENvaUEw_E6Tm-9-eMmASCY9([&#]|$))'
) AS legacy
JOIN pages AS p ON p.slug = legacy.slug AND p.menu_group = 'transparansi' AND p.is_active = 1
LEFT JOIN transparency_documents AS existing ON existing.page_id = p.id
    AND (existing.source REGEXP legacy.file_pattern OR existing.external_url REGEXP legacy.file_pattern)
WHERE existing.id IS NULL;

COMMIT;
