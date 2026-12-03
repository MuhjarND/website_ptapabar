@extends('layouts.admin')
@section('title', 'Keamanan Akun')
@section('content')
<section class="card" aria-labelledby="security-heading">
    <div class="card-header"><h2 id="security-heading">Keamanan Akun</h2></div>
    <div class="card-body">
        @if(session('recovery_codes'))
            <h3>Kode Pemulihan</h3>
            <p>Simpan kode ini di tempat aman. Kode hanya ditampilkan sekali dan setiap kode hanya berlaku satu kali.</p>
            <ul style="margin:12px 24px">
                @foreach(session('recovery_codes') as $code)
                    <li><code>{{ $code }}</code></li>
                @endforeach
            </ul>
        @endif
        @if(auth()->user()->adminMfaVersion())
            <p>Verifikasi dua langkah aktif untuk akun kamu.</p>
        @elseif($pending)
            <p>Tambahkan akun berbasis waktu di aplikasi autentikator. Masukkan kunci ini, lalu konfirmasi dengan kode 6 digit.</p>
            <p><code>{{ $pending['secret'] }}</code></p>
            <form method="POST" action="{{ route('admin.security.enable') }}">
                @csrf
                <div class="form-group">
                    <label for="setup-otp">Kode 6 digit</label>
                    <input class="form-control" type="text" id="setup-otp" name="otp_code" inputmode="numeric" autocomplete="one-time-code" pattern="[0-9]{6}" maxlength="6" required>
                </div>
                <button class="btn btn-primary" type="submit">Verifikasi dan Aktifkan</button>
            </form>
        @else
            <p>Tambahkan perlindungan dengan kode dari aplikasi autentikator setiap kali masuk ke panel.</p>
            <form method="POST" action="{{ route('admin.security.start') }}">
                @csrf
                <div class="form-group">
                    <label for="current-password">Kata sandi saat ini</label>
                    <input class="form-control" type="password" id="current-password" name="password" autocomplete="current-password" required>
                </div>
                <button class="btn btn-primary" type="submit">Siapkan MFA</button>
            </form>
        @endif
    </div>
</section>
@endsection
