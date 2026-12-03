@extends('layouts.admin')
@section('title', 'Petugas PPID')
@section('content')
<section class="card">
    <div class="card-header"><h2>Layanan Informasi dan Pengaduan</h2></div>
    <div class="card-body">
        <a class="btn btn-primary" href="{{ route('admin.service-requests.index') }}">Buka Inbox Layanan Publik</a>
    </div>
</section>
@endsection
