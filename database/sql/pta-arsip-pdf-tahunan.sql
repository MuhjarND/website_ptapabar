-- Arsip PDF tahunan PTA Papua Barat (75 entri dari 11 halaman WordPress publik).
-- Impor ke database Laravel, bukan WordPress. Cadangkan database sebelum impor.
-- Hanya menambah dokumen yang belum terdaftar. Tidak mengubah halaman, status, atau file.

START TRANSACTION;

-- daftar-aset-dan-investasi (1)
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'DATA ASET PER 31 DESEMBER 2024', 2024, NULL, NULL, NULL, 'https://pta-papuabarat.go.id/wp-content/uploads/2025/05/DATA-ASET-PER-31-DESEMBER-2024.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/05/DATA-ASET-PER-31-DESEMBER-2024.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/05/DATA-ASET-PER-31-DESEMBER-2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/05/DATA-ASET-PER-31-DESEMBER-2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/DATA-ASET-PER-31-DESEMBER-2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/DATA-ASET-PER-31-DESEMBER-2024.pdf', '/wp-content/uploads/2025/05/DATA-ASET-PER-31-DESEMBER-2024.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/05/DATA-ASET-PER-31-DESEMBER-2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/05/DATA-ASET-PER-31-DESEMBER-2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/DATA-ASET-PER-31-DESEMBER-2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/DATA-ASET-PER-31-DESEMBER-2024.pdf', '/wp-content/uploads/2025/05/DATA-ASET-PER-31-DESEMBER-2024.pdf'))
WHERE p.slug = 'daftar-aset-dan-investasi' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;

-- dipa (6)
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'DIPA 04 TA 2024', 2024, NULL, 'Revisi 02', '04 / 526719', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/05/2024-01-005.04-526719-33-065-2-02-1.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/05/2024-01-005.04-526719-33-065-2-02-1.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/05/2024-01-005.04-526719-33-065-2-02-1.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/05/2024-01-005.04-526719-33-065-2-02-1.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/2024-01-005.04-526719-33-065-2-02-1.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/2024-01-005.04-526719-33-065-2-02-1.pdf', '/wp-content/uploads/2024/05/2024-01-005.04-526719-33-065-2-02-1.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/05/2024-01-005.04-526719-33-065-2-02-1.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/05/2024-01-005.04-526719-33-065-2-02-1.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/2024-01-005.04-526719-33-065-2-02-1.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/2024-01-005.04-526719-33-065-2-02-1.pdf', '/wp-content/uploads/2024/05/2024-01-005.04-526719-33-065-2-02-1.pdf'))
WHERE p.slug = 'dipa' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'DIPA 01 TA 2024', 2024, NULL, 'Revisi 03', '01 / 526718', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/05/2024-01-005.01-526718-33-065-2-03.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/05/2024-01-005.01-526718-33-065-2-03.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/05/2024-01-005.01-526718-33-065-2-03.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/05/2024-01-005.01-526718-33-065-2-03.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/2024-01-005.01-526718-33-065-2-03.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/2024-01-005.01-526718-33-065-2-03.pdf', '/wp-content/uploads/2024/05/2024-01-005.01-526718-33-065-2-03.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/05/2024-01-005.01-526718-33-065-2-03.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/05/2024-01-005.01-526718-33-065-2-03.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/2024-01-005.01-526718-33-065-2-03.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/2024-01-005.01-526718-33-065-2-03.pdf', '/wp-content/uploads/2024/05/2024-01-005.01-526718-33-065-2-03.pdf'))
WHERE p.slug = 'dipa' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'DIPA 04 TA 2025', 2025, NULL, NULL, '04 / 526719', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/01/dipa-2.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/01/dipa-2.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/01/dipa-2.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/01/dipa-2.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/dipa-2.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/dipa-2.pdf', '/wp-content/uploads/2025/01/dipa-2.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/01/dipa-2.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/01/dipa-2.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/dipa-2.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/dipa-2.pdf', '/wp-content/uploads/2025/01/dipa-2.pdf'))
WHERE p.slug = 'dipa' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'DIPA 01 TA 2025', 2025, NULL, NULL, '01 / 526718', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/01/dipa-1.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/01/dipa-1.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/01/dipa-1.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/01/dipa-1.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/dipa-1.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/dipa-1.pdf', '/wp-content/uploads/2025/01/dipa-1.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/01/dipa-1.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/01/dipa-1.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/dipa-1.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/dipa-1.pdf', '/wp-content/uploads/2025/01/dipa-1.pdf'))
WHERE p.slug = 'dipa' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'DIPA 04 TA 2026', 2026, NULL, NULL, '04 / 526719', 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_04_2026.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_04_2026.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_04_2026.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_04_2026.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_04_2026.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_04_2026.pdf', '/wp-content/uploads/2026/07/DIPA_04_2026.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_04_2026.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_04_2026.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_04_2026.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_04_2026.pdf', '/wp-content/uploads/2026/07/DIPA_04_2026.pdf'))
WHERE p.slug = 'dipa' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'DIPA 01 TA 2026', 2026, NULL, NULL, '01 / 526718', 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_01_2026.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_01_2026.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_01_2026.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_01_2026.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_01_2026.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_01_2026.pdf', '/wp-content/uploads/2026/07/DIPA_01_2026.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_01_2026.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_01_2026.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_01_2026.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_01_2026.pdf', '/wp-content/uploads/2026/07/DIPA_01_2026.pdf'))
WHERE p.slug = 'dipa' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;

-- iku (3)
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Reviu IKU 2023', 2023, NULL, 'Reviu', NULL, 'https://drive.google.com/file/d/1mLDMpkvKrSSwZPxu1RDGewfDiWKNnrhm/view', 'https://drive.google.com/file/d/1mLDMpkvKrSSwZPxu1RDGewfDiWKNnrhm/view', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source = 'https://drive.google.com/file/d/1mLDMpkvKrSSwZPxu1RDGewfDiWKNnrhm' OR d.external_url = 'https://drive.google.com/file/d/1mLDMpkvKrSSwZPxu1RDGewfDiWKNnrhm'
            OR d.source LIKE 'https://drive.google.com/file/d/1mLDMpkvKrSSwZPxu1RDGewfDiWKNnrhm/%' ESCAPE '!' OR d.external_url LIKE 'https://drive.google.com/file/d/1mLDMpkvKrSSwZPxu1RDGewfDiWKNnrhm/%' ESCAPE '!')
