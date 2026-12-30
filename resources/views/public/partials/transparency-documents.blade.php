<section class="transparency-reader" aria-labelledby="page-reading-title">
    <header class="transparency-reader-heading">
        <span class="transparency-reader-icon" aria-hidden="true"><i class="fas fa-clipboard-check"></i></span>
        <div class="transparency-reader-title">
            <h1 id="page-reading-title">{{ $page->title }}</h1>
            <p>{{ $page->slug === 'realisasi-pnbp'
                ? 'Laporan realisasi Penerimaan Negara Bukan Pajak (PNBP) Pengadilan Tinggi Agama Papua Barat'
                : 'Arsip dokumen Pengadilan Tinggi Agama Papua Barat' }}</p>
        </div>
    </header>

    @if($years->isNotEmpty())
        <form method="GET" action="{{ route('page.show', $page->slug) }}" class="transparency-filters" aria-label="Pilih periode laporan">
            <div class="transparency-filter">
                <label for="report-year"><i class="far fa-calendar-alt" aria-hidden="true"></i> Tahun</label>
                <select id="report-year" name="tahun">
                    @foreach($years as $year)
                        <option value="{{ $year }}" @selected($year === $selectedYear)>{{ $year ?: 'Tanpa tahun' }}</option>
                    @endforeach
                </select>
            </div>
            @if($hasMonthlyReports)
                <div class="transparency-filter">
                    <label for="report-month"><i class="far fa-calendar-alt" aria-hidden="true"></i> Bulan</label>
                    <select id="report-month" name="bulan">
                        <option value="0">Semua bulan</option>
                        @foreach(\App\TransparencyDocument::MONTHS as $month => $monthName)
                            <option value="{{ $month }}" @selected($month === $selectedMonth)>{{ $monthName }}</option>
                        @endforeach
                    </select>
                </div>
            @endif
            <button type="submit" class="transparency-button"><i class="fas fa-search" aria-hidden="true"></i> Tampilkan</button>
        </form>
    @endif

    @if($periodDocuments->isNotEmpty())
        <div class="transparency-document-list" aria-labelledby="transparency-document-list-title">
            <h2 id="transparency-document-list-title">Dokumen pada periode ini <small>{{ $periodDocuments->count() }} berkas</small></h2>
            <ul>
                @foreach($periodDocuments as $document)
                    @php
                        $preview = $document->publicPreviewUrl();
                        $source = $document->pdf_path ? $preview : $document->publicSourceUrl();
                        $drive = !$document->pdf_path ? \App\Support\DriveReportLink::parse($document->external_url) : null;
                        $suffix = $document->pdf_path || ($preview && !$drive && !str_contains($preview, '#')) ? '#pagemode=none&view=FitH' : '';
                        $download = $document->pdf_path ? route('transparency-documents.download', ['document' => $document, 'unduh' => 1]) : null;
                        $sourceLabel = $drive ? ($drive['folder'] ? 'Buka folder di Google Drive' : 'Buka di Google Drive') : 'Buka di tab baru';
                    @endphp
                    <li>
                        <a id="berkas-{{ $document->id }}" href="{{ $source }}" target="_blank" rel="noopener noreferrer"
                            data-report-title="{{ $document->title }}" data-report-preview="{{ $preview ? $preview . $suffix : '' }}"
                            data-report-download="{{ $download }}" data-report-source-label="{{ $sourceLabel }}"
                            @class(['transparency-document', 'is-requested' => $document->id === $requestedDocument])>
                            <i class="{{ $drive && $drive['folder'] ? 'far fa-folder-open' : 'far fa-file-alt' }}" aria-hidden="true"></i>
                            <span>
                                <strong>{{ $document->title }}</strong>
                                <small>{{ implode(' · ', array_filter([$document->period ?: ($document->year ?: 'Tanpa tahun'), $document->budget_code, $document->version])) }}</small>
                            </span>
                            <i class="fas fa-chevron-right" aria-hidden="true"></i>
                        </a>
                    </li>
                @endforeach
            </ul>
        </div>

        <dialog class="transparency-dialog" data-report-dialog aria-labelledby="transparency-preview-title">
            <div class="transparency-dialog-header">
                <h2 id="transparency-preview-title" data-report-dialog-title>Pratinjau dokumen</h2>
                <form method="dialog">
                    <button type="submit" class="transparency-button" autofocus>Tutup</button>
                </form>
            </div>
            <iframe class="transparency-pdf" title="Pratinjau dokumen" referrerpolicy="no-referrer" hidden></iframe>
            <p class="transparency-reader-empty" data-report-no-preview hidden>Pratinjau tidak tersedia. Buka berkas dari tautan sumber.</p>
            <div class="transparency-dialog-actions">
                <a class="transparency-open-pdf" data-report-open target="_blank" rel="noopener noreferrer">Buka di tab baru</a>
                <a class="transparency-button" data-report-download-link hidden>Unduh PDF</a>
            </div>
        </dialog>
        @push('scripts')
            <script src="{{ asset('assets/js/public-report-preview.js') }}?v={{ filemtime(public_path('assets/js/public-report-preview.js')) }}" defer></script>
        @endpush
    @else
        <div class="transparency-reader-empty">
            <i class="far fa-file-alt" aria-hidden="true"></i>
            {{ $years->isEmpty() ? 'Belum ada laporan yang diterbitkan.' : 'Belum ada laporan untuk periode yang dipilih.' }}
        </div>
    @endif
</section>
