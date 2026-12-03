@extends('layouts.admin')
@section('title', 'Kelola Pengguna')
@section('content')
<div class="card">
    <div class="card-header">
        <h2>Kelola Pengguna</h2>
        <a href="{{ route('admin.users.create') }}" class="btn btn-gold btn-sm"><i class="fas fa-plus" aria-hidden="true"></i> Tambah Pengguna</a>
    </div>
    <div class="card-body" style="padding:0">
        <table>
            <thead>
                <tr>
                    <th>Nama</th>
                    <th>Email</th>
                    <th>Role</th>
                    <th>MFA</th>
                    <th>Post</th>
                    <th>Dibuat</th>
                    <th>Aksi</th>
                </tr>
            </thead>
            <tbody>
                @forelse($users as $user)
                    <tr>
                        <td>{{ $user->name }}</td>
                        <td class="text-muted">{{ $user->email }}</td>
                        <td>
                            <span class="badge {{ $user->isAdmin() ? 'badge-warning' : 'badge-info' }}">
                                {{ $user->role_label }}
                            </span>
                        </td>
                        <td>{{ $user->adminMfaVersion() ? 'Aktif' : 'Belum aktif' }}</td>
                        <td>{{ $user->posts_count }}</td>
                        <td class="text-muted">{{ $user->created_at->format('d M Y') }}</td>
                        <td>
                            <div class="d-flex gap-2">
                                <a href="{{ route('admin.users.edit', $user) }}" class="btn btn-primary btn-sm" aria-label="Edit akun {{ $user->name }}"><i class="fas fa-edit" aria-hidden="true"></i></a>
                                @if(auth()->id() !== $user->id)
                                    <form method="POST" action="{{ route('admin.users.destroy', $user) }}" onsubmit="return confirm('Hapus pengguna ini?')">
                                        @csrf
                                        @method('DELETE')
                                        <button type="submit" class="btn btn-danger btn-sm" aria-label="Hapus akun {{ $user->name }}"><i class="fas fa-trash" aria-hidden="true"></i></button>
                                    </form>
                                @endif
                            </div>
                        </td>
                    </tr>
                @empty
                    <tr><td colspan="7" style="text-align:center;color:#999;padding:32px;">Belum ada pengguna.</td></tr>
                @endforelse
            </tbody>
        </table>
    </div>
</div>
<div class="pagination">{{ $users->links() }}</div>
@endsection
