<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use App\Support\ActivityLogger;
use App\User;
use Illuminate\Http\Request;
use PragmaRX\Google2FA\Google2FA;

class AdminMfaController extends Controller
{
    public function show(Request $request)
    {
        $user = $request->user();
        abort_unless($user->canAccessAdminPanel() && ($user->requiresMfa() || $user->adminMfaVersion()), 403);

        return response()->view('auth.admin-mfa', ['enrolled' => (bool) $user->adminMfaVersion()])
            ->header('Cache-Control', 'private, no-store');
    }

    public function settings(Request $request)
    {
        $pending = $this->pending($request);

        return response()->view('admin.security', ['pending' => $pending])->header('Cache-Control', 'private, no-store');
    }

    public function start(Request $request, Google2FA $authenticator)
    {
        abort_if($request->user()->adminMfaVersion(), 403);
        $request->validate(['password' => 'required|current_password']);
        $request->session()->put('panel_mfa_setup', [
            'user_id' => $request->user()->id,
            'secret' => $authenticator->generateSecretKey(),
            'expires' => now()->addMinutes(10)->timestamp,
        ]);

        return redirect()->route('admin.security.index');
    }

    public function enable(Request $request, Google2FA $authenticator)
    {
        $user = $request->user();
        abort_if($user->adminMfaVersion(), 403);
        $code = $request->validate(['otp_code' => 'required|digits:6'])['otp_code'];
        $pending = $this->pending($request);
        $step = $pending ? $authenticator->verifyKeyNewer($pending['secret'], (string) $code, 0, 1) : false;
        if ($step === false) {
            return back()->withErrors(['otp_code' => 'Kode tidak berlaku atau pendaftaran sudah kedaluwarsa.']);
        }

        $codes = array_map(fn () => implode('-', str_split(strtoupper(bin2hex(random_bytes(10))), 5)), range(1, 8));
        $user->forceFill([
            'admin_mfa_secret' => $pending['secret'],
            'admin_mfa_step' => $step,
            'admin_mfa_recovery_codes' => array_map(fn ($code) => hash('sha256', $code), $codes),
        ]);
        abort_unless(User::whereKey($user->id)->whereNull('admin_mfa_secret')->update($user->getDirty()), 409);
        $request->session()->forget('panel_mfa_setup');
        $this->markVerified($request);
        ActivityLogger::record('mfa.enabled', $user, 'Mengaktifkan verifikasi dua langkah.');

        return redirect()->route('admin.security.index')->with('recovery_codes', $codes);
    }

    public function verify(Request $request, Google2FA $authenticator)
    {
        $user = $request->user();
        abort_unless($user->canAccessAdminPanel() && $user->adminMfaVersion(), 403);
        $code = $request->input('otp_code');
        $account = User::whereKey($user->id)->where('admin_mfa_secret', $user->getRawOriginal('admin_mfa_secret'));
        $accepted = false;
        if (is_string($code) && preg_match('/\A[0-9]{6}\z/', $code)) {
            $step = $authenticator->verifyKeyNewer($user->admin_mfa_secret, $code, $user->admin_mfa_step ?? 0, 1);
            $accepted = $step !== false && $account
                ->where(fn ($query) => $query->whereNull('admin_mfa_step')->orWhere('admin_mfa_step', '<', $step))
                ->update(['admin_mfa_step' => $step]);
        } elseif (is_string($code) && preg_match('/\A(?:[a-f0-9]{5}-){3}[a-f0-9]{5}\z/i', $code)) {
            $codes = $user->admin_mfa_recovery_codes ?? [];
            $hash = hash('sha256', strtoupper($code));
            $accepted = in_array($hash, $codes, true) && $account
                ->where('admin_mfa_recovery_codes', $user->getRawOriginal('admin_mfa_recovery_codes'))
                ->update(['admin_mfa_recovery_codes' => json_encode(array_values(array_diff($codes, [$hash])))]);
            if ($accepted) {
                ActivityLogger::record('mfa.recovery', $user, 'Menggunakan kode pemulihan MFA.');
            }
        }

        if (!$accepted) {
            return redirect()->route('admin-mfa.show')->withErrors(['otp_code' => 'Kode tidak berlaku atau sudah dipakai. Tunggu kode baru.']);
        }

        $this->markVerified($request);

        return redirect()->route('admin.dashboard');
    }

    private function markVerified(Request $request): void
    {
        $request->session()->regenerate(true);
        $request->session()->put('admin_mfa_version', $request->user()->adminMfaVersion());
    }

    private function pending(Request $request): ?array
    {
        $pending = $request->session()->get('panel_mfa_setup');

        return is_array($pending) && $pending['user_id'] === $request->user()->id && $pending['expires'] > now()->timestamp
            ? $pending : null;
    }
}
