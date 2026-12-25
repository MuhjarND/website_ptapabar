
@if(($publicFloatingIcons ?? collect())->isNotEmpty())
    @foreach($publicFloatingIcons->groupBy(function ($icon) { return $icon->position ?: \App\FloatingIcon::POSITION_BOTTOM_RIGHT; }) as $position => $floatingIconGroup)
        <div class="floating-icon-stack floating-icon-stack-{{ str_replace('_', '-', $position) }}">
            @foreach($floatingIconGroup as $floatingIcon)
                <a
                    href="{{ $floatingIcon->url ?: '#' }}"
                    class="floating-icon-link {{ in_array($position, [\App\FloatingIcon::POSITION_BOTTOM_LEFT, \App\FloatingIcon::POSITION_TOP_LEFT]) ? 'floating-icon-link-left' : '' }}"
                    aria-label="{{ $floatingIcon->title }}"
                    @if($floatingIcon->text) aria-describedby="floating-icon-note-{{ $floatingIcon->id }}" @endif
                    title="{{ $floatingIcon->title }}"
                    @if($floatingIcon->url) target="_blank" rel="noopener noreferrer" @endif
                >
                    @if($floatingIcon->text)
                        <span id="floating-icon-note-{{ $floatingIcon->id }}" class="floating-icon-text {{ in_array($position, [\App\FloatingIcon::POSITION_BOTTOM_LEFT, \App\FloatingIcon::POSITION_TOP_LEFT]) ? 'floating-icon-text-right' : '' }}">{{ $floatingIcon->text }}</span>
                    @endif
                    <span class="floating-icon-shell">
                        <span class="floating-icon-orb" aria-hidden="true"></span>
                        <span class="floating-icon-button">
                            @if($floatingIcon->icon)
                                <img src="{{ asset('storage/' . $floatingIcon->icon) }}" alt="{{ $floatingIcon->title }}">
                            @else
                                <i class="fas fa-book-open"></i>
                            @endif
                        </span>
                    </span>
                </a>
            @endforeach
        </div>
    @endforeach
@endif

<div id="tts-widget" class="tts-widget">
    <button type="button" id="tts-toggle" class="tts-toggle" title="Aksesibilitas" aria-label="Buka pengaturan aksesibilitas" aria-haspopup="dialog" aria-controls="tts-panel" aria-expanded="false">
        <i class="fas fa-universal-access" aria-hidden="true"></i>
    </button>
    <div id="tts-panel" class="tts-panel" role="dialog" aria-labelledby="tts-title" hidden>
        <div class="tts-header">
            <span id="tts-title"><i class="fas fa-headphones" aria-hidden="true"></i> Pengaturan aksesibilitas</span>
            <button type="button" id="tts-close" class="tts-close" aria-label="Tutup pengaturan aksesibilitas"><i class="fas fa-times" aria-hidden="true"></i></button>
        </div>
        <div class="accessibility-tools">
            <div class="accessibility-options">
                <button type="button" data-accessibility-mode="contrast" aria-pressed="false">Kontras tinggi</button>
                <button type="button" data-accessibility-mode="links" aria-pressed="false">Sorot tautan</button>
                <button type="button" data-accessibility-mode="spacing" aria-pressed="false">Spasi baca</button>
                <button type="button" data-accessibility-reset>Reset pengaturan</button>
            </div>
            <label for="accessibility-text-size">Ukuran teks</label>
            <select id="accessibility-text-size">
                <option value="100">100% (normal)</option>
                <option value="125">125%</option>
                <option value="150">150%</option>
                <option value="175">175%</option>
                <option value="200">200%</option>
            </select>
        </div>
        <div class="tts-controls">
            <p class="tts-controls-title">Pembaca suara</p>
            <div class="accessibility-options">
                <button type="button" id="tts-play">Baca halaman</button>
                <button type="button" id="tts-selection">Baca teks pilihan</button>
                <button type="button" id="tts-pause" disabled>Jeda</button>
                <button type="button" id="tts-stop">Hentikan</button>
                <button type="button" id="tts-auto" aria-pressed="false" aria-describedby="tts-help">Baca otomatis</button>
            </div>
            <p id="tts-help">Arahkan kursor ke kata atau blok teks untuk membacanya. Tekan Esc untuk berhenti.</p>
            <div class="tts-speed">
                <label for="tts-rate">Kecepatan</label>
                <input type="range" id="tts-rate" min="0.5" max="2" step="0.1" value="1">
                <span id="tts-rate-val">1x</span>
            </div>
        </div>
        <div id="tts-status" class="tts-status" role="status">Pembaca suara siap.</div>
    </div>
</div>
