<?php

namespace App;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;

class User extends Authenticatable
{
    use HasFactory, Notifiable;

    const ROLE_SUPER_ADMIN = 'super_admin';
    const ROLE_ADMIN = 'admin';
    const ROLE_AUTHOR = 'author';
    const ROLE_AUTHOR_SATKER = 'author_satker';
    const ROLE_PPID = 'ppid';

    protected $fillable = [
        'name', 'email', 'password', 'role',
    ];

    protected $hidden = [
        'password', 'remember_token', 'admin_mfa_secret', 'admin_mfa_step', 'admin_mfa_recovery_codes',
    ];

    protected $casts = [
        'email_verified_at' => 'datetime',
        'admin_mfa_secret' => 'encrypted',
        'admin_mfa_step' => 'integer',
        'admin_mfa_recovery_codes' => 'array',
        'additional_roles' => 'array',
    ];

    public function adminMfaVersion(): ?string
    {
        $encrypted = $this->getRawOriginal('admin_mfa_secret');

        return $encrypted ? hash('sha256', $encrypted) : null;
    }

    public static function roleOptions()
    {
        return [
            self::ROLE_SUPER_ADMIN => 'Super Admin',
            self::ROLE_ADMIN => 'Admin / Editor PTA',
            self::ROLE_AUTHOR => 'Author PTA',
            self::ROLE_AUTHOR_SATKER => 'Author Satker',
            self::ROLE_PPID => 'Petugas PPID',
        ];
    }

    public static function satkerOptions(): array
    {
        return ['PA Manokwari', 'PA Sorong', 'PA Kaimana', 'PA Fakfak'];
    }

    public function roleKeys(): array
    {
        return array_values(array_unique(array_intersect([$this->role, ...($this->additional_roles ?? [])], array_keys(static::roleOptions()))));
    }

    public function isSuperAdmin(): bool
    {
        return in_array(static::ROLE_SUPER_ADMIN, $this->roleKeys(), true);
    }

    public function isAdmin()
    {
        return $this->isSuperAdmin() || in_array(static::ROLE_ADMIN, $this->roleKeys(), true);
    }

    public function isAuthor()
    {
        return in_array(static::ROLE_AUTHOR, $this->roleKeys(), true);
    }

    public function isAuthorSatker()
    {
        return in_array(static::ROLE_AUTHOR_SATKER, $this->roleKeys(), true);
    }

    public function isSatkerOnly(): bool
    {
        return $this->isAuthorSatker() && !$this->isAdmin() && !$this->isAuthor();
    }

    public function canAccessAdminPanel()
    {
        return $this->roleKeys() !== [];
    }

    public function canManageAnnouncements()
    {
        return $this->isAdmin() || $this->isAuthor();
    }

    public function canWriteNews(): bool
    {
        return $this->canManageAnnouncements() || $this->isAuthorSatker();
    }

    public function canHandleServiceRequests(): bool
    {
        return $this->isSuperAdmin() || in_array(static::ROLE_PPID, $this->roleKeys(), true);
    }

    public function requiresMfa(): bool
    {
        return config('auth.admin_mfa_required') && ($this->isAdmin() || $this->canHandleServiceRequests());
    }

    public function getRoleLabelAttribute()
    {
        return implode(', ', array_map(fn (string $role) => static::roleOptions()[$role], $this->roleKeys()));
    }

    public function posts()
    {
        return $this->hasMany(Post::class);
    }
}
