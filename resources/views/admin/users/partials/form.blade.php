<div class="form-group">
    <label>Nama</label>
    <input type="text" name="name" class="form-control" value="{{ old('name', optional($userModel)->name) }}" required>
</div>
<div class="form-group">
    <label>Email</label>
    <input type="email" name="email" class="form-control" value="{{ old('email', optional($userModel)->email) }}" required>
</div>
<fieldset class="form-group">
    <legend>Role akun</legend>
    <p>Pilih satu atau beberapa role. Hak aksesnya digabung.</p>
    @php($roles = old('roles', $userModel?->roleKeys() ?? [\App\User::ROLE_AUTHOR]))
    <div class="d-flex gap-2" style="flex-wrap:wrap">
        @foreach(\App\User::roleOptions() as $value => $label)
            <label class="checkbox-label"><input type="checkbox" name="roles[]" value="{{ $value }}" @checked(in_array($value, (array) $roles, true))> {{ $label }}</label>
        @endforeach
    </div>
</fieldset>
<div class="form-group">
    <label for="satker-name">Satuan kerja (untuk Author Satker)</label>
    <select class="form-control" id="satker-name" name="satker_name">
        <option value="">Pilih satker</option>
        @foreach(\App\User::satkerOptions() as $satker)
            <option @selected(old('satker_name', $userModel?->satker_name ?? $userModel?->name) === $satker)>{{ $satker }}</option>
        @endforeach
    </select>
</div>
<div class="d-flex gap-2" style="flex-wrap:wrap;">
    <div class="form-group" style="flex:1;min-width:240px;">
        <label>Password {{ $userModel ? '(Kosongkan jika tidak diubah)' : '' }}</label>
        <input type="password" name="password" class="form-control" {{ $userModel ? '' : 'required' }}>
    </div>
    <div class="form-group" style="flex:1;min-width:240px;">
        <label>Konfirmasi Password</label>
        <input type="password" name="password_confirmation" class="form-control" {{ $userModel ? '' : 'required' }}>
    </div>
</div>
