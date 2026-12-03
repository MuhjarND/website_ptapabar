<?php

namespace Tests\Feature;

use App\User;
use Tests\MigratesTestDatabase;
use Illuminate\Support\Facades\Hash;
use Tests\TestCase;

class UserManagementTest extends TestCase
{
    use MigratesTestDatabase;

    public function test_super_admin_can_open_user_management_from_master_data(): void
    {
        $superAdmin = $this->makeAdmin();
        $editor = User::factory()->create(['role' => User::ROLE_ADMIN]);
        $usersUrl = route('admin.users.index');

        $this->actingAs($superAdmin)->get(route('admin.dashboard'))->assertOk()
            ->assertSeeInOrder(['Master Data', 'href="' . $usersUrl . '"', 'Kelola Pengguna', 'Kategori Post', 'Pengaturan'], false);
        $this->get($usersUrl)->assertOk()->assertSee('Tambah Pengguna')
            ->assertSee('href="' . $usersUrl . '"  class="active" aria-current="page"', false);
        $this->get(route('admin.users.create'))->assertOk()->assertSee('Tambah Pengguna');
        $this->get(route('admin.users.edit', $editor))->assertOk()->assertSee('Edit Pengguna');

        $this->actingAs($editor)->get(route('admin.dashboard'))->assertOk()
            ->assertSee('Master Data')->assertDontSee($usersUrl, false);
        $this->get($usersUrl)->assertForbidden();
    }

    public function test_admin_can_create_and_update_user()
    {
        $admin = $this->makeAdmin();

        $this->actingAs($admin)->post(route('admin.users.store'), [
            'name' => 'Editor Baru',
            'email' => 'editor@example.com',
            'role' => 'author',
            'password' => 'secret123',
            'password_confirmation' => 'secret123',
        ])->assertRedirect(route('admin.users.index'));

        $user = User::where('email', 'editor@example.com')->firstOrFail();
        $this->assertTrue(Hash::check('secret123', $user->password));

        $this->actingAs($admin)->put(route('admin.users.update', $user), [
            'name' => 'Editor Update',
            'email' => 'editor@example.com',
            'role' => 'admin',
            'password' => 'newsecret',
            'password_confirmation' => 'newsecret',
        ])->assertRedirect(route('admin.users.index'));

        $user->refresh();
        $this->assertSame('Editor Update', $user->name);
        $this->assertSame('admin', $user->role);
        $this->assertTrue(Hash::check('newsecret', $user->password));
    }

    public function test_admin_can_create_author_satker_user()
    {
        $admin = $this->makeAdmin();

        $this->actingAs($admin)->post(route('admin.users.store'), [
            'name' => 'PA Manokwari',
            'email' => 'satker@example.com',
            'role' => User::ROLE_AUTHOR_SATKER,
            'satker_name' => 'PA Manokwari',
            'password' => 'secret123',
            'password_confirmation' => 'secret123',
        ])->assertRedirect(route('admin.users.index'));

        $this->assertDatabaseHas('users', [
            'email' => 'satker@example.com',
            'role' => User::ROLE_AUTHOR_SATKER,
        ]);
    }

    public function test_admin_cannot_delete_current_logged_in_user()
    {
        $admin = $this->makeAdmin();

        $this->actingAs($admin)->delete(route('admin.users.destroy', $admin))
            ->assertRedirect(route('admin.users.index'));

        $this->assertDatabaseHas('users', ['id' => $admin->id]);
    }

    protected function makeAdmin()
    {
        return User::create([
            'name' => 'Admin',
            'email' => 'admin-user@example.com',
            'password' => bcrypt('password'),
            'role' => User::ROLE_SUPER_ADMIN,
        ]);
    }

    public function test_super_admin_assigns_multiple_roles_without_giving_an_editor_account_management(): void
    {
        $super = $this->makeAdmin();
        $editor = User::factory()->create(['role' => User::ROLE_ADMIN]);
        $this->actingAs($editor)->get(route('admin.users.index'))->assertForbidden();
        $this->get(route('admin.settings.index'))->assertForbidden();
        $this->get(route('admin.service-requests.index'))->assertForbidden();

        $this->actingAs($super)->post(route('admin.users.store'), [
            'name' => 'Petugas Gabungan', 'email' => 'multi@example.test',
            'roles' => [User::ROLE_AUTHOR_SATKER, User::ROLE_PPID], 'satker_name' => 'PA Sorong',
            'password' => 'strong-password', 'password_confirmation' => 'strong-password',
        ])->assertRedirect(route('admin.users.index'));
        $multi = User::where('email', 'multi@example.test')->firstOrFail();
        $this->assertSame([User::ROLE_AUTHOR_SATKER, User::ROLE_PPID], $multi->roleKeys());
        $this->assertSame('PA Sorong', $multi->satker_name);
        $this->actingAs($multi)->get(route('admin.berita.index'))->assertOk();
        $this->get(route('admin.service-requests.index'))->assertOk();
        $this->get(route('admin.pengumuman.index'))->assertForbidden();
        $this->get(route('admin.users.index'))->assertForbidden();
    }
}
