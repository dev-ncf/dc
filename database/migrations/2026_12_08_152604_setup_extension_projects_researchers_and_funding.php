<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // 1. Pivot: Múltiplos Coordenadores (ligada a researchers)
        if (!Schema::hasTable('extension_project_coordinator')) {
            Schema::create('extension_project_coordinator', function (Blueprint $table) {
                $table->id();
                $table->foreignId('extension_project_id')
                    ->constrained('extension_projects')
                    ->cascadeOnDelete();
                $table->foreignId('researcher_id')
                    ->constrained('researchers')
                    ->cascadeOnDelete();
                $table->timestamps();

                $table->unique(['extension_project_id', 'researcher_id'], 'ext_proj_coord_unique');
            });
        }

        // 2. Pivot: Múltiplas Unidades Orgânicas
        if (!Schema::hasTable('extension_project_organic_unit')) {
            Schema::create('extension_project_organic_unit', function (Blueprint $table) {
                $table->id();
                $table->foreignId('extension_project_id')
                    ->constrained('extension_projects')
                    ->cascadeOnDelete();
                $table->foreignId('organic_unit_id')
                    ->constrained('organic_units')
                    ->cascadeOnDelete();
                $table->timestamps();

                $table->unique(['extension_project_id', 'organic_unit_id'], 'ext_proj_unit_unique');
            });
        }

        // 3. Adicionar is_funded e tornar abstract e coordinator_id opcionais
        if (!Schema::hasColumn('extension_projects', 'is_funded')) {
            Schema::table('extension_projects', function (Blueprint $table) {
                $table->boolean('is_funded')->default(false)->after('end_date');
            });
        }

        Schema::table('extension_projects', function (Blueprint $table) {
            $table->text('abstract')->nullable()->change();
            $table->unsignedBigInteger('coordinator_id')->nullable()->change();
        });

        // 4. Trocar a FK coordinator_id de users para researchers
        try {
            Schema::table('extension_projects', function (Blueprint $table) {
                $table->dropForeign(['coordinator_id']);
            });
        } catch (\Throwable $e) {
            // Ignora se já tiver sido removida
        }

        DB::table('extension_projects')
            ->whereNotNull('coordinator_id')
            ->whereNotIn('coordinator_id', DB::table('researchers')->pluck('id'))
            ->update(['coordinator_id' => null]);

        Schema::table('extension_projects', function (Blueprint $table) {
            $table->foreign('coordinator_id')
                ->references('id')
                ->on('researchers')
                ->nullOnDelete();
        });

        // 5. Migrar registos existentes para a pivot e marcar is_funded quando aplicável
        $projects = DB::table('extension_projects')->get();
        foreach ($projects as $proj) {
            if ($proj->coordinator_id && DB::table('researchers')->where('id', $proj->coordinator_id)->exists()) {
                DB::table('extension_project_coordinator')->insertOrIgnore([
                    'extension_project_id' => $proj->id,
                    'researcher_id' => $proj->coordinator_id,
                    'created_at' => now(),
                    'updated_at' => now(),
                ]);
            }

            if (!empty($proj->funding_source) || (float) $proj->requested_budget > 0) {
                DB::table('extension_projects')
                    ->where('id', $proj->id)
                    ->update(['is_funded' => true]);
            }
        }
    }

    public function down(): void
    {
        Schema::dropIfExists('extension_project_coordinator');
        Schema::dropIfExists('extension_project_organic_unit');

        if (Schema::hasColumn('extension_projects', 'is_funded')) {
            Schema::table('extension_projects', function (Blueprint $table) {
                $table->dropColumn('is_funded');
            });
        }
    }
};