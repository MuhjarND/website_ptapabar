<div class="home-showcase-carousel" data-showcase-carousel="{{ $carousel }}" data-showcase-delay="{{ $delay }}" aria-labelledby="{{ $headingId }}">
    @if($items->count() > 1)
        <div class="home-showcase-navigation" data-showcase-navigation role="group" aria-label="Pilihan judul" hidden>
            <div class="home-showcase-titles" data-showcase-titles>
                @foreach($items as $item)
                    <button type="button" data-showcase-select="{{ $loop->index }}" aria-controls="home-showcase-{{ $carousel }}-{{ $loop->index }}"
                        aria-pressed="{{ $loop->first ? 'true' : 'false' }}" title="{{ $item->title }}">
                        <span>{{ $item->title }}</span>
                    </button>
                @endforeach
            </div>
            <div class="home-showcase-controls">
                <button type="button" data-showcase-step="-1" aria-label="Konten sebelumnya"><i class="fas fa-chevron-left" aria-hidden="true"></i></button>
                <span class="home-showcase-count"><span data-showcase-current>1</span> / {{ $items->count() }}</span>
                <button type="button" data-showcase-step="1" aria-label="Konten berikutnya"><i class="fas fa-chevron-right" aria-hidden="true"></i></button>
            </div>
        </div>
    @endif

    <div class="home-showcase-stage">
        @forelse($items as $item)
            @php($videoId = $item->youtube_id)
            <article class="home-showcase-slide" data-showcase-slide id="home-showcase-{{ $carousel }}-{{ $loop->index }}"
                @unless($loop->first) hidden inert @endunless>
                <a class="home-showcase-frame" href="{{ $videoId ? 'https://www.youtube.com/watch?v=' . $videoId : $item->thumbnail }}"
                    @if($videoId) data-showcase-video="{{ $videoId }}" @else data-showcase-poster @endif
                    aria-label="{{ $videoId ? 'Putar video: ' : 'Lihat gambar: ' }}{{ $item->title }}">
                    <picture>
                        <source media="(max-width: 768px)" srcset="{{ $videoId ? 'https://img.youtube.com/vi/' . $videoId . '/mqdefault.jpg' : \App\Support\HomeImage::url($item->file, 480, $item->thumbnail) }}">
                        <img src="{{ \App\Support\HomeImage::url($videoId ? null : $item->file, 960, $item->thumbnail) }}" alt="{{ $item->title }}" loading="lazy" decoding="async">
                    </picture>
                    @if($videoId)
                        <span class="home-showcase-play" aria-hidden="true"><i class="fas fa-play"></i></span>
                    @endif
                </a>
                <div class="home-showcase-caption">
                    <h3>{{ $item->title }}</h3>
                    @if($item->description)
                        <p>{{ $item->description }}</p>
                    @endif
                </div>
            </article>
        @empty
            <p class="section-empty section-empty-compact">{{ $emptyText }}</p>
        @endforelse
    </div>
</div>
