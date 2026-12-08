<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // 1. Adicionar is_funded e tornar coordinator_id e abstract opcionais (nullable)
        Schema::table('cooperation_projects', function (Blueprint $table) {
            $table->boolean('is_funded')->default(false)->after('end_date');
            $table->unsignedBigInteger('coordinator_id')->nullable()->change();
            $table->text('abstract')->nullable()->change();
        });

        // 2. Pivot: Múltiplas Unidades Orgânicas por Projecto
        Schema::create('cooperation_project_organic_unit', function (Blueprint $table) {
            $table->id();
            $table->foreignId('cooperation_project_id')
                ->constrained('cooperation_projects')
                ->cascadeOnDelete();
            $table->foreignId('organic_unit_id')
                ->constrained('organic_units')
                ->cascadeOnDelete();
            $table->timestamps();

            $table->unique(['cooperation_project_id', 'organic_unit_id'], 'coop_proj_unit_unique');
        });

        // 3. Pivot: Múltiplos Coordenadores (Researchers) por Projecto
        Schema::create('cooperation_project_researcher', function (Blueprint $table) {
            $table->id();
            $table->foreignId('cooperation_project_id')
                ->constrained('cooperation_projects')
                ->cascadeOnDelete();
            $table->foreignId('researcher_id')
                ->constrained('researchers')
                ->cascadeOnDelete();
            $table->timestamps();

            $table->unique(['cooperation_project_id', 'researcher_id'], 'coop_proj_researcher_unique');
        });

        // 4. Migrar registos já existentes para as novas tabelas pivot
        $existing = DB::table('cooperation_projects')->get();
        foreach ($existing as $proj) {
            if ($proj->organic_unit_id) {
                DB::table('cooperation_project_organic_unit')->insertOrIgnore([
                    'cooperation_project_id' => $proj->id,
                    'organic_unit_id' => $proj->organic_unit_id,
                    'created_at' => now(),
                    'updated_at' => now(),
                ]);
            }

            if ($proj->coordinator_id) {
                DB::table('cooperation_project_researcher')->insertOrIgnore([
                    'cooperation_project_id' => $proj->id,
                    'researcher_id' => $proj->coordinator_id,
                    'created_at' => now(),
                    'updated_at' => now(),
                ]);
            }

            if (!empty($proj->funding_agency) || !empty($proj->budget)) {
                DB::table('cooperation_projects')
                    ->where('id', $proj->id)
                    ->update(['is_funded' => true]);
            }
        }
    }

    public function down(): void
    {
        Schema::dropIfExists('cooperation_project_researcher');
        Schema::dropIfExists('cooperation_project_organic_unit');

        Schema::table('cooperation_projects', function (Blueprint $table) {
            $table->dropColumn('is_funded');
        });
    }
};