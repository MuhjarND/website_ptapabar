@if($homeShowcase->isNotEmpty())
<div class="home-publications home-showcase">
    <div class="container">
        <section class="section home-publication-panel" id="home-showcase" data-showcase-carousel
            aria-labelledby="home-showcase-heading">
            <div class="section-header">
                <h2 class="section-title" id="home-showcase-heading">Vidio, Campaign dan Ucapan</h2>
            </div>
            <div class="home-showcase-stack" data-showcase-stack>
                @foreach($homeShowcase as $item)
                    @php($videoId = $item->youtube_id)
                    @php($mobileImage = $videoId ? 'https://img.youtube.com/vi/' . $videoId . '/mqdefault.jpg' : \App\Support\HomeImage::url($item->file, 480, $item->thumbnail))
                    @php($desktopImage = \App\Support\HomeImage::url($videoId ? null : $item->file, 960, $item->thumbnail))
                    <article class="home-showcase-slide" data-showcase-slide
                        @if($loop->first) data-position="current" @else hidden inert @endif>
                        <a class="home-showcase-frame" href="{{ $videoId ? 'https://www.youtube.com/watch?v=' . $videoId : $item->thumbnail }}"
                            @if($videoId) data-showcase-video="{{ $videoId }}" @else data-showcase-poster @endif
                            aria-label="{{ $videoId ? 'Putar video: ' : 'Lihat gambar: ' }}{{ $item->title }}">
                            <picture>
                                <source media="(max-width: 768px)" {{ $loop->first ? 'srcset' : 'data-srcset' }}="{{ $mobileImage }}">
                                <img {{ $loop->first ? 'src' : 'data-src' }}="{{ $desktopImage }}" alt="{{ $item->title }}" loading="lazy" decoding="async">
                            </picture>
                            @if($videoId)
                                <span class="home-showcase-play" aria-hidden="true"><i class="fas fa-play"></i></span>
                            @endif
                        </a>
                    </article>
                @endforeach
                @if($homeShowcase->count() > 1)
                    <button type="button" class="home-showcase-preview" data-showcase-preview="previous" aria-label="Konten sebelumnya" hidden>
                        <i class="fas fa-chevron-left" aria-hidden="true"></i>
                    </button>
                    <button type="button" class="home-showcase-preview" data-showcase-preview="next" aria-label="Konten berikutnya" hidden>
                        <i class="fas fa-chevron-right" aria-hidden="true"></i>
                    </button>
                    <button type="button" class="home-showcase-pause" data-showcase-pause aria-label="Jeda slider" aria-pressed="false" hidden>
                        <i class="fas fa-pause" aria-hidden="true"></i>
                        <i class="fas fa-play" aria-hidden="true"></i>
                    </button>
                @endif
            </div>
            <h3 class="home-showcase-caption" data-showcase-caption>{{ $homeShowcase->first()->title }}</h3>
        </section>
    </div>
</div>

<div id="videoPopup" class="media-popup" onclick="closeVideoPopup()">
    <button type="button" class="media-popup-close" aria-label="Tutup video" onclick="closeVideoPopup()">
        <i class="fas fa-times" aria-hidden="true"></i>
    </button>
    <div class="media-popup-frame" onclick="event.stopPropagation()">
        <iframe id="videoFrame" title="Pemutar video YouTube" allow="autoplay" allowfullscreen></iframe>
    </div>
</div>

<div id="posterPopup" class="media-popup" onclick="closePosterPopup()">
    <button type="button" class="media-popup-close" aria-label="Tutup gambar" onclick="closePosterPopup()">
        <i class="fas fa-times" aria-hidden="true"></i>
    </button>
    <img id="posterImg" class="poster-popup-image" alt="Poster beranda" onclick="event.stopPropagation()">
</div>
@endif
