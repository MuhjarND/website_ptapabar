<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $table->text('additional_roles')->nullable();
            $table->string('satker_name')->nullable();
            $table->text('admin_mfa_recovery_codes')->nullable();
        });

        $firstAdmin = DB::table('users')->where('role', 'admin')->orderBy('id')->value('id');
        if ($firstAdmin) {
            DB::table('users')->where('id', $firstAdmin)->update(['role' => 'super_admin']);
        }

        Schema::table('articles', function (Blueprint $table) {
            $table->foreignId('user_id')->nullable()->constrained()->nullOnDelete();
            $table->boolean('pending_review')->default(false);
        });
    }

    public function down(): void
    {
        DB::table('users')->where('role', 'super_admin')->update(['role' => 'admin']);
        DB::table('users')->where('role', 'ppid')->update(['role' => 'author']);
        Schema::table('articles', function (Blueprint $table) {
            $table->dropConstrainedForeignId('user_id');
            $table->dropColumn('pending_review');
        });
        Schema::table('users', fn (Blueprint $table) => $table->dropColumn(['additional_roles', 'satker_name', 'admin_mfa_recovery_codes']));
    }
};