WHERE p.slug = 'iku' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Reviu IKU 2024', 2024, NULL, 'Reviu', NULL, 'https://drive.google.com/file/d/1_1dwFK3HctfQodAk5cTptL-6TQm4j9tm/view', 'https://drive.google.com/file/d/1_1dwFK3HctfQodAk5cTptL-6TQm4j9tm/view', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source = 'https://drive.google.com/file/d/1_1dwFK3HctfQodAk5cTptL-6TQm4j9tm' OR d.external_url = 'https://drive.google.com/file/d/1_1dwFK3HctfQodAk5cTptL-6TQm4j9tm'
            OR d.source LIKE 'https://drive.google.com/file/d/1!_1dwFK3HctfQodAk5cTptL-6TQm4j9tm/%' ESCAPE '!' OR d.external_url LIKE 'https://drive.google.com/file/d/1!_1dwFK3HctfQodAk5cTptL-6TQm4j9tm/%' ESCAPE '!')
WHERE p.slug = 'iku' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Penetapan Hasil Reviu IKU 2025', 2025, NULL, 'Reviu', NULL, 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/00_REVIU-IKU-2025.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/00_REVIU-IKU-2025.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2026/07/00_REVIU-IKU-2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2026/07/00_REVIU-IKU-2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/00_REVIU-IKU-2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/00_REVIU-IKU-2025.pdf', '/wp-content/uploads/2026/07/00_REVIU-IKU-2025.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2026/07/00_REVIU-IKU-2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2026/07/00_REVIU-IKU-2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/00_REVIU-IKU-2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/00_REVIU-IKU-2025.pdf', '/wp-content/uploads/2026/07/00_REVIU-IKU-2025.pdf'))
WHERE p.slug = 'iku' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;

-- laporan-tahunan (3)
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Pelaksanaan Kegiatan 2023', 2023, NULL, NULL, NULL, 'https://drive.google.com/file/d/1HOaI1hBIeLG9Z-6hLlh6x7qi0rfbblxe/view', 'https://drive.google.com/file/d/1HOaI1hBIeLG9Z-6hLlh6x7qi0rfbblxe/view', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source = 'https://drive.google.com/file/d/1HOaI1hBIeLG9Z-6hLlh6x7qi0rfbblxe' OR d.external_url = 'https://drive.google.com/file/d/1HOaI1hBIeLG9Z-6hLlh6x7qi0rfbblxe'
            OR d.source LIKE 'https://drive.google.com/file/d/1HOaI1hBIeLG9Z-6hLlh6x7qi0rfbblxe/%' ESCAPE '!' OR d.external_url LIKE 'https://drive.google.com/file/d/1HOaI1hBIeLG9Z-6hLlh6x7qi0rfbblxe/%' ESCAPE '!')
WHERE p.slug = 'laporan-tahunan' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Pelaksanaan Kegiatan 2024', 2024, NULL, NULL, NULL, 'https://drive.google.com/file/d/1wikwUX9ZIHtCmVXS2yqvi1eC8jLLfIqw/view', 'https://drive.google.com/file/d/1wikwUX9ZIHtCmVXS2yqvi1eC8jLLfIqw/view', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source = 'https://drive.google.com/file/d/1wikwUX9ZIHtCmVXS2yqvi1eC8jLLfIqw' OR d.external_url = 'https://drive.google.com/file/d/1wikwUX9ZIHtCmVXS2yqvi1eC8jLLfIqw'
            OR d.source LIKE 'https://drive.google.com/file/d/1wikwUX9ZIHtCmVXS2yqvi1eC8jLLfIqw/%' ESCAPE '!' OR d.external_url LIKE 'https://drive.google.com/file/d/1wikwUX9ZIHtCmVXS2yqvi1eC8jLLfIqw/%' ESCAPE '!')
WHERE p.slug = 'laporan-tahunan' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Pelaksanaan Kegiatan 2025', 2025, NULL, NULL, NULL, 'https://drive.google.com/file/d/1MiWUtMvwPgQWyx_vbwbMetDwRrWiB-jc/view', 'https://drive.google.com/file/d/1MiWUtMvwPgQWyx_vbwbMetDwRrWiB-jc/view', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source = 'https://drive.google.com/file/d/1MiWUtMvwPgQWyx_vbwbMetDwRrWiB-jc' OR d.external_url = 'https://drive.google.com/file/d/1MiWUtMvwPgQWyx_vbwbMetDwRrWiB-jc'
            OR d.source LIKE 'https://drive.google.com/file/d/1MiWUtMvwPgQWyx!_vbwbMetDwRrWiB-jc/%' ESCAPE '!' OR d.external_url LIKE 'https://drive.google.com/file/d/1MiWUtMvwPgQWyx!_vbwbMetDwRrWiB-jc/%' ESCAPE '!')
WHERE p.slug = 'laporan-tahunan' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;

