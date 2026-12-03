@php
    $stickyHeader = !request()->routeIs('home', 'berita.index', 'post.detail', 'agenda.wordpress.show');
    $hasPageSidebar = View::hasSection('page-sidebar');
@endphp
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="{{ $publicSiteSettings['site_description'] }}">
    <title>@yield('title', 'Beranda') - {{ $publicSiteSettings['site_name'] }}</title>
    <link rel="icon" type="image/webp" href="{{ asset('logo-pta-96.webp') }}">
    @stack('preloads')
    @if(View::hasSection('home-style-bundle'))
        <link rel="preload" as="font" type="font/woff2" href="{{ asset('assets/fonts/plus-jakarta-sans-v12-latin.woff2') }}" crossorigin>
        <link href="{{ asset('assets/css/public-home-bundle.css') }}?v={{ filemtime(public_path('assets/css/public-home-bundle.css')) }}" rel="stylesheet">
    @else
        <link href="{{ asset('assets/css/public-site.css') }}?v={{ filemtime(public_path('assets/css/public-site.css')) }}" rel="stylesheet">
        @stack('styles')
        <link href="{{ asset('assets/css/public-usability.css') }}?v={{ filemtime(public_path('assets/css/public-usability.css')) }}" rel="stylesheet">
    @endif
    @if($stickyHeader)
        <link href="{{ asset('assets/css/public-reading-layout.css') }}?v={{ filemtime(public_path('assets/css/public-reading-layout.css')) }}" rel="stylesheet">
    @endif
    @php($iconStyles = asset('assets/vendor/fontawesome-6.4.0/css/all.min.css'))
    <link href="{{ $iconStyles }}" rel="stylesheet" media="print" onload="this.media='all'">
    <noscript><link href="{{ $iconStyles }}" rel="stylesheet"></noscript>
</head>
<body class="@yield('body-class'){{ $stickyHeader ? ' public-sticky-layout' : '' }}">
    <a class="skip-link" href="{{ $hasPageSidebar ? '#page-reading-pane' : '#main-content' }}">Lewati ke konten utama</a>
    @if($stickyHeader)
        <div class="public-sticky-header" data-sticky-header>
            @include('public.partials.site-chrome')
        </div>
    @else
        @include('public.partials.site-chrome')
    @endif

    <main id="main-content" @class(['main-with-sidebar' => $hasPageSidebar]) tabindex="-1">
        @yield('content')
    </main>

    @include('public.partials.footer')
    @include('public.partials.accessibility-widgets')

    <script src="{{ asset('assets/js/public-layout.js') }}?v={{ filemtime(public_path('assets/js/public-layout.js')) }}" defer></script>
    <script src="{{ asset('assets/js/public-usability.js') }}?v={{ filemtime(public_path('assets/js/public-usability.js')) }}" defer></script>
    @stack('scripts')
    @yield('scripts')
</body>
</html>
