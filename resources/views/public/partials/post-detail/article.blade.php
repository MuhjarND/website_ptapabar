<div class="page-content">
    <div class="breadcrumb">
        <a href="{{ route('home') }}">Beranda</a>
        &nbsp;/&nbsp;
        @if($post->category === 'berita')
            @if($post->public_url)
                <a href="{{ route('berita.index', ['kategori' => \App\PostCategory::LEADERSHIP_AGENDA]) }}">Agenda Pimpinan</a>
            @else
                <a href="{{ route('berita.index') }}">Berita</a>
            @endif
        @else
            <a href="{{ route('pengumuman.index') }}">Pengumuman</a>
        @endif
        &nbsp;/&nbsp; {{ \Illuminate\Support\Str::limit($post->title, 40) }}
    </div>

    <span class="post-detail-category">{{ ucfirst($post->category) }}</span>
    <h1>{{ $post->title }}</h1>

    <div class="post-detail-meta">
        <span><i class="far fa-calendar"></i> {{ $post->created_at->format('d F Y') }}</span>
        @if($post->user)
            <span><i class="far fa-user"></i> {{ $post->user->name }}</span>
        @elseif($post->isFromPapeda())
            <span>Sumber: PAPEDA</span>
        @elseif($post->wordpress_id)
            <span>Arsip website PTA Papua Barat</span>
        @endif
        @if($post->news_scope === \App\Post::NEWS_SCOPE_PERADILAN_AGAMA_PAPUA_BARAT && $post->source_agency_label)
            <span>Asal berita: {{ $post->source_agency_label }}</span>
        @endif
    </div>

    @if($post->image_url)
        <img src="{{ $post->image_url }}" alt="{{ $post->title }}" class="post-detail-cover">
    @endif

    <div class="content-body">
        {!! $post->wordpress_id ? \App\Support\WordPressContent::archiveHtml($post->content) : $post->content !!}
    </div>

    @if($pdfUrl = $post->papedaAnnouncementPdfUrl())
        <section class="post-announcement-pdf" aria-labelledby="announcement-pdf-title">
            <h2 id="announcement-pdf-title">PDF Pengumuman</h2>
            <div class="post-announcement-pdf-actions">
                <a href="{{ $pdfUrl }}?download=1"><i class="fas fa-download" aria-hidden="true"></i> Unduh PDF</a>
                <a href="{{ $pdfUrl }}" target="_blank" rel="noopener noreferrer">Buka PDF di tab baru</a>
            </div>
            <iframe src="{{ $pdfUrl }}" title="Pratinjau PDF pengumuman" loading="lazy" referrerpolicy="no-referrer"></iframe>
        </section>
    @endif
</div>