-- lkjip (2)
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'LKJIP 3300 526718 PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT 2024  VUtDL1lPOXMvVFhN-1', 2024, NULL, NULL, NULL, 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/LKJIP_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN-1.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/LKJIP_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN-1.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2026/07/LKJIP_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN-1.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2026/07/LKJIP_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN-1.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/LKJIP_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN-1.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/LKJIP_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN-1.pdf', '/wp-content/uploads/2026/07/LKJIP_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN-1.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2026/07/LKJIP_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN-1.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2026/07/LKJIP_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN-1.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/LKJIP_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN-1.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/LKJIP_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN-1.pdf', '/wp-content/uploads/2026/07/LKJIP_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN-1.pdf'))
WHERE p.slug = 'lkjip' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'LKJiP 2025 Fixed', 2025, NULL, NULL, NULL, 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/LKJiP-2025-Fixed.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/LKJiP-2025-Fixed.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2026/07/LKJiP-2025-Fixed.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2026/07/LKJiP-2025-Fixed.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/LKJiP-2025-Fixed.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/LKJiP-2025-Fixed.pdf', '/wp-content/uploads/2026/07/LKJiP-2025-Fixed.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2026/07/LKJiP-2025-Fixed.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2026/07/LKJiP-2025-Fixed.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/LKJiP-2025-Fixed.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/LKJiP-2025-Fixed.pdf', '/wp-content/uploads/2026/07/LKJiP-2025-Fixed.pdf'))
WHERE p.slug = 'lkjip' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;

-- perjanjian-kinerja (3)
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Perjanjian Kinerja 2023', 2023, NULL, NULL, NULL, 'https://drive.google.com/file/d/1V64wn2xKPAtRvscKBn9SJMarKCn8YXS8/view', 'https://drive.google.com/file/d/1V64wn2xKPAtRvscKBn9SJMarKCn8YXS8/view', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source = 'https://drive.google.com/file/d/1V64wn2xKPAtRvscKBn9SJMarKCn8YXS8' OR d.external_url = 'https://drive.google.com/file/d/1V64wn2xKPAtRvscKBn9SJMarKCn8YXS8'
            OR d.source LIKE 'https://drive.google.com/file/d/1V64wn2xKPAtRvscKBn9SJMarKCn8YXS8/%' ESCAPE '!' OR d.external_url LIKE 'https://drive.google.com/file/d/1V64wn2xKPAtRvscKBn9SJMarKCn8YXS8/%' ESCAPE '!')
WHERE p.slug = 'perjanjian-kinerja' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Perjanjian Kinerja 2024', 2024, NULL, NULL, NULL, 'https://drive.google.com/file/d/1dhC4o7TzxduIh3RG-fXPRmsb1R4YAUNu/view', 'https://drive.google.com/file/d/1dhC4o7TzxduIh3RG-fXPRmsb1R4YAUNu/view', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source = 'https://drive.google.com/file/d/1dhC4o7TzxduIh3RG-fXPRmsb1R4YAUNu' OR d.external_url = 'https://drive.google.com/file/d/1dhC4o7TzxduIh3RG-fXPRmsb1R4YAUNu'
            OR d.source LIKE 'https://drive.google.com/file/d/1dhC4o7TzxduIh3RG-fXPRmsb1R4YAUNu/%' ESCAPE '!' OR d.external_url LIKE 'https://drive.google.com/file/d/1dhC4o7TzxduIh3RG-fXPRmsb1R4YAUNu/%' ESCAPE '!')
WHERE p.slug = 'perjanjian-kinerja' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Reviu Perjanjian Kinerja 2025', 2025, NULL, 'Reviu', NULL, 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/03_REVIU-PERJANJIAN-KINERJA-2025.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/03_REVIU-PERJANJIAN-KINERJA-2025.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2026/07/03_REVIU-PERJANJIAN-KINERJA-2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2026/07/03_REVIU-PERJANJIAN-KINERJA-2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/03_REVIU-PERJANJIAN-KINERJA-2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/03_REVIU-PERJANJIAN-KINERJA-2025.pdf', '/wp-content/uploads/2026/07/03_REVIU-PERJANJIAN-KINERJA-2025.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2026/07/03_REVIU-PERJANJIAN-KINERJA-2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2026/07/03_REVIU-PERJANJIAN-KINERJA-2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/03_REVIU-PERJANJIAN-KINERJA-2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/03_REVIU-PERJANJIAN-KINERJA-2025.pdf', '/wp-content/uploads/2026/07/03_REVIU-PERJANJIAN-KINERJA-2025.pdf'))
WHERE p.slug = 'perjanjian-kinerja' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;

-- pok (4)
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'POK-Rev1 Dipa04', 2024, NULL, NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/05/POK-Rev1_Dipa04.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/05/POK-Rev1_Dipa04.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/05/POK-Rev1_Dipa04.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/05/POK-Rev1_Dipa04.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/POK-Rev1_Dipa04.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/POK-Rev1_Dipa04.pdf', '/wp-content/uploads/2024/05/POK-Rev1_Dipa04.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/05/POK-Rev1_Dipa04.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/05/POK-Rev1_Dipa04.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/POK-Rev1_Dipa04.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/POK-Rev1_Dipa04.pdf', '/wp-content/uploads/2024/05/POK-Rev1_Dipa04.pdf'))
WHERE p.slug = 'pok' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Rev.1 dari-pusat-utk-AA dipa01 12-Januari-2024-1', 2024, NULL, NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/05/Rev.1_dari-pusat-utk-AA_dipa01_12-Januari-2024-1.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/05/Rev.1_dari-pusat-utk-AA_dipa01_12-Januari-2024-1.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/05/Rev.1_dari-pusat-utk-AA_dipa01_12-Januari-2024-1.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/05/Rev.1_dari-pusat-utk-AA_dipa01_12-Januari-2024-1.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/Rev.1_dari-pusat-utk-AA_dipa01_12-Januari-2024-1.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/Rev.1_dari-pusat-utk-AA_dipa01_12-Januari-2024-1.pdf', '/wp-content/uploads/2024/05/Rev.1_dari-pusat-utk-AA_dipa01_12-Januari-2024-1.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/05/Rev.1_dari-pusat-utk-AA_dipa01_12-Januari-2024-1.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/05/Rev.1_dari-pusat-utk-AA_dipa01_12-Januari-2024-1.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/Rev.1_dari-pusat-utk-AA_dipa01_12-Januari-2024-1.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/Rev.1_dari-pusat-utk-AA_dipa01_12-Januari-2024-1.pdf', '/wp-content/uploads/2024/05/Rev.1_dari-pusat-utk-AA_dipa01_12-Januari-2024-1.pdf'))
WHERE p.slug = 'pok' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'POK Dipa04 2025', 2025, NULL, NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/01/POK_Dipa04_2025.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/01/POK_Dipa04_2025.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/01/POK_Dipa04_2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/01/POK_Dipa04_2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/POK_Dipa04_2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/POK_Dipa04_2025.pdf', '/wp-content/uploads/2025/01/POK_Dipa04_2025.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/01/POK_Dipa04_2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/01/POK_Dipa04_2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/POK_Dipa04_2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/POK_Dipa04_2025.pdf', '/wp-content/uploads/2025/01/POK_Dipa04_2025.pdf'))
WHERE p.slug = 'pok' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'POK DIPA01 Tambahan-akunpejabat-negara 2025', 2025, NULL, NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/01/POK_DIPA01_Tambahan-akunpejabat-negara_2025.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/01/POK_DIPA01_Tambahan-akunpejabat-negara_2025.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/01/POK_DIPA01_Tambahan-akunpejabat-negara_2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/01/POK_DIPA01_Tambahan-akunpejabat-negara_2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/POK_DIPA01_Tambahan-akunpejabat-negara_2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/POK_DIPA01_Tambahan-akunpejabat-negara_2025.pdf', '/wp-content/uploads/2025/01/POK_DIPA01_Tambahan-akunpejabat-negara_2025.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/01/POK_DIPA01_Tambahan-akunpejabat-negara_2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/01/POK_DIPA01_Tambahan-akunpejabat-negara_2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/POK_DIPA01_Tambahan-akunpejabat-negara_2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/POK_DIPA01_Tambahan-akunpejabat-negara_2025.pdf', '/wp-content/uploads/2025/01/POK_DIPA01_Tambahan-akunpejabat-negara_2025.pdf'))
WHERE p.slug = 'pok' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;

