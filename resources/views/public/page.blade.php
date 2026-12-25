@extends('layouts.public')
@section('title', $page->title)
@section('page-sidebar', 'true')

@push('styles')
<link href="{{ asset('assets/css/public-content.css') }}?v={{ filemtime(public_path('assets/css/public-content.css')) }}" rel="stylesheet">
@endpush

@section('content')
<div class="container">
    <div class="page-layout">
        <aside class="page-sidebar">
            <details class="sidebar-menu" data-page-sidebar>
                <summary class="sidebar-title">
                    @if($page->menu_group)
                        {{ ucwords(str_replace('-', ' ', $page->menu_group)) }}
                    @else
                        Navigasi
                    @endif
                </summary>
                <div class="page-sidebar-links">
                    @foreach($siblings as $sib)
                        <a href="{{ route('page.show', $sib->slug) }}" @class(['active' => $sib->id === $page->id]) @if($sib->id === $page->id) aria-current="page" @endif>
                            {{ $sib->title }}
                        </a>
                    @endforeach
                    @foreach($children as $child)
                        <a href="{{ route('page.show', $child->slug) }}" class="page-child-link">
                            <span class="page-child-prefix">|-</span>{{ $child->title }}
                        </a>
                    @endforeach
                </div>
            </details>
        </aside>

        <div @class(['page-content', 'transparency-report-page' => $showReportReader]) id="page-reading-pane" role="region" aria-labelledby="page-reading-title" tabindex="-1">
            <div class="breadcrumb">
                <a href="{{ route('home') }}">Beranda</a>
                @foreach($breadcrumbs as $bc)
                    &nbsp;/&nbsp; <a href="{{ route('page.show', $bc->slug) }}">{{ $bc->title }}</a>
                @endforeach
                &nbsp;/&nbsp; {{ $page->title }}
            </div>
            @if($showReportReader)
                @include('public.partials.transparency-documents')
                @if(filled($pageContent) && $page->hasPublicContent())
                    <div class="content-body transparency-report-notes">{!! \App\Support\SimtepaProfile::render($pageContent) !!}</div>
                @endif
            @else
                <h1 id="page-reading-title">{{ $page->title }}</h1>
                <div class="content-body">{!! \App\Support\SimtepaProfile::render($pageContent) !!}</div>
            @endif
        </div>
    </div>
</div>
@endsection
