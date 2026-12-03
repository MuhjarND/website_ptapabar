<?php

namespace App\Providers;

use App\User;
use Illuminate\Foundation\Support\Providers\AuthServiceProvider as ServiceProvider;
use Illuminate\Support\Facades\Gate;

class AuthServiceProvider extends ServiceProvider
{
    /**
     * The policy mappings for the application.
     *
     * @var array
     */
    protected $policies = [
        // 'App\Model' => 'App\Policies\ModelPolicy',
    ];

    /**
     * Register any authentication / authorization services.
     *
     * @return void
     */
    public function boot()
    {
        $this->registerPolicies();

        Gate::define('manage-users', fn (User $user) => $user->isSuperAdmin());
        Gate::define('handle-service-requests', fn (User $user) => $user->canHandleServiceRequests());
        Gate::define('write-news', fn (User $user) => $user->canWriteNews());
        Gate::define('write-articles', fn (User $user) => $user->canManageAnnouncements());
    }
}