-- realisasi-anggaran (45)
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Ketersediaan Dana DIPA 04', 2024, 'Desember 2024', NULL, '04 / 526719', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-04.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-04.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-04.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-04.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-04.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-04.pdf', '/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-04.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-04.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-04.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-04.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-04.pdf', '/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-04.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 04 November 2024', 2024, 'November 2024', NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-04.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-04.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-04.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-04.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-04.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-04.pdf', '/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-04.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-04.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-04.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-04.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-04.pdf', '/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-04.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 04 Oktober 2024', 2024, 'Oktober 2024', NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/11/LRA_SP2D_04_Oktober_2024.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/11/LRA_SP2D_04_Oktober_2024.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/11/LRA_SP2D_04_Oktober_2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/11/LRA_SP2D_04_Oktober_2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/11/LRA_SP2D_04_Oktober_2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/11/LRA_SP2D_04_Oktober_2024.pdf', '/wp-content/uploads/2024/11/LRA_SP2D_04_Oktober_2024.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/11/LRA_SP2D_04_Oktober_2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/11/LRA_SP2D_04_Oktober_2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/11/LRA_SP2D_04_Oktober_2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/11/LRA_SP2D_04_Oktober_2024.pdf', '/wp-content/uploads/2024/11/LRA_SP2D_04_Oktober_2024.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 04 September 2024', 2024, 'September 2024', NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_September-2024.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_September-2024.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_September-2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_September-2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_September-2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_September-2024.pdf', '/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_September-2024.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_September-2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_September-2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_September-2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_September-2024.pdf', '/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_September-2024.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 04 Agustus 2024', 2024, 'Agustus 2024', NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Agustus-2024.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Agustus-2024.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Agustus-2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Agustus-2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Agustus-2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Agustus-2024.pdf', '/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Agustus-2024.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Agustus-2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Agustus-2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Agustus-2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Agustus-2024.pdf', '/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Agustus-2024.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 04 Juli 2024', 2024, 'Juli 2024', NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Juli-2024.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Juli-2024.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Juli-2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Juli-2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Juli-2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Juli-2024.pdf', '/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Juli-2024.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Juli-2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Juli-2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Juli-2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Juli-2024.pdf', '/wp-content/uploads/2024/10/LRA_SP2D_dipa-04_Juli-2024.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 04 Juni 2024', 2024, 'Juni 2024', NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Juni.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Juni.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Juni.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Juni.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Juni.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Juni.pdf', '/wp-content/uploads/2024/07/Dipa-04-Juni.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Juni.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Juni.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Juni.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Juni.pdf', '/wp-content/uploads/2024/07/Dipa-04-Juni.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 04 Mei 2024', 2024, 'Mei 2024', NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Mei.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Mei.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Mei.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Mei.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Mei.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Mei.pdf', '/wp-content/uploads/2024/07/Dipa-04-Mei.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Mei.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Mei.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Mei.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Mei.pdf', '/wp-content/uploads/2024/07/Dipa-04-Mei.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 04 April 2024', 2024, 'April 2024', NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Apr.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Apr.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Apr.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Apr.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Apr.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Apr.pdf', '/wp-content/uploads/2024/07/Dipa-04-Apr.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Apr.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Apr.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Apr.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Apr.pdf', '/wp-content/uploads/2024/07/Dipa-04-Apr.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 04 Maret 2024', 2024, 'Maret 2024', NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Maret.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Maret.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Maret.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Maret.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Maret.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Maret.pdf', '/wp-content/uploads/2024/07/Dipa-04-Maret.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Maret.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Maret.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Maret.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Maret.pdf', '/wp-content/uploads/2024/07/Dipa-04-Maret.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 04 Februari 2024', 2024, 'Februari 2024', NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Feb.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Feb.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Feb.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Feb.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Feb.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Feb.pdf', '/wp-content/uploads/2024/07/Dipa-04-Feb.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Feb.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Feb.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Feb.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Feb.pdf', '/wp-content/uploads/2024/07/Dipa-04-Feb.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 04 Januari 2024', 2024, 'Januari 2024', NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Jan.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Jan.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Jan.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Jan.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Jan.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Jan.pdf', '/wp-content/uploads/2024/07/Dipa-04-Jan.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Jan.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Jan.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Jan.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-04-Jan.pdf', '/wp-content/uploads/2024/07/Dipa-04-Jan.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Ketersediaan Dana DIPA 01', 2024, 'Desember 2024', NULL, '01 / 526718', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-01.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-01.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-01.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-01.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-01.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-01.pdf', '/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-01.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-01.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-01.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-01.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-01.pdf', '/wp-content/uploads/2025/01/LRA-Des-2024-DIPA-01.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 November 2024', 2024, 'November 2024', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-01.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-01.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-01.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-01.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-01.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-01.pdf', '/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-01.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-01.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-01.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-01.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-01.pdf', '/wp-content/uploads/2025/01/LRA-Nov-2024-DIPA-01.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 Oktober 2024', 2024, 'Oktober 2024', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/11/LRA_SP2D_Oktober_2024.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/11/LRA_SP2D_Oktober_2024.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/11/LRA_SP2D_Oktober_2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/11/LRA_SP2D_Oktober_2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/11/LRA_SP2D_Oktober_2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/11/LRA_SP2D_Oktober_2024.pdf', '/wp-content/uploads/2024/11/LRA_SP2D_Oktober_2024.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/11/LRA_SP2D_Oktober_2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/11/LRA_SP2D_Oktober_2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/11/LRA_SP2D_Oktober_2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/11/LRA_SP2D_Oktober_2024.pdf', '/wp-content/uploads/2024/11/LRA_SP2D_Oktober_2024.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 September 2024', 2024, 'September 2024', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_September-2024.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_September-2024.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_September-2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_September-2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_September-2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_September-2024.pdf', '/wp-content/uploads/2024/10/LRA_526718_September-2024.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_September-2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_September-2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_September-2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_September-2024.pdf', '/wp-content/uploads/2024/10/LRA_526718_September-2024.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 Agustus 2024', 2024, 'Agustus 2024', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_Agustus-2024.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_Agustus-2024.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_Agustus-2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_Agustus-2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_Agustus-2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_Agustus-2024.pdf', '/wp-content/uploads/2024/10/LRA_526718_Agustus-2024.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_Agustus-2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_Agustus-2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_Agustus-2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_Agustus-2024.pdf', '/wp-content/uploads/2024/10/LRA_526718_Agustus-2024.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 Juli 2024', 2024, 'Juli 2024', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_Juli-2024.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_Juli-2024.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_Juli-2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_Juli-2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_Juli-2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_Juli-2024.pdf', '/wp-content/uploads/2024/10/LRA_526718_Juli-2024.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_Juli-2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_Juli-2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_Juli-2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/10/LRA_526718_Juli-2024.pdf', '/wp-content/uploads/2024/10/LRA_526718_Juli-2024.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 Juni 2024', 2024, 'Juni 2024', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Laporan-Fa-Detail-16-Segmen-2024-06-28T161844.921.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Laporan-Fa-Detail-16-Segmen-2024-06-28T161844.921.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Laporan-Fa-Detail-16-Segmen-2024-06-28T161844.921.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/07/Laporan-Fa-Detail-16-Segmen-2024-06-28T161844.921.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Laporan-Fa-Detail-16-Segmen-2024-06-28T161844.921.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Laporan-Fa-Detail-16-Segmen-2024-06-28T161844.921.pdf', '/wp-content/uploads/2024/07/Laporan-Fa-Detail-16-Segmen-2024-06-28T161844.921.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Laporan-Fa-Detail-16-Segmen-2024-06-28T161844.921.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/07/Laporan-Fa-Detail-16-Segmen-2024-06-28T161844.921.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Laporan-Fa-Detail-16-Segmen-2024-06-28T161844.921.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Laporan-Fa-Detail-16-Segmen-2024-06-28T161844.921.pdf', '/wp-content/uploads/2024/07/Laporan-Fa-Detail-16-Segmen-2024-06-28T161844.921.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 Mei 2024', 2024, 'Mei 2024', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-01-Mei.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-01-Mei.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-01-Mei.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-01-Mei.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-01-Mei.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-01-Mei.pdf', '/wp-content/uploads/2024/07/Dipa-01-Mei.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-01-Mei.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-01-Mei.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-01-Mei.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/07/Dipa-01-Mei.pdf', '/wp-content/uploads/2024/07/Dipa-01-Mei.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 April 2024', 2024, 'April 2024', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-April_2024.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-April_2024.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-April_2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-April_2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-April_2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-April_2024.pdf', '/wp-content/uploads/2024/05/Realisasi-Anggaran-April_2024.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-April_2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-April_2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-April_2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-April_2024.pdf', '/wp-content/uploads/2024/05/Realisasi-Anggaran-April_2024.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 Maret 2024', 2024, 'Maret 2024', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Maret_2024.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Maret_2024.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Maret_2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Maret_2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Maret_2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Maret_2024.pdf', '/wp-content/uploads/2024/05/Realisasi-Anggaran-Maret_2024.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Maret_2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Maret_2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Maret_2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Maret_2024.pdf', '/wp-content/uploads/2024/05/Realisasi-Anggaran-Maret_2024.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 Februari 2024', 2024, 'Februari 2024', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Februari_2024.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Februari_2024.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Februari_2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Februari_2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Februari_2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Februari_2024.pdf', '/wp-content/uploads/2024/05/Realisasi-Anggaran-Februari_2024.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Februari_2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Februari_2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Februari_2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Februari_2024.pdf', '/wp-content/uploads/2024/05/Realisasi-Anggaran-Februari_2024.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 Januari 2024', 2024, 'Januari 2024', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Januari_2024.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Januari_2024.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Januari_2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Januari_2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Januari_2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Januari_2024.pdf', '/wp-content/uploads/2024/05/Realisasi-Anggaran-Januari_2024.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Januari_2024.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Januari_2024.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Januari_2024.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/Realisasi-Anggaran-Januari_2024.pdf', '/wp-content/uploads/2024/05/Realisasi-Anggaran-Januari_2024.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 04 November 2025', 2025, 'November 2025', NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-04_November-.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-04_November-.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-04_November-.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-04_November-.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-04_November-.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-04_November-.pdf', '/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-04_November-.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-04_November-.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-04_November-.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-04_November-.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-04_November-.pdf', '/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-04_November-.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 04 Oktober 2025', 2025, 'Oktober 2025', NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-04.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-04.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-04.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-04.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-04.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-04.pdf', '/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-04.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-04.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-04.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-04.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-04.pdf', '/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-04.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Ketersediaan Dana DIPA 04', 2025, 'September 2025', NULL, '04 / 526719', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-September_Dipa04_2025.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-September_Dipa04_2025.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-September_Dipa04_2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-September_Dipa04_2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-September_Dipa04_2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-September_Dipa04_2025.pdf', '/wp-content/uploads/2025/09/LRA-September_Dipa04_2025.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-September_Dipa04_2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-September_Dipa04_2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-September_Dipa04_2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-September_Dipa04_2025.pdf', '/wp-content/uploads/2025/09/LRA-September_Dipa04_2025.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 04 Juli 2025', 2025, 'Juli 2025', NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juli_Dipa04_2025-1.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juli_Dipa04_2025-1.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juli_Dipa04_2025-1.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juli_Dipa04_2025-1.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juli_Dipa04_2025-1.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juli_Dipa04_2025-1.pdf', '/wp-content/uploads/2025/08/LRA-Juli_Dipa04_2025-1.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juli_Dipa04_2025-1.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juli_Dipa04_2025-1.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juli_Dipa04_2025-1.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juli_Dipa04_2025-1.pdf', '/wp-content/uploads/2025/08/LRA-Juli_Dipa04_2025-1.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 04 Juni 2025', 2025, 'Juni 2025', NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juni_Dipa04_2025-1.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juni_Dipa04_2025-1.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juni_Dipa04_2025-1.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juni_Dipa04_2025-1.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juni_Dipa04_2025-1.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juni_Dipa04_2025-1.pdf', '/wp-content/uploads/2025/08/LRA-Juni_Dipa04_2025-1.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juni_Dipa04_2025-1.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juni_Dipa04_2025-1.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juni_Dipa04_2025-1.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juni_Dipa04_2025-1.pdf', '/wp-content/uploads/2025/08/LRA-Juni_Dipa04_2025-1.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 04 Mei 2025', 2025, 'Mei 2025', NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Mei_Dipa04_2025-1.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Mei_Dipa04_2025-1.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Mei_Dipa04_2025-1.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Mei_Dipa04_2025-1.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Mei_Dipa04_2025-1.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Mei_Dipa04_2025-1.pdf', '/wp-content/uploads/2025/08/LRA-Mei_Dipa04_2025-1.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Mei_Dipa04_2025-1.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Mei_Dipa04_2025-1.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Mei_Dipa04_2025-1.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Mei_Dipa04_2025-1.pdf', '/wp-content/uploads/2025/08/LRA-Mei_Dipa04_2025-1.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 04 April 2025', 2025, 'April 2025', NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_April_SP2DSAKTI_2025.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_April_SP2DSAKTI_2025.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_April_SP2DSAKTI_2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_April_SP2DSAKTI_2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_April_SP2DSAKTI_2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_April_SP2DSAKTI_2025.pdf', '/wp-content/uploads/2025/05/LRA04_April_SP2DSAKTI_2025.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_April_SP2DSAKTI_2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_April_SP2DSAKTI_2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_April_SP2DSAKTI_2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_April_SP2DSAKTI_2025.pdf', '/wp-content/uploads/2025/05/LRA04_April_SP2DSAKTI_2025.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 04 Maret 2025', 2025, 'Maret 2025', NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Maret_SP2DSAKTI_2025.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Maret_SP2DSAKTI_2025.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Maret_SP2DSAKTI_2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Maret_SP2DSAKTI_2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Maret_SP2DSAKTI_2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Maret_SP2DSAKTI_2025.pdf', '/wp-content/uploads/2025/05/LRA04_Maret_SP2DSAKTI_2025.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Maret_SP2DSAKTI_2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Maret_SP2DSAKTI_2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Maret_SP2DSAKTI_2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Maret_SP2DSAKTI_2025.pdf', '/wp-content/uploads/2025/05/LRA04_Maret_SP2DSAKTI_2025.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 04 Februari 2025', 2025, 'Februari 2025', NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Februari_SP2DSAKTI_2025.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Februari_SP2DSAKTI_2025.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Februari_SP2DSAKTI_2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Februari_SP2DSAKTI_2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Februari_SP2DSAKTI_2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Februari_SP2DSAKTI_2025.pdf', '/wp-content/uploads/2025/05/LRA04_Februari_SP2DSAKTI_2025.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Februari_SP2DSAKTI_2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Februari_SP2DSAKTI_2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Februari_SP2DSAKTI_2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Februari_SP2DSAKTI_2025.pdf', '/wp-content/uploads/2025/05/LRA04_Februari_SP2DSAKTI_2025.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 04 Januari 2025', 2025, 'Januari 2025', NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Januari_SP2DSAKTI_2025.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Januari_SP2DSAKTI_2025.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Januari_SP2DSAKTI_2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Januari_SP2DSAKTI_2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Januari_SP2DSAKTI_2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Januari_SP2DSAKTI_2025.pdf', '/wp-content/uploads/2025/05/LRA04_Januari_SP2DSAKTI_2025.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Januari_SP2DSAKTI_2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Januari_SP2DSAKTI_2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Januari_SP2DSAKTI_2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA04_Januari_SP2DSAKTI_2025.pdf', '/wp-content/uploads/2025/05/LRA04_Januari_SP2DSAKTI_2025.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 November 2025', 2025, 'November 2025', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-01_November-.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-01_November-.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-01_November-.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-01_November-.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-01_November-.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-01_November-.pdf', '/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-01_November-.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-01_November-.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-01_November-.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-01_November-.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-01_November-.pdf', '/wp-content/uploads/2025/12/Laporan-Fa-Detail-Dipa-01_November-.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 Oktober 2025', 2025, 'Oktober 2025', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-01.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-01.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-01.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-01.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-01.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-01.pdf', '/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-01.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-01.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-01.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-01.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-01.pdf', '/wp-content/uploads/2025/11/Laporan-Fa-Detail-Akrual-November-DIPA-01.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi SP2D DIPA 01', 2025, 'September 2025', NULL, '01 / 526718', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-September_Dipa01_2025.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-September_Dipa01_2025.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-September_Dipa01_2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-September_Dipa01_2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-September_Dipa01_2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-September_Dipa01_2025.pdf', '/wp-content/uploads/2025/09/LRA-September_Dipa01_2025.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-September_Dipa01_2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-September_Dipa01_2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-September_Dipa01_2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-September_Dipa01_2025.pdf', '/wp-content/uploads/2025/09/LRA-September_Dipa01_2025.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 Agustus 2025', 2025, 'Agustus 2025', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-Agustus_Dipa01_2025.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-Agustus_Dipa01_2025.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-Agustus_Dipa01_2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-Agustus_Dipa01_2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-Agustus_Dipa01_2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-Agustus_Dipa01_2025.pdf', '/wp-content/uploads/2025/09/LRA-Agustus_Dipa01_2025.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-Agustus_Dipa01_2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-Agustus_Dipa01_2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-Agustus_Dipa01_2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/09/LRA-Agustus_Dipa01_2025.pdf', '/wp-content/uploads/2025/09/LRA-Agustus_Dipa01_2025.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 Juli 2025', 2025, 'Juli 2025', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juli_Dipa01_2025-1.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juli_Dipa01_2025-1.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juli_Dipa01_2025-1.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juli_Dipa01_2025-1.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juli_Dipa01_2025-1.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juli_Dipa01_2025-1.pdf', '/wp-content/uploads/2025/08/LRA-Juli_Dipa01_2025-1.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juli_Dipa01_2025-1.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juli_Dipa01_2025-1.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juli_Dipa01_2025-1.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juli_Dipa01_2025-1.pdf', '/wp-content/uploads/2025/08/LRA-Juli_Dipa01_2025-1.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 Juni 2025', 2025, 'Juni 2025', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juni_Dipa01_2025-1.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juni_Dipa01_2025-1.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juni_Dipa01_2025-1.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juni_Dipa01_2025-1.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juni_Dipa01_2025-1.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juni_Dipa01_2025-1.pdf', '/wp-content/uploads/2025/08/LRA-Juni_Dipa01_2025-1.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juni_Dipa01_2025-1.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juni_Dipa01_2025-1.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juni_Dipa01_2025-1.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Juni_Dipa01_2025-1.pdf', '/wp-content/uploads/2025/08/LRA-Juni_Dipa01_2025-1.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 Mei 2025', 2025, 'Mei 2025', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Mei_Dipa01_2025.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Mei_Dipa01_2025.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Mei_Dipa01_2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Mei_Dipa01_2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Mei_Dipa01_2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Mei_Dipa01_2025.pdf', '/wp-content/uploads/2025/08/LRA-Mei_Dipa01_2025.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Mei_Dipa01_2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Mei_Dipa01_2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Mei_Dipa01_2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/08/LRA-Mei_Dipa01_2025.pdf', '/wp-content/uploads/2025/08/LRA-Mei_Dipa01_2025.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 April 2025', 2025, 'April 2025', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_April-2025.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_April-2025.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_April-2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_April-2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_April-2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_April-2025.pdf', '/wp-content/uploads/2025/05/LRA_SP2DSAKTI_April-2025.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_April-2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_April-2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_April-2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_April-2025.pdf', '/wp-content/uploads/2025/05/LRA_SP2DSAKTI_April-2025.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 Maret 2025', 2025, 'Maret 2025', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Maret-2025.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Maret-2025.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Maret-2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Maret-2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Maret-2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Maret-2025.pdf', '/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Maret-2025.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Maret-2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Maret-2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Maret-2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Maret-2025.pdf', '/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Maret-2025.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 Februari 2025', 2025, 'Februari 2025', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Februari-2025.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Februari-2025.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Februari-2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Februari-2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Februari-2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Februari-2025.pdf', '/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Februari-2025.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Februari-2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Februari-2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Februari-2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Februari-2025.pdf', '/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Februari-2025.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Laporan Realisasi Anggaran DIPA 01 Januari 2025', 2025, 'Januari 2025', NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Januari-2025.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Januari-2025.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Januari-2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Januari-2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Januari-2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Januari-2025.pdf', '/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Januari-2025.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Januari-2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Januari-2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Januari-2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Januari-2025.pdf', '/wp-content/uploads/2025/05/LRA_SP2DSAKTI_Januari-2025.pdf'))
WHERE p.slug = 'realisasi-anggaran' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;

