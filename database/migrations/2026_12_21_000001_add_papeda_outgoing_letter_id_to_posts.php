<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('posts', fn (Blueprint $table) => $table->unsignedBigInteger('papeda_outgoing_letter_id')->nullable()->unique());
    }

    public function down(): void
    {
        Schema::table('posts', function (Blueprint $table) {
            $table->dropUnique(['papeda_outgoing_letter_id']);
            $table->dropColumn('papeda_outgoing_letter_id');
        });
    }
};
