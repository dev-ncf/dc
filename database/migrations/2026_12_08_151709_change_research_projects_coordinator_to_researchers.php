<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // 1. Remover a FK antiga que aponta para users
        Schema::table('research_projects', function (Blueprint $table) {
            $table->dropForeign(['coordinator_id']);
        });

        // 2. Limpar IDs que não existem na tabela researchers (ex: id = 1)
        DB::table('research_projects')
            ->whereNotNull('coordinator_id')
            ->whereNotIn('coordinator_id', DB::table('researchers')->pluck('id'))
            ->update(['coordinator_id' => null]);

        // 3. Garantir nullable e criar a nova FK apontando para researchers
        Schema::table('research_projects', function (Blueprint $table) {
            $table->unsignedBigInteger('coordinator_id')->nullable()->change();
            $table->foreign('coordinator_id')
                ->references('id')
                ->on('researchers')
                ->nullOnDelete();
        });
    }

    public function down(): void
    {
        Schema::table('research_projects', function (Blueprint $table) {
            $table->dropForeign(['coordinator_id']);
        });

        DB::table('research_projects')
            ->whereNotNull('coordinator_id')
            ->whereNotIn('coordinator_id', DB::table('users')->pluck('id'))
            ->update(['coordinator_id' => null]);

        Schema::table('research_projects', function (Blueprint $table) {
            $table->foreign('coordinator_id')
                ->references('id')
                ->on('users')
                ->nullOnDelete();
        });
    }
};