-- rencana-dan-kinerja (3)
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Rencana Aksi Kinerja 2024', 2024, NULL, NULL, NULL, 'https://pta-papuabarat.go.id/wp-content/uploads/2024/05/RENCANA_AKSI_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2024/05/RENCANA_AKSI_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/05/RENCANA_AKSI_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/05/RENCANA_AKSI_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/RENCANA_AKSI_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/RENCANA_AKSI_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN.pdf', '/wp-content/uploads/2024/05/RENCANA_AKSI_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2024/05/RENCANA_AKSI_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2024/05/RENCANA_AKSI_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/RENCANA_AKSI_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2024/05/RENCANA_AKSI_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN.pdf', '/wp-content/uploads/2024/05/RENCANA_AKSI_3300_526718_PENGADILAN-TINGGI-AGAMA-PAPUA-BARAT_2024__VUtDL1lPOXMvVFhN.pdf'))
WHERE p.slug = 'rencana-dan-kinerja' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Rencana Aksi Perjanjian Kinerja 2025', 2025, NULL, NULL, NULL, 'https://pta-papuabarat.go.id/wp-content/uploads/2025/09/6_RENCANA-AKSI-2025.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2025/09/6_RENCANA-AKSI-2025.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/09/6_RENCANA-AKSI-2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/09/6_RENCANA-AKSI-2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/09/6_RENCANA-AKSI-2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/09/6_RENCANA-AKSI-2025.pdf', '/wp-content/uploads/2025/09/6_RENCANA-AKSI-2025.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2025/09/6_RENCANA-AKSI-2025.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2025/09/6_RENCANA-AKSI-2025.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2025/09/6_RENCANA-AKSI-2025.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2025/09/6_RENCANA-AKSI-2025.pdf', '/wp-content/uploads/2025/09/6_RENCANA-AKSI-2025.pdf'))
WHERE p.slug = 'rencana-dan-kinerja' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, '02 REVIU RENCANA KINERJA 2026', 2026, NULL, NULL, NULL, 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026-1.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026-1.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026-1.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026-1.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026-1.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026-1.pdf', '/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026-1.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026-1.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026-1.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026-1.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026-1.pdf', '/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026-1.pdf'))
WHERE p.slug = 'rencana-dan-kinerja' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;

