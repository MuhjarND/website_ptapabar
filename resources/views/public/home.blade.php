@extends('layouts.public')
@section('title', 'Beranda')
@section('body-class', 'home-pa-layout')
@section('home-style-bundle', 'yes')

@if(!empty($homePopup['image']))
    @php($mobilePopup = \App\Support\HomeImage::url($homePopup['image'], 480))
    @php($desktopPopup = \App\Support\HomeImage::url($homePopup['image'], 960))
    @push('preloads')
        <link rel="preload" as="image" href="{{ $desktopPopup }}" media="(min-width: 769px)">
    @endpush
@endif

@section('content')
    @if(!empty($homePopup['image']))
        <dialog class="home-image-popup" id="homeImagePopup" aria-label="Informasi PTA Papua Barat">
            <form method="dialog">
                <button type="submit" aria-label="Tutup pengumuman" autofocus>&times;</button>
            </form>
            <picture>
                <source media="(max-width: 768px)" data-srcset="{{ $mobilePopup }}">
                <img data-src="{{ $desktopPopup }}" alt="{{ $homePopup['alt'] ?? 'Informasi PTA Papua Barat' }}" decoding="async">
            </picture>
        </dialog>
    @endif
    @include('public.partials.home.hero-slider')
    @if(!empty($homePopup['image']))
        <div class="container home-popup-notice">
            <a href="{{ $mobilePopup }}" data-home-popup-open aria-haspopup="dialog">
                <i class="fas fa-bullhorn" aria-hidden="true"></i> {{ $homePopup['alt'] ?? 'Informasi PTA Papua Barat' }}
                <span>Lihat informasi &rarr;</span>
            </a>
        </div>
    @endif
    @include('public.partials.home.welcome-strip')
    @include('public.partials.home.quick-links')
    <div class="home-publications" data-mobile-publications="Pilih publikasi pengadilan">
        <div class="container home-publications-board" data-home-publications>
            @include('public.partials.home.latest-news')
            @include('public.partials.home.announcements', ['publicationPart' => 'announcement'])
        </div>
        <div class="container home-publications-board" data-home-publications>
            @include('public.partials.home.religious-court-news')
            @include('public.partials.home.announcements', ['publicationPart' => 'article'])
        </div>
        @include('public.partials.home.agendas')
    </div>
    @include('public.partials.home.gallery-showcase')
    @include('public.partials.home.integrity-zones')
    @include('public.partials.home.surveys')
    @include('public.partials.home.applications')
@endsection

@push('scripts')
<script src="{{ asset('assets/js/public-home.js') }}?v={{ filemtime(public_path('assets/js/public-home.js')) }}" defer></script>
@endpush
