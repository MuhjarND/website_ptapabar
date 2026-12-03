<?php

namespace Tests\Feature;

use App\User;
use Illuminate\Support\Facades\Hash;
use PragmaRX\Google2FA\Google2FA;
use Tests\MigratesTestDatabase;
use Tests\TestCase;

class AdminMfaTest extends TestCase
{
    use MigratesTestDatabase;

    public function test_password_alone_cannot_access_admin_and_a_consumed_code_cannot_be_reused(): void
    {
        $admin = User::factory()->create(['role' => User::ROLE_ADMIN, 'password' => Hash::make('test-password')]);
        $authenticator = new Google2FA;
        $secret = $authenticator->generateSecretKey();
        $admin->forceFill(['admin_mfa_secret' => $secret])->save();
        $this->assertNotSame($secret, $admin->getRawOriginal('admin_mfa_secret'));
        $credentials = ['email' => $admin->email, 'password' => 'test-password'];
        $dashboard = route('admin.dashboard');
        $challenge = route('admin-mfa.show');

        $this->post(route('login'), $credentials)->assertRedirect($dashboard);
        $this->get(route('admin.sinova.index'))->assertRedirect($challenge);
        $this->get($challenge)->assertOk()->assertSee('aplikasi autentikator')->assertDontSee($secret);
        $this->post($challenge, ['otp_code' => 'not-a-code'])->assertSessionHasErrors('otp_code');

        $code = $authenticator->getCurrentOtp($secret);
        $this->post($challenge, ['otp_code' => $code])->assertRedirect($dashboard);
        $this->get(route('admin.sinova.index'))->assertOk();
        $this->post(route('logout'))->assertRedirect();
        $this->post(route('login'), $credentials)->assertRedirect($dashboard);
        $this->post($challenge, ['otp_code' => $code])->assertSessionHasErrors('otp_code');
        $this->get(route('admin.sinova.index'))->assertRedirect($challenge);
    }

    public function test_mandatory_mfa_blocks_unenrolled_admins_but_does_not_apply_to_authors(): void
    {
        config(['auth.admin_mfa_required' => true]);
        $this->actingAs(User::factory()->create(['role' => User::ROLE_ADMIN]))
            ->get(route('admin.dashboard'))->assertRedirect(route('admin-mfa.show'));
        $this->get(route('admin-mfa.show'))->assertOk()->assertSee('belum didaftarkan');

        $this->actingAs(User::factory()->create(['role' => User::ROLE_AUTHOR]))
            ->get(route('admin-mfa.show'))->assertForbidden();
        $this->get(route('admin.berita.index'))->assertOk();
    }

    public function test_author_can_enroll_from_the_panel_and_use_a_recovery_code_once(): void
    {
        $author = User::factory()->create(['role' => User::ROLE_AUTHOR, 'password' => Hash::make('safe-password')]);
        $this->actingAs($author)->get(route('admin.security.index'))->assertOk();
        $this->post(route('admin.security.start'), ['password' => 'invalid'])->assertSessionHasErrors('password');
        $this->post(route('admin.security.start'), ['password' => 'safe-password'])->assertRedirect(route('admin.security.index'));
        $secret = session('panel_mfa_setup.secret');
        $this->assertNotEmpty($secret);
        $this->assertNull($author->fresh()->admin_mfa_secret);
        $otp = (new Google2FA)->getCurrentOtp($secret);
        $this->post(route('admin.security.enable'), ['otp_code' => $otp])->assertRedirect(route('admin.security.index'));
        $codes = session('recovery_codes');
        $this->assertCount(8, $codes);
        $this->assertSame(hash('sha256', $codes[0]), $author->fresh()->admin_mfa_recovery_codes[0]);
        $this->get(route('admin.security.index'))->assertOk()->assertSee($codes[0]);
        $this->get(route('admin.security.index'))->assertOk()->assertDontSee($codes[0]);
        $credentials = ['email' => $author->email, 'password' => 'safe-password'];
        $this->post(route('logout'));
        $this->post(route('login'), $credentials);
        $this->get(route('admin.berita.index'))->assertRedirect(route('admin-mfa.show'));
        $this->post(route('admin-mfa.verify'), ['otp_code' => $codes[0]])->assertRedirect(route('admin.dashboard'));
        $this->get(route('admin.berita.index'))->assertOk();
        $this->post(route('logout'));
        $this->post(route('login'), $credentials);
        $this->post(route('admin-mfa.verify'), ['otp_code' => $codes[0]])->assertSessionHasErrors('otp_code');
    }
}