-- renstra (2)
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Rancangan Renstra 2020-2024', 2020, '2020-2024', 'Rancangan', NULL, 'https://drive.google.com/file/d/17N5ljxu4z62k1T33OvKcwGFvF-eQsLW4/view', 'https://drive.google.com/file/d/17N5ljxu4z62k1T33OvKcwGFvF-eQsLW4/view', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source = 'https://drive.google.com/file/d/17N5ljxu4z62k1T33OvKcwGFvF-eQsLW4' OR d.external_url = 'https://drive.google.com/file/d/17N5ljxu4z62k1T33OvKcwGFvF-eQsLW4'
            OR d.source LIKE 'https://drive.google.com/file/d/17N5ljxu4z62k1T33OvKcwGFvF-eQsLW4/%' ESCAPE '!' OR d.external_url LIKE 'https://drive.google.com/file/d/17N5ljxu4z62k1T33OvKcwGFvF-eQsLW4/%' ESCAPE '!')
WHERE p.slug = 'renstra' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Reviu Renstra 2025-2029', 2025, '2025-2029', 'Reviu', NULL, 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/01_REVIU-RENSTRA-2025-2029.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/01_REVIU-RENSTRA-2025-2029.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2026/07/01_REVIU-RENSTRA-2025-2029.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2026/07/01_REVIU-RENSTRA-2025-2029.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/01_REVIU-RENSTRA-2025-2029.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/01_REVIU-RENSTRA-2025-2029.pdf', '/wp-content/uploads/2026/07/01_REVIU-RENSTRA-2025-2029.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2026/07/01_REVIU-RENSTRA-2025-2029.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2026/07/01_REVIU-RENSTRA-2025-2029.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/01_REVIU-RENSTRA-2025-2029.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/01_REVIU-RENSTRA-2025-2029.pdf', '/wp-content/uploads/2026/07/01_REVIU-RENSTRA-2025-2029.pdf'))
WHERE p.slug = 'renstra' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;

