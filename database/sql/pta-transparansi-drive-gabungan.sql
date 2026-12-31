-- PTA Papua Barat: 93 entri arsip Drive, termasuk tiga dokumen Desember 2026.
-- Pilih database Laravel yang telah memiliki tabel transparency_documents.
-- Hanya menambah dokumen ke halaman Transparansi yang aktif; entri lama dan draf tidak ditimpa.
-- Dua PDF dari folder CaLK 2026 ditampilkan sebagai lampiran DIPA, bukan sebagai laporan CaLK.
-- Deduplikasi per halaman mengenali tautan Drive dan sumber WordPress untuk kedua PDF DIPA.
-- SQL draf CaLK 2025 tidak termasuk.

START TRANSACTION;

INSERT INTO transparency_documents (page_id, title, year, period, budget_code, source, external_url, published_at, created_at, updated_at)
SELECT p.id, legacy.title, legacy.year, legacy.period, legacy.budget_code,
       legacy.source_url, legacy.external_url, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM (
    SELECT 'catatan-atas-laporan-keuangan-calk' AS slug, 'Laporan BMN Tahunan 2025 (Lampiran)' AS title, 2025 AS year, NULL AS period, NULL AS budget_code, 'https://drive.google.com/file/d/1BJOKOoI87c6Is72pVT21BTvQXeMESWNp/view' AS source_url, 'https://drive.google.com/file/d/1BJOKOoI87c6Is72pVT21BTvQXeMESWNp/view' AS external_url, '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1BJOKOoI87c6Is72pVT21BTvQXeMESWNp([/?#]|$)|(open|uc)[?]([^#]*&)?id=1BJOKOoI87c6Is72pVT21BTvQXeMESWNp([&#]|$))' AS file_pattern
    UNION ALL
    SELECT 'daftar-aset-dan-investasi', 'Buku Barang Aset UAKPB - Ekstrakomptabel 2025', 2025, NULL, NULL, 'https://drive.google.com/file/d/1WWhwZACHcobLPgbRrCA1Lsdbyo6jMune/view', 'https://drive.google.com/file/d/1WWhwZACHcobLPgbRrCA1Lsdbyo6jMune/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1WWhwZACHcobLPgbRrCA1Lsdbyo6jMune([/?#]|$)|(open|uc)[?]([^#]*&)?id=1WWhwZACHcobLPgbRrCA1Lsdbyo6jMune([&#]|$))'
    UNION ALL
    SELECT 'daftar-aset-dan-investasi', 'Buku Barang Aset UAKPB - Intrakomptabel 2025', 2025, NULL, NULL, 'https://drive.google.com/file/d/1RaCl2l2Esa4ZXIuB78-Hl_ILVCCoPqgK/view', 'https://drive.google.com/file/d/1RaCl2l2Esa4ZXIuB78-Hl_ILVCCoPqgK/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1RaCl2l2Esa4ZXIuB78-Hl_ILVCCoPqgK([/?#]|$)|(open|uc)[?]([^#]*&)?id=1RaCl2l2Esa4ZXIuB78-Hl_ILVCCoPqgK([&#]|$))'
    UNION ALL
    SELECT 'dipa', 'DIPA 01 TA 2026', 2026, NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_01_2026.pdf', 'https://drive.google.com/file/d/18I6CxIqK7eETa-y5xdiSla9r2xHqEYHb/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/18I6CxIqK7eETa-y5xdiSla9r2xHqEYHb([/?#]|$)|(open|uc)[?]([^#]*&)?id=18I6CxIqK7eETa-y5xdiSla9r2xHqEYHb([&#]|$))|^(https?://(www[.])?pta-papuabarat[.]go[.]id)?/wp-content/uploads/2026/07/DIPA_01_2026[.]pdf([?#]|$)'
    UNION ALL
    SELECT 'dipa', 'DIPA 04 TA 2026', 2026, NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_04_2026.pdf', 'https://drive.google.com/file/d/1jkuTwsgchrsMizXWavQdCtCaSh1eixGY/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1jkuTwsgchrsMizXWavQdCtCaSh1eixGY([/?#]|$)|(open|uc)[?]([^#]*&)?id=1jkuTwsgchrsMizXWavQdCtCaSh1eixGY([&#]|$))|^(https?://(www[.])?pta-papuabarat[.]go[.]id)?/wp-content/uploads/2026/07/DIPA_04_2026[.]pdf([?#]|$)'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - Januari 2024', 2024, '2024-01', 'DIPA 01', 'https://drive.google.com/file/d/1sooQosSnOVP6LtPrdhA2QJ7xtQJYcn2x/view', 'https://drive.google.com/file/d/1sooQosSnOVP6LtPrdhA2QJ7xtQJYcn2x/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1sooQosSnOVP6LtPrdhA2QJ7xtQJYcn2x([/?#]|$)|(open|uc)[?]([^#]*&)?id=1sooQosSnOVP6LtPrdhA2QJ7xtQJYcn2x([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - Januari 2024', 2024, '2024-01', 'DIPA 04', 'https://drive.google.com/file/d/1E28VkiDMmzZzKo9vuhhrgo_1LCq8M-hB/view', 'https://drive.google.com/file/d/1E28VkiDMmzZzKo9vuhhrgo_1LCq8M-hB/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1E28VkiDMmzZzKo9vuhhrgo_1LCq8M-hB([/?#]|$)|(open|uc)[?]([^#]*&)?id=1E28VkiDMmzZzKo9vuhhrgo_1LCq8M-hB([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - Februari 2024', 2024, '2024-02', 'DIPA 01', 'https://drive.google.com/file/d/1mMXjLgfpHz5p_-QcZhmDWsk_FC_7lNcF/view', 'https://drive.google.com/file/d/1mMXjLgfpHz5p_-QcZhmDWsk_FC_7lNcF/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1mMXjLgfpHz5p_-QcZhmDWsk_FC_7lNcF([/?#]|$)|(open|uc)[?]([^#]*&)?id=1mMXjLgfpHz5p_-QcZhmDWsk_FC_7lNcF([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - Februari 2024', 2024, '2024-02', 'DIPA 04', 'https://drive.google.com/file/d/1bbrNUDWEMbsO9b4-sZAj-iPO7CSfeFQ2/view', 'https://drive.google.com/file/d/1bbrNUDWEMbsO9b4-sZAj-iPO7CSfeFQ2/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1bbrNUDWEMbsO9b4-sZAj-iPO7CSfeFQ2([/?#]|$)|(open|uc)[?]([^#]*&)?id=1bbrNUDWEMbsO9b4-sZAj-iPO7CSfeFQ2([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - Maret 2024', 2024, '2024-03', 'DIPA 01', 'https://drive.google.com/file/d/1aaZZ9FdFs_unBPNqs6_HSdn27pqYRjrl/view', 'https://drive.google.com/file/d/1aaZZ9FdFs_unBPNqs6_HSdn27pqYRjrl/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1aaZZ9FdFs_unBPNqs6_HSdn27pqYRjrl([/?#]|$)|(open|uc)[?]([^#]*&)?id=1aaZZ9FdFs_unBPNqs6_HSdn27pqYRjrl([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - Maret 2024', 2024, '2024-03', 'DIPA 04', 'https://drive.google.com/file/d/1LKG55fOKHEkAoVcBBnzcyerNHj9Gtm0I/view', 'https://drive.google.com/file/d/1LKG55fOKHEkAoVcBBnzcyerNHj9Gtm0I/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1LKG55fOKHEkAoVcBBnzcyerNHj9Gtm0I([/?#]|$)|(open|uc)[?]([^#]*&)?id=1LKG55fOKHEkAoVcBBnzcyerNHj9Gtm0I([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - April 2024', 2024, '2024-04', 'DIPA 01', 'https://drive.google.com/file/d/1J2GFV59nb9r_ku3GbkqnjrdQNo0Voulr/view', 'https://drive.google.com/file/d/1J2GFV59nb9r_ku3GbkqnjrdQNo0Voulr/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1J2GFV59nb9r_ku3GbkqnjrdQNo0Voulr([/?#]|$)|(open|uc)[?]([^#]*&)?id=1J2GFV59nb9r_ku3GbkqnjrdQNo0Voulr([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - April 2024', 2024, '2024-04', 'DIPA 04', 'https://drive.google.com/file/d/1VcVC25MFC93iFqRiO3agNvi7shwcHO07/view', 'https://drive.google.com/file/d/1VcVC25MFC93iFqRiO3agNvi7shwcHO07/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1VcVC25MFC93iFqRiO3agNvi7shwcHO07([/?#]|$)|(open|uc)[?]([^#]*&)?id=1VcVC25MFC93iFqRiO3agNvi7shwcHO07([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - Mei 2024', 2024, '2024-05', 'DIPA 01', 'https://drive.google.com/file/d/1LTK0cvw5mIcWEow0IuxFkYqUt4ayBUZF/view', 'https://drive.google.com/file/d/1LTK0cvw5mIcWEow0IuxFkYqUt4ayBUZF/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1LTK0cvw5mIcWEow0IuxFkYqUt4ayBUZF([/?#]|$)|(open|uc)[?]([^#]*&)?id=1LTK0cvw5mIcWEow0IuxFkYqUt4ayBUZF([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - Mei 2024', 2024, '2024-05', 'DIPA 04', 'https://drive.google.com/file/d/19NuiMcdss4TmKRTgu17wVnRKPKdN2DIK/view', 'https://drive.google.com/file/d/19NuiMcdss4TmKRTgu17wVnRKPKdN2DIK/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/19NuiMcdss4TmKRTgu17wVnRKPKdN2DIK([/?#]|$)|(open|uc)[?]([^#]*&)?id=19NuiMcdss4TmKRTgu17wVnRKPKdN2DIK([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - Juni 2024', 2024, '2024-06', 'DIPA 01', 'https://drive.google.com/file/d/1J9FKCa4xuUOweEt0xul_mW6A30yQ9shG/view', 'https://drive.google.com/file/d/1J9FKCa4xuUOweEt0xul_mW6A30yQ9shG/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1J9FKCa4xuUOweEt0xul_mW6A30yQ9shG([/?#]|$)|(open|uc)[?]([^#]*&)?id=1J9FKCa4xuUOweEt0xul_mW6A30yQ9shG([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - Juni 2024', 2024, '2024-06', 'DIPA 04', 'https://drive.google.com/file/d/1qxIZ6bSOY5B__oXxKItBcXxIW3hsxtiU/view', 'https://drive.google.com/file/d/1qxIZ6bSOY5B__oXxKItBcXxIW3hsxtiU/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1qxIZ6bSOY5B__oXxKItBcXxIW3hsxtiU([/?#]|$)|(open|uc)[?]([^#]*&)?id=1qxIZ6bSOY5B__oXxKItBcXxIW3hsxtiU([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - Juli 2024', 2024, '2024-07', 'DIPA 01', 'https://drive.google.com/file/d/1Pm3ob8aQDld58V9RlC3-7d6VboYaUHFA/view', 'https://drive.google.com/file/d/1Pm3ob8aQDld58V9RlC3-7d6VboYaUHFA/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1Pm3ob8aQDld58V9RlC3-7d6VboYaUHFA([/?#]|$)|(open|uc)[?]([^#]*&)?id=1Pm3ob8aQDld58V9RlC3-7d6VboYaUHFA([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - Juli 2024', 2024, '2024-07', 'DIPA 04', 'https://drive.google.com/file/d/1-N3FSA1ygCU0YSdqEsp78HNBGfEtdbuc/view', 'https://drive.google.com/file/d/1-N3FSA1ygCU0YSdqEsp78HNBGfEtdbuc/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1-N3FSA1ygCU0YSdqEsp78HNBGfEtdbuc([/?#]|$)|(open|uc)[?]([^#]*&)?id=1-N3FSA1ygCU0YSdqEsp78HNBGfEtdbuc([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - Agustus 2024', 2024, '2024-08', 'DIPA 01', 'https://drive.google.com/file/d/15eXH_iMYXmq6qf5yCWsbbk5ok4yKY-r6/view', 'https://drive.google.com/file/d/15eXH_iMYXmq6qf5yCWsbbk5ok4yKY-r6/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/15eXH_iMYXmq6qf5yCWsbbk5ok4yKY-r6([/?#]|$)|(open|uc)[?]([^#]*&)?id=15eXH_iMYXmq6qf5yCWsbbk5ok4yKY-r6([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - Agustus 2024', 2024, '2024-08', 'DIPA 04', 'https://drive.google.com/file/d/1vRUHON9ghyl5u9t7Pk8OCFuj6o6svPPA/view', 'https://drive.google.com/file/d/1vRUHON9ghyl5u9t7Pk8OCFuj6o6svPPA/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1vRUHON9ghyl5u9t7Pk8OCFuj6o6svPPA([/?#]|$)|(open|uc)[?]([^#]*&)?id=1vRUHON9ghyl5u9t7Pk8OCFuj6o6svPPA([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - September 2024', 2024, '2024-09', 'DIPA 01', 'https://drive.google.com/file/d/1EhN93SprUQKJZ_YXRiwXJXD_WTdjJR_c/view', 'https://drive.google.com/file/d/1EhN93SprUQKJZ_YXRiwXJXD_WTdjJR_c/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1EhN93SprUQKJZ_YXRiwXJXD_WTdjJR_c([/?#]|$)|(open|uc)[?]([^#]*&)?id=1EhN93SprUQKJZ_YXRiwXJXD_WTdjJR_c([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - September 2024', 2024, '2024-09', 'DIPA 04', 'https://drive.google.com/file/d/1JDehB7p_ETGe1gTwdwQdZYsv5LnsumAx/view', 'https://drive.google.com/file/d/1JDehB7p_ETGe1gTwdwQdZYsv5LnsumAx/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1JDehB7p_ETGe1gTwdwQdZYsv5LnsumAx([/?#]|$)|(open|uc)[?]([^#]*&)?id=1JDehB7p_ETGe1gTwdwQdZYsv5LnsumAx([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - Oktober 2024', 2024, '2024-10', 'DIPA 01', 'https://drive.google.com/file/d/1ZDyobT6HYjStIcpO05LTxr_YTn7hBmi-/view', 'https://drive.google.com/file/d/1ZDyobT6HYjStIcpO05LTxr_YTn7hBmi-/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1ZDyobT6HYjStIcpO05LTxr_YTn7hBmi-([/?#]|$)|(open|uc)[?]([^#]*&)?id=1ZDyobT6HYjStIcpO05LTxr_YTn7hBmi-([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - Oktober 2024', 2024, '2024-10', 'DIPA 04', 'https://drive.google.com/file/d/1oKReg-4_yNp6o3rhKwRRRbH3E16jrfoq/view', 'https://drive.google.com/file/d/1oKReg-4_yNp6o3rhKwRRRbH3E16jrfoq/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1oKReg-4_yNp6o3rhKwRRRbH3E16jrfoq([/?#]|$)|(open|uc)[?]([^#]*&)?id=1oKReg-4_yNp6o3rhKwRRRbH3E16jrfoq([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - November 2024', 2024, '2024-11', 'DIPA 01', 'https://drive.google.com/file/d/17w17AHwFsuEXA-ie7Cm3CNSThwRxoI59/view', 'https://drive.google.com/file/d/17w17AHwFsuEXA-ie7Cm3CNSThwRxoI59/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/17w17AHwFsuEXA-ie7Cm3CNSThwRxoI59([/?#]|$)|(open|uc)[?]([^#]*&)?id=17w17AHwFsuEXA-ie7Cm3CNSThwRxoI59([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - November 2024', 2024, '2024-11', 'DIPA 04', 'https://drive.google.com/file/d/1kKTNrUT3e5LzKGwoN0UEjsvkBq8UaqGd/view', 'https://drive.google.com/file/d/1kKTNrUT3e5LzKGwoN0UEjsvkBq8UaqGd/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1kKTNrUT3e5LzKGwoN0UEjsvkBq8UaqGd([/?#]|$)|(open|uc)[?]([^#]*&)?id=1kKTNrUT3e5LzKGwoN0UEjsvkBq8UaqGd([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - Desember 2024', 2024, '2024-12', 'DIPA 01', 'https://drive.google.com/file/d/1A9gxQW9jJN5wkHDKFAZ_Xa6XQnDoZ5TQ/view', 'https://drive.google.com/file/d/1A9gxQW9jJN5wkHDKFAZ_Xa6XQnDoZ5TQ/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1A9gxQW9jJN5wkHDKFAZ_Xa6XQnDoZ5TQ([/?#]|$)|(open|uc)[?]([^#]*&)?id=1A9gxQW9jJN5wkHDKFAZ_Xa6XQnDoZ5TQ([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - Desember 2024', 2024, '2024-12', 'DIPA 04', 'https://drive.google.com/file/d/1ZXwn0XsCuUKCX8GRaekuLXOk4216FShB/view', 'https://drive.google.com/file/d/1ZXwn0XsCuUKCX8GRaekuLXOk4216FShB/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1ZXwn0XsCuUKCX8GRaekuLXOk4216FShB([/?#]|$)|(open|uc)[?]([^#]*&)?id=1ZXwn0XsCuUKCX8GRaekuLXOk4216FShB([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - Januari 2025', 2025, '2025-01', 'DIPA 01', 'https://drive.google.com/file/d/1wSB0MmMFuQrVEgxio1HKuXvOMldWSf3f/view', 'https://drive.google.com/file/d/1wSB0MmMFuQrVEgxio1HKuXvOMldWSf3f/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1wSB0MmMFuQrVEgxio1HKuXvOMldWSf3f([/?#]|$)|(open|uc)[?]([^#]*&)?id=1wSB0MmMFuQrVEgxio1HKuXvOMldWSf3f([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - Januari 2025', 2025, '2025-01', 'DIPA 04', 'https://drive.google.com/file/d/1BN2aVwezFb2LZtUidPj51IpGRIJi0i7g/view', 'https://drive.google.com/file/d/1BN2aVwezFb2LZtUidPj51IpGRIJi0i7g/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1BN2aVwezFb2LZtUidPj51IpGRIJi0i7g([/?#]|$)|(open|uc)[?]([^#]*&)?id=1BN2aVwezFb2LZtUidPj51IpGRIJi0i7g([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - Februari 2025', 2025, '2025-02', 'DIPA 01', 'https://drive.google.com/file/d/1N6Idv7aKonMOqanFg8tNQG13IknosDgw/view', 'https://drive.google.com/file/d/1N6Idv7aKonMOqanFg8tNQG13IknosDgw/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1N6Idv7aKonMOqanFg8tNQG13IknosDgw([/?#]|$)|(open|uc)[?]([^#]*&)?id=1N6Idv7aKonMOqanFg8tNQG13IknosDgw([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - Februari 2025', 2025, '2025-02', 'DIPA 04', 'https://drive.google.com/file/d/1M24aUb4HLkq7zsMzp4-HDedeJGNjOZOm/view', 'https://drive.google.com/file/d/1M24aUb4HLkq7zsMzp4-HDedeJGNjOZOm/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1M24aUb4HLkq7zsMzp4-HDedeJGNjOZOm([/?#]|$)|(open|uc)[?]([^#]*&)?id=1M24aUb4HLkq7zsMzp4-HDedeJGNjOZOm([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - Maret 2025', 2025, '2025-03', 'DIPA 01', 'https://drive.google.com/file/d/18VEqHqHy1ZhKwdsSkg-CQC2OnnCItxtJ/view', 'https://drive.google.com/file/d/18VEqHqHy1ZhKwdsSkg-CQC2OnnCItxtJ/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/18VEqHqHy1ZhKwdsSkg-CQC2OnnCItxtJ([/?#]|$)|(open|uc)[?]([^#]*&)?id=18VEqHqHy1ZhKwdsSkg-CQC2OnnCItxtJ([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - Maret 2025', 2025, '2025-03', 'DIPA 04', 'https://drive.google.com/file/d/1P5-ylXDoG1mNhTZv5Ahq844E1kWfIgSP/view', 'https://drive.google.com/file/d/1P5-ylXDoG1mNhTZv5Ahq844E1kWfIgSP/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1P5-ylXDoG1mNhTZv5Ahq844E1kWfIgSP([/?#]|$)|(open|uc)[?]([^#]*&)?id=1P5-ylXDoG1mNhTZv5Ahq844E1kWfIgSP([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - April 2025', 2025, '2025-04', 'DIPA 01', 'https://drive.google.com/file/d/1H565P6Ke6d2MnibQkyZl1ZZOxyqKrayQ/view', 'https://drive.google.com/file/d/1H565P6Ke6d2MnibQkyZl1ZZOxyqKrayQ/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1H565P6Ke6d2MnibQkyZl1ZZOxyqKrayQ([/?#]|$)|(open|uc)[?]([^#]*&)?id=1H565P6Ke6d2MnibQkyZl1ZZOxyqKrayQ([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - April 2025', 2025, '2025-04', 'DIPA 04', 'https://drive.google.com/file/d/1Qtrg1OYItA57IzlzLYudW_JJxs97sGPb/view', 'https://drive.google.com/file/d/1Qtrg1OYItA57IzlzLYudW_JJxs97sGPb/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1Qtrg1OYItA57IzlzLYudW_JJxs97sGPb([/?#]|$)|(open|uc)[?]([^#]*&)?id=1Qtrg1OYItA57IzlzLYudW_JJxs97sGPb([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - Mei 2025', 2025, '2025-05', 'DIPA 01', 'https://drive.google.com/file/d/1D-Nihm_FKYjD3Sm_WcW1WO4OHi6OEs_W/view', 'https://drive.google.com/file/d/1D-Nihm_FKYjD3Sm_WcW1WO4OHi6OEs_W/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1D-Nihm_FKYjD3Sm_WcW1WO4OHi6OEs_W([/?#]|$)|(open|uc)[?]([^#]*&)?id=1D-Nihm_FKYjD3Sm_WcW1WO4OHi6OEs_W([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - Mei 2025', 2025, '2025-05', 'DIPA 04', 'https://drive.google.com/file/d/1hpDOiXvbmd0-MM9G4mjk3YLEc9RnGQQI/view', 'https://drive.google.com/file/d/1hpDOiXvbmd0-MM9G4mjk3YLEc9RnGQQI/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1hpDOiXvbmd0-MM9G4mjk3YLEc9RnGQQI([/?#]|$)|(open|uc)[?]([^#]*&)?id=1hpDOiXvbmd0-MM9G4mjk3YLEc9RnGQQI([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - Juni 2025', 2025, '2025-06', 'DIPA 01', 'https://drive.google.com/file/d/1c1djAe-h--4K50F7vqubPFn6eXoGWIbd/view', 'https://drive.google.com/file/d/1c1djAe-h--4K50F7vqubPFn6eXoGWIbd/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1c1djAe-h--4K50F7vqubPFn6eXoGWIbd([/?#]|$)|(open|uc)[?]([^#]*&)?id=1c1djAe-h--4K50F7vqubPFn6eXoGWIbd([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - Juni 2025', 2025, '2025-06', 'DIPA 04', 'https://drive.google.com/file/d/1d7Wq1js6i9BebxasRrDgZijYxEWFrvGu/view', 'https://drive.google.com/file/d/1d7Wq1js6i9BebxasRrDgZijYxEWFrvGu/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1d7Wq1js6i9BebxasRrDgZijYxEWFrvGu([/?#]|$)|(open|uc)[?]([^#]*&)?id=1d7Wq1js6i9BebxasRrDgZijYxEWFrvGu([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - Juli 2025', 2025, '2025-07', 'DIPA 01', 'https://drive.google.com/file/d/12WWkIf_I66cpOMofluAatKx1bCRydRdW/view', 'https://drive.google.com/file/d/12WWkIf_I66cpOMofluAatKx1bCRydRdW/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/12WWkIf_I66cpOMofluAatKx1bCRydRdW([/?#]|$)|(open|uc)[?]([^#]*&)?id=12WWkIf_I66cpOMofluAatKx1bCRydRdW([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - Juli 2025', 2025, '2025-07', 'DIPA 04', 'https://drive.google.com/file/d/1z0jv8fZPN6nXdr4pPvJ8EfyEqx9iLSZ2/view', 'https://drive.google.com/file/d/1z0jv8fZPN6nXdr4pPvJ8EfyEqx9iLSZ2/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1z0jv8fZPN6nXdr4pPvJ8EfyEqx9iLSZ2([/?#]|$)|(open|uc)[?]([^#]*&)?id=1z0jv8fZPN6nXdr4pPvJ8EfyEqx9iLSZ2([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - Agustus 2025', 2025, '2025-08', 'DIPA 01', 'https://drive.google.com/file/d/17qfDcDFn5751OA2ni8gcIWyrDG8gN64H/view', 'https://drive.google.com/file/d/17qfDcDFn5751OA2ni8gcIWyrDG8gN64H/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/17qfDcDFn5751OA2ni8gcIWyrDG8gN64H([/?#]|$)|(open|uc)[?]([^#]*&)?id=17qfDcDFn5751OA2ni8gcIWyrDG8gN64H([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - Agustus 2025', 2025, '2025-08', 'DIPA 04', 'https://drive.google.com/file/d/1Ya6SjfqyKxeAB_XkGTVPIbcpS0g8S1Ou/view', 'https://drive.google.com/file/d/1Ya6SjfqyKxeAB_XkGTVPIbcpS0g8S1Ou/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1Ya6SjfqyKxeAB_XkGTVPIbcpS0g8S1Ou([/?#]|$)|(open|uc)[?]([^#]*&)?id=1Ya6SjfqyKxeAB_XkGTVPIbcpS0g8S1Ou([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - September 2025', 2025, '2025-09', 'DIPA 01', 'https://drive.google.com/file/d/1K4L5gdU-XE36VkVdt_xhSHlcHgzsAYr7/view', 'https://drive.google.com/file/d/1K4L5gdU-XE36VkVdt_xhSHlcHgzsAYr7/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1K4L5gdU-XE36VkVdt_xhSHlcHgzsAYr7([/?#]|$)|(open|uc)[?]([^#]*&)?id=1K4L5gdU-XE36VkVdt_xhSHlcHgzsAYr7([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - September 2025', 2025, '2025-09', 'DIPA 04', 'https://drive.google.com/file/d/165vODI1tINAIALS7DcrUBLxynHSUOh6w/view', 'https://drive.google.com/file/d/165vODI1tINAIALS7DcrUBLxynHSUOh6w/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/165vODI1tINAIALS7DcrUBLxynHSUOh6w([/?#]|$)|(open|uc)[?]([^#]*&)?id=165vODI1tINAIALS7DcrUBLxynHSUOh6w([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - Oktober 2025', 2025, '2025-10', 'DIPA 01', 'https://drive.google.com/file/d/1_c67lw0-HwyqEFsazQq24POyVwFNn_Jl/view', 'https://drive.google.com/file/d/1_c67lw0-HwyqEFsazQq24POyVwFNn_Jl/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1_c67lw0-HwyqEFsazQq24POyVwFNn_Jl([/?#]|$)|(open|uc)[?]([^#]*&)?id=1_c67lw0-HwyqEFsazQq24POyVwFNn_Jl([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - Oktober 2025', 2025, '2025-10', 'DIPA 04', 'https://drive.google.com/file/d/1Pt6qnb5UO907k3KFguuEXxmRf6Ky7tip/view', 'https://drive.google.com/file/d/1Pt6qnb5UO907k3KFguuEXxmRf6Ky7tip/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1Pt6qnb5UO907k3KFguuEXxmRf6Ky7tip([/?#]|$)|(open|uc)[?]([^#]*&)?id=1Pt6qnb5UO907k3KFguuEXxmRf6Ky7tip([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - November 2025', 2025, '2025-11', 'DIPA 01', 'https://drive.google.com/file/d/17ZDsqSpUPfniiqLYG7vbhzT-ZtD78w0a/view', 'https://drive.google.com/file/d/17ZDsqSpUPfniiqLYG7vbhzT-ZtD78w0a/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/17ZDsqSpUPfniiqLYG7vbhzT-ZtD78w0a([/?#]|$)|(open|uc)[?]([^#]*&)?id=17ZDsqSpUPfniiqLYG7vbhzT-ZtD78w0a([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - November 2025', 2025, '2025-11', 'DIPA 04', 'https://drive.google.com/file/d/1llEUxYlR3M0-QBFe0IrfBz5-z9vxygQJ/view', 'https://drive.google.com/file/d/1llEUxYlR3M0-QBFe0IrfBz5-z9vxygQJ/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1llEUxYlR3M0-QBFe0IrfBz5-z9vxygQJ([/?#]|$)|(open|uc)[?]([^#]*&)?id=1llEUxYlR3M0-QBFe0IrfBz5-z9vxygQJ([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 01 - Desember 2025', 2025, '2025-12', 'DIPA 01', 'https://drive.google.com/file/d/1TuiiOSIkZDn-9gcc5F3AHmCnfsIALdb0/view', 'https://drive.google.com/file/d/1TuiiOSIkZDn-9gcc5F3AHmCnfsIALdb0/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1TuiiOSIkZDn-9gcc5F3AHmCnfsIALdb0([/?#]|$)|(open|uc)[?]([^#]*&)?id=1TuiiOSIkZDn-9gcc5F3AHmCnfsIALdb0([&#]|$))'
    UNION ALL
    SELECT 'neraca', 'Neraca DIPA 04 - Desember 2025', 2025, '2025-12', 'DIPA 04', 'https://drive.google.com/file/d/1Blf9jOXSgqGXiY9wdCtQa2w_qZ8suu9E/view', 'https://drive.google.com/file/d/1Blf9jOXSgqGXiY9wdCtQa2w_qZ8suu9E/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1Blf9jOXSgqGXiY9wdCtQa2w_qZ8suu9E([/?#]|$)|(open|uc)[?]([^#]*&)?id=1Blf9jOXSgqGXiY9wdCtQa2w_qZ8suu9E([&#]|$))'
    UNION ALL
    SELECT 'pok', 'POK DIPA 01 TA 2026', 2026, NULL, 'DIPA 01', 'https://drive.google.com/file/d/1V61kRpVkELk20HEXVV5b4qXmoXGvT2CN/view', 'https://drive.google.com/file/d/1V61kRpVkELk20HEXVV5b4qXmoXGvT2CN/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1V61kRpVkELk20HEXVV5b4qXmoXGvT2CN([/?#]|$)|(open|uc)[?]([^#]*&)?id=1V61kRpVkELk20HEXVV5b4qXmoXGvT2CN([&#]|$))'
    UNION ALL
    SELECT 'pok', 'POK DIPA 04 TA 2026', 2026, NULL, 'DIPA 04', 'https://drive.google.com/file/d/1tBrZ7sodbnW9Wmdc1Wc6noiceRMmgUY-/view', 'https://drive.google.com/file/d/1tBrZ7sodbnW9Wmdc1Wc6noiceRMmgUY-/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1tBrZ7sodbnW9Wmdc1Wc6noiceRMmgUY-([/?#]|$)|(open|uc)[?]([^#]*&)?id=1tBrZ7sodbnW9Wmdc1Wc6noiceRMmgUY-([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 01 - Januari 2026', 2026, '2026-01', 'DIPA 01', 'https://drive.google.com/file/d/1b2t-Fue53lu5cy7qrePpJmcnEorhoEVh/view', 'https://drive.google.com/file/d/1b2t-Fue53lu5cy7qrePpJmcnEorhoEVh/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1b2t-Fue53lu5cy7qrePpJmcnEorhoEVh([/?#]|$)|(open|uc)[?]([^#]*&)?id=1b2t-Fue53lu5cy7qrePpJmcnEorhoEVh([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 04 - Januari 2026', 2026, '2026-01', 'DIPA 04', 'https://drive.google.com/file/d/1gzMy3iovMBLgY1ZbxSacAAVDi_zwU6pF/view', 'https://drive.google.com/file/d/1gzMy3iovMBLgY1ZbxSacAAVDi_zwU6pF/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1gzMy3iovMBLgY1ZbxSacAAVDi_zwU6pF([/?#]|$)|(open|uc)[?]([^#]*&)?id=1gzMy3iovMBLgY1ZbxSacAAVDi_zwU6pF([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 01 - Februari 2026', 2026, '2026-02', 'DIPA 01', 'https://drive.google.com/file/d/1aXa4GGrCYNMfS5JaKobDRNYwGX5dq-ye/view', 'https://drive.google.com/file/d/1aXa4GGrCYNMfS5JaKobDRNYwGX5dq-ye/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1aXa4GGrCYNMfS5JaKobDRNYwGX5dq-ye([/?#]|$)|(open|uc)[?]([^#]*&)?id=1aXa4GGrCYNMfS5JaKobDRNYwGX5dq-ye([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 04 - Februari 2026', 2026, '2026-02', 'DIPA 04', 'https://drive.google.com/file/d/1QD5Svz63R0jUJrSYtuIyGhBwisebKvnB/view', 'https://drive.google.com/file/d/1QD5Svz63R0jUJrSYtuIyGhBwisebKvnB/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1QD5Svz63R0jUJrSYtuIyGhBwisebKvnB([/?#]|$)|(open|uc)[?]([^#]*&)?id=1QD5Svz63R0jUJrSYtuIyGhBwisebKvnB([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 01 - Maret 2026', 2026, '2026-03', 'DIPA 01', 'https://drive.google.com/file/d/1m7JkP9dtqOuznlkvzNWFLRmirR6zucsc/view', 'https://drive.google.com/file/d/1m7JkP9dtqOuznlkvzNWFLRmirR6zucsc/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1m7JkP9dtqOuznlkvzNWFLRmirR6zucsc([/?#]|$)|(open|uc)[?]([^#]*&)?id=1m7JkP9dtqOuznlkvzNWFLRmirR6zucsc([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 04 - Maret 2026', 2026, '2026-03', 'DIPA 04', 'https://drive.google.com/file/d/1H8xR7Qd6CcRKbaTLTVNxd9PwN15bDbBZ/view', 'https://drive.google.com/file/d/1H8xR7Qd6CcRKbaTLTVNxd9PwN15bDbBZ/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1H8xR7Qd6CcRKbaTLTVNxd9PwN15bDbBZ([/?#]|$)|(open|uc)[?]([^#]*&)?id=1H8xR7Qd6CcRKbaTLTVNxd9PwN15bDbBZ([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 01 - April 2026', 2026, '2026-04', 'DIPA 01', 'https://drive.google.com/file/d/1L6bxext05kwtX6eSdmcx33IbcmpayaoF/view', 'https://drive.google.com/file/d/1L6bxext05kwtX6eSdmcx33IbcmpayaoF/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1L6bxext05kwtX6eSdmcx33IbcmpayaoF([/?#]|$)|(open|uc)[?]([^#]*&)?id=1L6bxext05kwtX6eSdmcx33IbcmpayaoF([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 04 - April 2026', 2026, '2026-04', 'DIPA 04', 'https://drive.google.com/file/d/1Qipb5HyrxqPFndQGd6F5oZFzlJd2zLWi/view', 'https://drive.google.com/file/d/1Qipb5HyrxqPFndQGd6F5oZFzlJd2zLWi/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1Qipb5HyrxqPFndQGd6F5oZFzlJd2zLWi([/?#]|$)|(open|uc)[?]([^#]*&)?id=1Qipb5HyrxqPFndQGd6F5oZFzlJd2zLWi([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 01 - Mei 2026', 2026, '2026-05', 'DIPA 01', 'https://drive.google.com/file/d/1alsWzG5b_HXOIl42nWgyLNmmvmi8LZDX/view', 'https://drive.google.com/file/d/1alsWzG5b_HXOIl42nWgyLNmmvmi8LZDX/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1alsWzG5b_HXOIl42nWgyLNmmvmi8LZDX([/?#]|$)|(open|uc)[?]([^#]*&)?id=1alsWzG5b_HXOIl42nWgyLNmmvmi8LZDX([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 04 - Mei 2026', 2026, '2026-05', 'DIPA 04', 'https://drive.google.com/file/d/1z9WXnZDyYwqGI_FzWeek3C3lMXnzFB9H/view', 'https://drive.google.com/file/d/1z9WXnZDyYwqGI_FzWeek3C3lMXnzFB9H/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1z9WXnZDyYwqGI_FzWeek3C3lMXnzFB9H([/?#]|$)|(open|uc)[?]([^#]*&)?id=1z9WXnZDyYwqGI_FzWeek3C3lMXnzFB9H([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 01 - Juni 2026', 2026, '2026-06', 'DIPA 01', 'https://drive.google.com/file/d/10CIYkRozbGxu75JonO7vGpzSyp0iv7sd/view', 'https://drive.google.com/file/d/10CIYkRozbGxu75JonO7vGpzSyp0iv7sd/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/10CIYkRozbGxu75JonO7vGpzSyp0iv7sd([/?#]|$)|(open|uc)[?]([^#]*&)?id=10CIYkRozbGxu75JonO7vGpzSyp0iv7sd([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 04 - Juni 2026', 2026, '2026-06', 'DIPA 04', 'https://drive.google.com/file/d/1hzCUh1vis8vOi5EVswoKCfhMA4JYxFJx/view', 'https://drive.google.com/file/d/1hzCUh1vis8vOi5EVswoKCfhMA4JYxFJx/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1hzCUh1vis8vOi5EVswoKCfhMA4JYxFJx([/?#]|$)|(open|uc)[?]([^#]*&)?id=1hzCUh1vis8vOi5EVswoKCfhMA4JYxFJx([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 01 - Juli 2026', 2026, '2026-07', 'DIPA 01', 'https://drive.google.com/file/d/1zudSji9uisGBQUqjXdkvilxA_SurnKtm/view', 'https://drive.google.com/file/d/1zudSji9uisGBQUqjXdkvilxA_SurnKtm/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1zudSji9uisGBQUqjXdkvilxA_SurnKtm([/?#]|$)|(open|uc)[?]([^#]*&)?id=1zudSji9uisGBQUqjXdkvilxA_SurnKtm([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 04 - Juli 2026', 2026, '2026-07', 'DIPA 04', 'https://drive.google.com/file/d/11r56yeH3gsL8rJAV2DHW-_2MrpIgzsiz/view', 'https://drive.google.com/file/d/11r56yeH3gsL8rJAV2DHW-_2MrpIgzsiz/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/11r56yeH3gsL8rJAV2DHW-_2MrpIgzsiz([/?#]|$)|(open|uc)[?]([^#]*&)?id=11r56yeH3gsL8rJAV2DHW-_2MrpIgzsiz([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 01 - Agustus 2026', 2026, '2026-08', 'DIPA 01', 'https://drive.google.com/file/d/1XrSCZe91SxXsmYDJ-QND6XwLpW84ISz4/view', 'https://drive.google.com/file/d/1XrSCZe91SxXsmYDJ-QND6XwLpW84ISz4/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1XrSCZe91SxXsmYDJ-QND6XwLpW84ISz4([/?#]|$)|(open|uc)[?]([^#]*&)?id=1XrSCZe91SxXsmYDJ-QND6XwLpW84ISz4([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 04 - Agustus 2026', 2026, '2026-08', 'DIPA 04', 'https://drive.google.com/file/d/1GdPt16ViE1W7SwBVoI9dTwnRMYYFMiDc/view', 'https://drive.google.com/file/d/1GdPt16ViE1W7SwBVoI9dTwnRMYYFMiDc/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1GdPt16ViE1W7SwBVoI9dTwnRMYYFMiDc([/?#]|$)|(open|uc)[?]([^#]*&)?id=1GdPt16ViE1W7SwBVoI9dTwnRMYYFMiDc([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 01 - September 2026', 2026, '2026-09', 'DIPA 01', 'https://drive.google.com/file/d/1PVKMXtFTjnfXLREfxGAsaYghPu1SeQxK/view', 'https://drive.google.com/file/d/1PVKMXtFTjnfXLREfxGAsaYghPu1SeQxK/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1PVKMXtFTjnfXLREfxGAsaYghPu1SeQxK([/?#]|$)|(open|uc)[?]([^#]*&)?id=1PVKMXtFTjnfXLREfxGAsaYghPu1SeQxK([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 04 - September 2026', 2026, '2026-09', 'DIPA 04', 'https://drive.google.com/file/d/1RYhVkISnbTyzRgHJ2kxA6hXSw8qicGxx/view', 'https://drive.google.com/file/d/1RYhVkISnbTyzRgHJ2kxA6hXSw8qicGxx/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1RYhVkISnbTyzRgHJ2kxA6hXSw8qicGxx([/?#]|$)|(open|uc)[?]([^#]*&)?id=1RYhVkISnbTyzRgHJ2kxA6hXSw8qicGxx([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 01 - Oktober 2026', 2026, '2026-10', 'DIPA 01', 'https://drive.google.com/file/d/18KNxLoqwFbLQIj2pu7BgdOaY0NIRaK9e/view', 'https://drive.google.com/file/d/18KNxLoqwFbLQIj2pu7BgdOaY0NIRaK9e/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/18KNxLoqwFbLQIj2pu7BgdOaY0NIRaK9e([/?#]|$)|(open|uc)[?]([^#]*&)?id=18KNxLoqwFbLQIj2pu7BgdOaY0NIRaK9e([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 04 - Oktober 2026', 2026, '2026-10', 'DIPA 04', 'https://drive.google.com/file/d/117lamJIyzVfUn7DCIUjyzPBsuifsKaz_/view', 'https://drive.google.com/file/d/117lamJIyzVfUn7DCIUjyzPBsuifsKaz_/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/117lamJIyzVfUn7DCIUjyzPBsuifsKaz_([/?#]|$)|(open|uc)[?]([^#]*&)?id=117lamJIyzVfUn7DCIUjyzPBsuifsKaz_([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 01 - November 2026', 2026, '2026-11', 'DIPA 01', 'https://drive.google.com/file/d/18XVcdaswF9rAyojLMqAsveBq9G1TJh-b/view', 'https://drive.google.com/file/d/18XVcdaswF9rAyojLMqAsveBq9G1TJh-b/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/18XVcdaswF9rAyojLMqAsveBq9G1TJh-b([/?#]|$)|(open|uc)[?]([^#]*&)?id=18XVcdaswF9rAyojLMqAsveBq9G1TJh-b([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 04 - November 2026', 2026, '2026-11', 'DIPA 04', 'https://drive.google.com/file/d/1g_02rLuTkHo1d5DUsSywthuons8cywOL/view', 'https://drive.google.com/file/d/1g_02rLuTkHo1d5DUsSywthuons8cywOL/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1g_02rLuTkHo1d5DUsSywthuons8cywOL([/?#]|$)|(open|uc)[?]([^#]*&)?id=1g_02rLuTkHo1d5DUsSywthuons8cywOL([&#]|$))'
    UNION ALL
    SELECT 'realisasi-pnbp', 'Realisasi PNBP Form 01 - Januari 2026', 2026, '2026-01', NULL, 'https://drive.google.com/file/d/1golV6l5VfPciF0wlSsUz4hn-tCBqBB6j/view', 'https://drive.google.com/file/d/1golV6l5VfPciF0wlSsUz4hn-tCBqBB6j/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1golV6l5VfPciF0wlSsUz4hn-tCBqBB6j([/?#]|$)|(open|uc)[?]([^#]*&)?id=1golV6l5VfPciF0wlSsUz4hn-tCBqBB6j([&#]|$))'
    UNION ALL
    SELECT 'realisasi-pnbp', 'Realisasi PNBP Form 01 - Februari 2026', 2026, '2026-02', NULL, 'https://drive.google.com/file/d/1c4CqbVyGRipEW2MiLQ0x1OlBKETLxKUZ/view', 'https://drive.google.com/file/d/1c4CqbVyGRipEW2MiLQ0x1OlBKETLxKUZ/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1c4CqbVyGRipEW2MiLQ0x1OlBKETLxKUZ([/?#]|$)|(open|uc)[?]([^#]*&)?id=1c4CqbVyGRipEW2MiLQ0x1OlBKETLxKUZ([&#]|$))'
    UNION ALL
    SELECT 'realisasi-pnbp', 'Realisasi PNBP Form 01 - Maret 2026', 2026, '2026-03', NULL, 'https://drive.google.com/file/d/1X417HDmAjz6XXyfUy9ZDJICkQW3d53iD/view', 'https://drive.google.com/file/d/1X417HDmAjz6XXyfUy9ZDJICkQW3d53iD/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1X417HDmAjz6XXyfUy9ZDJICkQW3d53iD([/?#]|$)|(open|uc)[?]([^#]*&)?id=1X417HDmAjz6XXyfUy9ZDJICkQW3d53iD([&#]|$))'
    UNION ALL
    SELECT 'realisasi-pnbp', 'Realisasi PNBP Form 01 - April 2026', 2026, '2026-04', NULL, 'https://drive.google.com/file/d/1dfEChv103HchDdfefym7DyWnkaOnsEIE/view', 'https://drive.google.com/file/d/1dfEChv103HchDdfefym7DyWnkaOnsEIE/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1dfEChv103HchDdfefym7DyWnkaOnsEIE([/?#]|$)|(open|uc)[?]([^#]*&)?id=1dfEChv103HchDdfefym7DyWnkaOnsEIE([&#]|$))'
    UNION ALL
    SELECT 'realisasi-pnbp', 'Realisasi PNBP Form 01 - Mei 2026', 2026, '2026-05', NULL, 'https://drive.google.com/file/d/18j-1dtr_q_8d3ClhnkSxA0Kup_rkCx9u/view', 'https://drive.google.com/file/d/18j-1dtr_q_8d3ClhnkSxA0Kup_rkCx9u/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/18j-1dtr_q_8d3ClhnkSxA0Kup_rkCx9u([/?#]|$)|(open|uc)[?]([^#]*&)?id=18j-1dtr_q_8d3ClhnkSxA0Kup_rkCx9u([&#]|$))'
    UNION ALL
    SELECT 'realisasi-pnbp', 'Realisasi PNBP Form 01 - Juni 2026', 2026, '2026-06', NULL, 'https://drive.google.com/file/d/1UNgGtNWd18KATvju3FnxAl8cUNwVmfKK/view', 'https://drive.google.com/file/d/1UNgGtNWd18KATvju3FnxAl8cUNwVmfKK/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1UNgGtNWd18KATvju3FnxAl8cUNwVmfKK([/?#]|$)|(open|uc)[?]([^#]*&)?id=1UNgGtNWd18KATvju3FnxAl8cUNwVmfKK([&#]|$))'
    UNION ALL
    SELECT 'realisasi-pnbp', 'Realisasi PNBP Form 01 - Juli 2026', 2026, '2026-07', NULL, 'https://drive.google.com/file/d/1RhWARFL6xrFvpYza7yAFmuSEUZ9t8H8l/view', 'https://drive.google.com/file/d/1RhWARFL6xrFvpYza7yAFmuSEUZ9t8H8l/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1RhWARFL6xrFvpYza7yAFmuSEUZ9t8H8l([/?#]|$)|(open|uc)[?]([^#]*&)?id=1RhWARFL6xrFvpYza7yAFmuSEUZ9t8H8l([&#]|$))'
    UNION ALL
    SELECT 'realisasi-pnbp', 'Realisasi PNBP Form 01 - Agustus 2026', 2026, '2026-08', NULL, 'https://drive.google.com/file/d/14qgj1EkemhH9Z1D4LgJ3KoRCY2RXklL_/view', 'https://drive.google.com/file/d/14qgj1EkemhH9Z1D4LgJ3KoRCY2RXklL_/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/14qgj1EkemhH9Z1D4LgJ3KoRCY2RXklL_([/?#]|$)|(open|uc)[?]([^#]*&)?id=14qgj1EkemhH9Z1D4LgJ3KoRCY2RXklL_([&#]|$))'
    UNION ALL
    SELECT 'realisasi-pnbp', 'Realisasi PNBP Form 01 - September 2026', 2026, '2026-09', NULL, 'https://drive.google.com/file/d/1Wdnf9BHmkD6qKiBFnlziiSUbKVVaNavs/view', 'https://drive.google.com/file/d/1Wdnf9BHmkD6qKiBFnlziiSUbKVVaNavs/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1Wdnf9BHmkD6qKiBFnlziiSUbKVVaNavs([/?#]|$)|(open|uc)[?]([^#]*&)?id=1Wdnf9BHmkD6qKiBFnlziiSUbKVVaNavs([&#]|$))'
    UNION ALL
    SELECT 'realisasi-pnbp', 'Realisasi PNBP Form 01 - Oktober 2026', 2026, '2026-10', NULL, 'https://drive.google.com/file/d/1pI789MfsHH2o31s8s-K5lvhMbRtDFB8E/view', 'https://drive.google.com/file/d/1pI789MfsHH2o31s8s-K5lvhMbRtDFB8E/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1pI789MfsHH2o31s8s-K5lvhMbRtDFB8E([/?#]|$)|(open|uc)[?]([^#]*&)?id=1pI789MfsHH2o31s8s-K5lvhMbRtDFB8E([&#]|$))'
    UNION ALL
    SELECT 'realisasi-pnbp', 'Realisasi PNBP Form 01 - November 2026', 2026, '2026-11', NULL, 'https://drive.google.com/file/d/1dtqXM4IWhXp3K2zKQywfRqHuVN9UhR6H/view', 'https://drive.google.com/file/d/1dtqXM4IWhXp3K2zKQywfRqHuVN9UhR6H/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1dtqXM4IWhXp3K2zKQywfRqHuVN9UhR6H([/?#]|$)|(open|uc)[?]([^#]*&)?id=1dtqXM4IWhXp3K2zKQywfRqHuVN9UhR6H([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 01 - Desember 2026', 2026, '2026-12', 'DIPA 01', 'https://drive.google.com/file/d/18Yo2RfGe1MdY6vSlBFnNZqAEuBIat_6G/view', 'https://drive.google.com/file/d/18Yo2RfGe1MdY6vSlBFnNZqAEuBIat_6G/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/18Yo2RfGe1MdY6vSlBFnNZqAEuBIat_6G([/?#]|$)|(open|uc)[?]([^#]*&)?id=18Yo2RfGe1MdY6vSlBFnNZqAEuBIat_6G([&#]|$))'
    UNION ALL
    SELECT 'realisasi-anggaran', 'LRA DIPA 04 - Desember 2026', 2026, '2026-12', 'DIPA 04', 'https://drive.google.com/file/d/1ejnxi9zQatGRiTDmfIpOyXIbh-NJuZIx/view', 'https://drive.google.com/file/d/1ejnxi9zQatGRiTDmfIpOyXIbh-NJuZIx/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1ejnxi9zQatGRiTDmfIpOyXIbh-NJuZIx([/?#]|$)|(open|uc)[?]([^#]*&)?id=1ejnxi9zQatGRiTDmfIpOyXIbh-NJuZIx([&#]|$))'
    UNION ALL
    SELECT 'realisasi-pnbp', 'Realisasi PNBP Form 01 - Desember 2026', 2026, '2026-12', NULL, 'https://drive.google.com/file/d/1vWVNjOh-d-WFOvXZajBQcUIwmGB5wTeD/view', 'https://drive.google.com/file/d/1vWVNjOh-d-WFOvXZajBQcUIwmGB5wTeD/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1vWVNjOh-d-WFOvXZajBQcUIwmGB5wTeD([/?#]|$)|(open|uc)[?]([^#]*&)?id=1vWVNjOh-d-WFOvXZajBQcUIwmGB5wTeD([&#]|$))'
    UNION ALL
    SELECT 'catatan-atas-laporan-keuangan-calk', 'Lampiran - DIPA 01 TA 2026', 2026, NULL, 'DIPA 01', 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_01_2026.pdf', 'https://drive.google.com/file/d/18I6CxIqK7eETa-y5xdiSla9r2xHqEYHb/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/18I6CxIqK7eETa-y5xdiSla9r2xHqEYHb([/?#]|$)|(open|uc)[?]([^#]*&)?id=18I6CxIqK7eETa-y5xdiSla9r2xHqEYHb([&#]|$))|^(https?://(www[.])?pta-papuabarat[.]go[.]id)?/wp-content/uploads/2026/07/DIPA_01_2026[.]pdf([?#]|$)'
    UNION ALL
    SELECT 'catatan-atas-laporan-keuangan-calk', 'Lampiran - DIPA 04 TA 2026', 2026, NULL, 'DIPA 04', 'https://pta-papuabarat.go.id/wp-content/uploads/2026/07/DIPA_04_2026.pdf', 'https://drive.google.com/file/d/1jkuTwsgchrsMizXWavQdCtCaSh1eixGY/view', '^https://drive[.]google[.]com/(file/(u/[0-9]+/)?d/1jkuTwsgchrsMizXWavQdCtCaSh1eixGY([/?#]|$)|(open|uc)[?]([^#]*&)?id=1jkuTwsgchrsMizXWavQdCtCaSh1eixGY([&#]|$))|^(https?://(www[.])?pta-papuabarat[.]go[.]id)?/wp-content/uploads/2026/07/DIPA_04_2026[.]pdf([?#]|$)'
) AS legacy
JOIN pages AS p ON p.slug = legacy.slug AND p.menu_group = 'transparansi' AND p.is_active = 1
LEFT JOIN transparency_documents AS existing ON existing.page_id = p.id
    AND (existing.source REGEXP legacy.file_pattern OR existing.external_url REGEXP legacy.file_pattern)
WHERE existing.id IS NULL;

COMMIT;
