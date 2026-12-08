<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // 1. Criar tabela pivot de Coordenadores (ligada a researchers)
        if (!Schema::hasTable('research_project_coordinator')) {
            Schema::create('research_project_coordinator', function (Blueprint $table) {
                $table->id();
                $table->foreignId('research_project_id')
                    ->constrained('research_projects')
                    ->cascadeOnDelete();
                $table->foreignId('researcher_id')
                    ->constrained('researchers')
                    ->cascadeOnDelete();
                $table->timestamps();

                $table->unique(['research_project_id', 'researcher_id'], 'res_proj_coord_unique');
            });
        }

        // 2. Criar tabela pivot de Unidades Orgânicas
        if (!Schema::hasTable('research_project_organic_unit')) {
            Schema::create('research_project_organic_unit', function (Blueprint $table) {
                $table->id();
                $table->foreignId('research_project_id')
                    ->constrained('research_projects')
                    ->cascadeOnDelete();
                $table->foreignId('organic_unit_id')
                    ->constrained('organic_units')
                    ->cascadeOnDelete();
                $table->timestamps();

                $table->unique(['research_project_id', 'organic_unit_id'], 'res_proj_unit_unique');
            });
        }

        // 3. Adicionar is_funded e tornar campos opcionais em research_projects
        if (!Schema::hasColumn('research_projects', 'is_funded')) {
            Schema::table('research_projects', function (Blueprint $table) {
                $table->boolean('is_funded')->default(false)->after('end_date');
            });
        }

        Schema::table('research_projects', function (Blueprint $table) {
            $table->text('abstract')->nullable()->change();
            $table->decimal('requested_budget', 15, 2)->nullable()->default(0)->change();
            $table->decimal('approved_budget', 15, 2)->nullable()->default(0)->change();
            $table->unsignedBigInteger('coordinator_id')->nullable()->change();
        });

        // 4. Trocar a FK coordinator_id de users para researchers
        try {
            Schema::table('research_projects', function (Blueprint $table) {
                $table->dropForeign(['coordinator_id']);
            });
        } catch (\Throwable $e) {
            // Ignora caso a FK antiga já tenha sido removida
        }

        DB::table('research_projects')
            ->whereNotNull('coordinator_id')
            ->whereNotIn('coordinator_id', DB::table('researchers')->pluck('id'))
            ->update(['coordinator_id' => null]);

        Schema::table('research_projects', function (Blueprint $table) {
            $table->foreign('coordinator_id')
                ->references('id')
                ->on('researchers')
                ->nullOnDelete();
        });

        // 5. Migrar unidades já existentes para a tabela pivot
        $projects = DB::table('research_projects')->get();
        foreach ($projects as $proj) {
            if ($proj->organic_unit_id) {
                DB::table('research_project_organic_unit')->insertOrIgnore([
                    'research_project_id' => $proj->id,
                    'organic_unit_id' => $proj->organic_unit_id,
                    'created_at' => now(),
                    'updated_at' => now(),
                ]);
            }

            if (
                !empty($proj->funding_agency) ||
                (float) $proj->requested_budget > 0 ||
                (float) $proj->approved_budget > 0 ||
                $proj->status === 'funded'
            ) {
                DB::table('research_projects')
                    ->where('id', $proj->id)
                    ->update(['is_funded' => true]);
            }
        }
    }

    public function down(): void
    {
        Schema::dropIfExists('research_project_coordinator');
        Schema::dropIfExists('research_project_organic_unit');

        if (Schema::hasColumn('research_projects', 'is_funded')) {
            Schema::table('research_projects', function (Blueprint $table) {
                $table->dropColumn('is_funded');
            });
        }
    }
};