-- rkt (3)
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Rencana Kinerja Tahunan 2023', 2023, NULL, NULL, NULL, 'https://drive.google.com/file/d/1KjZXdclI7ZBfkc99eJRNs6LqLx401s77/view', 'https://drive.google.com/file/d/1KjZXdclI7ZBfkc99eJRNs6LqLx401s77/view', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source = 'https://drive.google.com/file/d/1KjZXdclI7ZBfkc99eJRNs6LqLx401s77' OR d.external_url = 'https://drive.google.com/file/d/1KjZXdclI7ZBfkc99eJRNs6LqLx401s77'
            OR d.source LIKE 'https://drive.google.com/file/d/1KjZXdclI7ZBfkc99eJRNs6LqLx401s77/%' ESCAPE '!' OR d.external_url LIKE 'https://drive.google.com/file/d/1KjZXdclI7ZBfkc99eJRNs6LqLx401s77/%' ESCAPE '!')
WHERE p.slug = 'rkt' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Rencana Kinerja Tahunan 2025', 2025, NULL, NULL, NULL, 'https://drive.google.com/file/d/1HJmEsFgHmAx_LEdOJ1PdZfTs03zEKZVt/view', 'https://drive.google.com/file/d/1HJmEsFgHmAx_LEdOJ1PdZfTs03zEKZVt/view', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source = 'https://drive.google.com/file/d/1HJmEsFgHmAx_LEdOJ1PdZfTs03zEKZVt' OR d.external_url = 'https://drive.google.com/file/d/1HJmEsFgHmAx_LEdOJ1PdZfTs03zEKZVt'
            OR d.source LIKE 'https://drive.google.com/file/d/1HJmEsFgHmAx!_LEdOJ1PdZfTs03zEKZVt/%' ESCAPE '!' OR d.external_url LIKE 'https://drive.google.com/file/d/1HJmEsFgHmAx!_LEdOJ1PdZfTs03zEKZVt/%' ESCAPE '!')
WHERE p.slug = 'rkt' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;
INSERT INTO transparency_documents (page_id, title, year, period, version, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, 'Reviu Rencana Kinerja Tahunan 2026', 2026, NULL, 'Reviu', NULL, 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026.pdf', 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026.pdf', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages AS p
LEFT JOIN transparency_documents AS d ON d.page_id = p.id
    AND (d.source IN ('https://pta-papuabarat.go.id/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026.pdf', '/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026.pdf')
            OR d.external_url IN ('https://pta-papuabarat.go.id/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026.pdf', 'http://pta-papuabarat.go.id/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026.pdf', 'https://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026.pdf', 'http://www.pta-papuabarat.go.id/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026.pdf', '/wp-content/uploads/2026/07/02_REVIU-RENCANA-KINERJA-2026.pdf'))
WHERE p.slug = 'rkt' AND p.menu_group = 'transparansi' AND p.is_active = 1
  AND d.id IS NULL;

COMMIT;
