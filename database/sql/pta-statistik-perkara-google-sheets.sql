-- PTA Papua Barat: rekap perkara banding dari Google Sheets publik.
-- Pasang pembaruan kode yang membaca case_statistics_sheet_url sebelum mengimpor.
-- Tidak mengubah tabel case_statistics dan tidak mengganti pengaturan yang sudah ada.

INSERT INTO settings (`key`, `value`, created_at, updated_at)
SELECT sheet.config_key, sheet.config_value, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM (
    SELECT 'case_statistics_sheet_url' AS config_key,
           'https://docs.google.com/spreadsheets/d/e/2PACX-1vRCJIizCuAW-J2iAH1fG4kAT_TO_50YD1AgpqOnwv8XIrigc8hQh9Fh1RHYxuY-Qg/pubhtml?gid=1898195055&single=true&widget=true&headers=false' AS config_value
) AS sheet
LEFT JOIN settings AS existing ON existing.`key` = sheet.config_key
WHERE existing.id IS NULL;
