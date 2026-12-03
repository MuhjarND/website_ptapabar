<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Support\ActivityLogger;
use App\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rule;

class UserController extends Controller
{
    public function index()
    {
        $users = User::withCount('posts')->orderBy('name')->paginate(20);

        return view('admin.users.index', compact('users'));
    }

    public function create()
    {
        return view('admin.users.create');
    }

    public function store(Request $request)
    {
        $this->normalizeRoles($request);
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email|max:255|unique:users,email',
            ...$this->roleRules(),
            'password' => 'required|string|min:6|confirmed',
        ]);

        $validated['password'] = Hash::make($validated['password']);
        $user = new User;
        $this->saveRoles($user, $validated);
        ActivityLogger::record('user.created', $user, 'Menambahkan akun panel.', ['roles' => $user->roleKeys()]);

        return redirect()->route('admin.users.index')->with('success', 'User berhasil ditambahkan.');
    }

    public function edit(User $user)
    {
        return view('admin.users.edit', compact('user'));
    }

    public function update(Request $request, User $user)
    {
        $this->normalizeRoles($request);
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'email' => ['required', 'email', 'max:255', Rule::unique('users', 'email')->ignore($user->id)],
            ...$this->roleRules(),
            'password' => 'nullable|string|min:6|confirmed',
        ]);

        if (!empty($validated['password'])) {
            $validated['password'] = Hash::make($validated['password']);
        } else {
            unset($validated['password']);
        }

        if ($request->user()->is($user) && !in_array(User::ROLE_SUPER_ADMIN, $validated['roles'], true)) {
            return back()->withErrors(['roles' => 'Role Super Admin tidak dapat dilepas dari akun yang sedang dipakai.']);
        }
        $previousRoles = $user->roleKeys();
        $this->saveRoles($user, $validated);
        if ($previousRoles !== $user->roleKeys()) {
            ActivityLogger::record('user.roles_updated', $user, 'Memperbarui role akun panel.', ['roles' => $user->roleKeys()]);
        }

        return redirect()->route('admin.users.index')->with('success', 'User berhasil diperbarui.');
    }

    public function destroy(User $user)
    {
        if ((int) auth()->id() === (int) $user->id) {
            return redirect()->route('admin.users.index')->with('error', 'Akun yang sedang dipakai tidak dapat dihapus.');
        }

        $user->delete();

        return redirect()->route('admin.users.index')->with('success', 'User berhasil dihapus.');
    }

    private function normalizeRoles(Request $request): void
    {
        if (!$request->has('roles') && $request->filled('role')) {
            $request->merge(['roles' => [$request->input('role')]]);
        }
    }

    private function roleRules(): array
    {
        return [
            'roles' => ['required', 'array', 'min:1', 'max:' . count(User::roleOptions())],
            'roles.*' => ['required', 'distinct', Rule::in(array_keys(User::roleOptions()))],
            'satker_name' => ['nullable', Rule::in(User::satkerOptions()), Rule::requiredIf(function () {
                return in_array(User::ROLE_AUTHOR_SATKER, (array) request()->input('roles'), true);
            })],
        ];
    }

    private function saveRoles(User $user, array $validated): void
    {
        $roles = array_values(array_intersect(array_keys(User::roleOptions()), $validated['roles']));
        $satker = in_array(User::ROLE_AUTHOR_SATKER, $roles, true) ? $validated['satker_name'] : null;
        $validated['role'] = array_shift($roles);
        $user->fill($validated)->forceFill(['additional_roles' => $roles, 'satker_name' => $satker])->save();
    }
}
