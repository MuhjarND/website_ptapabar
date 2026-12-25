@php
    $previewUrl = $selectedDocument?->publicPreviewUrl();
    $drive = !$selectedDocument?->pdf_path ? \App\Support\DriveReportLink::parse($selectedDocument?->external_url) : null;
    $pdfViewerOptions = $selectedDocument?->pdf_path || ($previewUrl && preg_match('/\.pdf(?:\?|$)/i', $previewUrl) && !str_contains($previewUrl, '#'))
        ? '#pagemode=none&view=FitH' : '';
    $downloadUrl = $selectedDocument?->pdf_path
        ? route('transparency-documents.download', ['document' => $selectedDocument, 'unduh' => 1])
        : $selectedDocument?->publicSourceUrl();
@endphp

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

    @if($selectedDocument)
        @if($previewUrl)
            <iframe class="transparency-pdf" src="{{ $previewUrl }}{{ $pdfViewerOptions }}" title="Pratinjau {{ $selectedDocument->title }}"
                loading="lazy" referrerpolicy="no-referrer"></iframe>
        @else
            <div class="transparency-reader-empty">Dokumen ini dapat dibuka melalui tautan sumber di bawah.</div>
        @endif
        <div class="transparency-reader-footer">
            <div class="transparency-reader-file">
                <i class="fas fa-info-circle" aria-hidden="true"></i>
                <div>
                    <strong>{{ $selectedDocument->title }}</strong>
                    <small>{{ $selectedDocument->period ?: ($selectedDocument->year ?: 'Tanpa tahun') }}
                        @if($selectedDocument->budget_code) · {{ $selectedDocument->budget_code }} @endif
                        @if($selectedDocument->version) · {{ $selectedDocument->version }} @endif
                    </small>
                </div>
            </div>
            <div class="transparency-reader-actions">
                @if($previewUrl)
                    <a class="transparency-open-pdf" href="{{ $selectedDocument->pdf_path ? $previewUrl : $downloadUrl }}" target="_blank" rel="noopener noreferrer">{{ $drive ? ($drive['folder'] ? 'Buka folder di Google Drive' : 'Buka di Google Drive') : 'Buka PDF di tab baru' }}</a>
                @endif
                @if($downloadUrl && ($selectedDocument->pdf_path || !$previewUrl))
                    <a class="transparency-button" href="{{ $downloadUrl }}"
                        @if(!$selectedDocument->pdf_path) target="_blank" rel="noopener noreferrer" @endif>
                        <i class="fas {{ $selectedDocument->pdf_path ? 'fa-download' : 'fa-external-link-alt' }}" aria-hidden="true"></i>
                        {{ $selectedDocument->pdf_path ? 'Unduh PDF' : 'Buka Sumber' }}
                    </a>
                @endif
            </div>
        </div>
        @if($periodDocuments->count() > 1)
            <nav class="transparency-related" aria-label="Dokumen pada periode ini">
                <h2>Dokumen pada periode ini</h2>
                @foreach($periodDocuments as $document)
                    <a href="{{ route('page.show', ['slug' => $page->slug, 'tahun' => $selectedYear, 'bulan' => $selectedMonth, 'dokumen' => $document->id]) }}"
                        @if($document->id === $selectedDocument->id) aria-current="true" @endif>
                        <i class="far fa-file-alt" aria-hidden="true"></i>
                        <span>{{ $document->title }}{{ $document->version ? ' · ' . $document->version : '' }}</span>
                    </a>
                @endforeach
            </nav>
        @endif
    @else
        <div class="transparency-reader-empty">
            <i class="far fa-file-alt" aria-hidden="true"></i>
            {{ $years->isEmpty() ? 'Belum ada laporan yang diterbitkan.' : 'Belum ada laporan untuk periode yang dipilih.' }}
        </div>
    @endif
</section>
