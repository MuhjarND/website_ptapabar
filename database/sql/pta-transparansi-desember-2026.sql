-- PTA Papua Barat: LRA DIPA 01, LRA DIPA 04, dan PNBP Form 01 untuk Desember 2026.
-- Impor ke database Laravel yang sudah memiliki tabel transparency_documents.
-- Hanya menambah dokumen untuk halaman Transparansi aktif; entri lama dan draf tidak diubah.
-- Folder yang dirujuk sebagai CaLK 2026 tidak memuat dokumen CaLK; tidak diimpor di sini.

START TRANSACTION;

INSERT INTO transparency_documents (page_id, title, year, period, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, legacy.title, 2026, '2026-12', legacy.budget_code,
       CONCAT('https://drive.google.com/file/d/', legacy.drive_id, '/view'),
       CONCAT('https://drive.google.com/file/d/', legacy.drive_id, '/view'),
       CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM (
    SELECT 'realisasi-anggaran' AS slug, 'LRA DIPA 01 - Desember 2026' AS title,
           'DIPA 01' AS budget_code, '18Yo2RfGe1MdY6vSlBFnNZqAEuBIat_6G' AS drive_id
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 04 - Desember 2026', 'DIPA 04', '1ejnxi9zQatGRiTDmfIpOyXIbh-NJuZIx'
    UNION ALL
    SELECT 'realisasi-pnbp', 'Realisasi PNBP Form 01 - Desember 2026', NULL, '1vWVNjOh-d-WFOvXZajBQcUIwmGB5wTeD'
) AS legacy
JOIN pages AS p ON p.slug = legacy.slug AND p.menu_group = 'transparansi' AND p.is_active = 1
LEFT JOIN transparency_documents AS existing ON existing.page_id = p.id
    AND (
        existing.source REGEXP CONCAT('^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/', legacy.drive_id, '([/?#]|$)|(open|uc)[?]([^#]*&)?id=', legacy.drive_id, '([&#]|$))')
        OR existing.external_url REGEXP CONCAT('^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/', legacy.drive_id, '([/?#]|$)|(open|uc)[?]([^#]*&)?id=', legacy.drive_id, '([&#]|$))')
    )
WHERE existing.id IS NULL;

COMMIT;
