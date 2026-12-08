<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // 1. Pivot: Múltiplos Inventores / Coordenadores (ligada a researchers)
        if (!Schema::hasTable('innovation_project_researcher')) {
            Schema::create('innovation_project_researcher', function (Blueprint $table) {
                $table->id();
                $table->foreignId('innovation_project_id')
                    ->constrained('innovation_projects')
                    ->cascadeOnDelete();
                $table->foreignId('researcher_id')
                    ->constrained('researchers')
                    ->cascadeOnDelete();
                $table->timestamps();

                $table->unique(['innovation_project_id', 'researcher_id'], 'innov_proj_researcher_unique');
            });
        }

        // 2. Pivot: Múltiplas Unidades Orgânicas
        if (!Schema::hasTable('innovation_project_organic_unit')) {
            Schema::create('innovation_project_organic_unit', function (Blueprint $table) {
                $table->id();
                $table->foreignId('innovation_project_id')
                    ->constrained('innovation_projects')
                    ->cascadeOnDelete();
                $table->foreignId('organic_unit_id')
                    ->constrained('organic_units')
                    ->cascadeOnDelete();
                $table->timestamps();

                $table->unique(['innovation_project_id', 'organic_unit_id'], 'innov_proj_unit_unique');
            });
        }

        // 3. Adicionar campos de cronograma e financiamento condicional
        Schema::table('innovation_projects', function (Blueprint $table) {
            if (!Schema::hasColumn('innovation_projects', 'start_date')) {
                $table->date('start_date')->nullable()->after('project_file_path');
            }
            if (!Schema::hasColumn('innovation_projects', 'end_date')) {
                $table->date('end_date')->nullable()->after('start_date');
            }
            if (!Schema::hasColumn('innovation_projects', 'is_funded')) {
                $table->boolean('is_funded')->default(false)->after('end_date');
            }
            if (!Schema::hasColumn('innovation_projects', 'funding_source')) {
                $table->string('funding_source')->nullable()->after('is_funded');
            }
            if (!Schema::hasColumn('innovation_projects', 'requested_budget')) {
                $table->decimal('requested_budget', 15, 2)->nullable()->after('funding_source');
            }
        });

        // 4. Tornar abstract e inventor_id opcionais
        Schema::table('innovation_projects', function (Blueprint $table) {
            $table->text('abstract')->nullable()->change();
            $table->unsignedBigInteger('inventor_id')->nullable()->change();
        });

        // 5. Trocar a FK inventor_id de users para researchers
        try {
            Schema::table('innovation_projects', function (Blueprint $table) {
                $table->dropForeign(['inventor_id']);
            });
        } catch (\Throwable $e) {
            // Ignora se já tiver sido removida
        }

        DB::table('innovation_projects')
            ->whereNotNull('inventor_id')
            ->whereNotIn('inventor_id', DB::table('researchers')->pluck('id'))
            ->update(['inventor_id' => null]);

        Schema::table('innovation_projects', function (Blueprint $table) {
            $table->foreign('inventor_id')
                ->references('id')
                ->on('researchers')
                ->nullOnDelete();
        });

        // 6. Migrar inventores já existentes para a tabela pivot
        $projects = DB::table('innovation_projects')->get();
        foreach ($projects as $proj) {
            if ($proj->inventor_id && DB::table('researchers')->where('id', $proj->inventor_id)->exists()) {
                DB::table('innovation_project_researcher')->insertOrIgnore([
                    'innovation_project_id' => $proj->id,
                    'researcher_id' => $proj->inventor_id,
                    'created_at' => now(),
                    'updated_at' => now(),
                ]);
            }
        }
    }

    public function down(): void
    {
        Schema::dropIfExists('innovation_project_researcher');
        Schema::dropIfExists('innovation_project_organic_unit');

        Schema::table('innovation_projects', function (Blueprint $table) {
            foreach (['start_date', 'end_date', 'is_funded', 'funding_source', 'requested_budget'] as $col) {
                if (Schema::hasColumn('innovation_projects', $col)) {
                    $table->dropColumn($col);
                }
            }
        });
    }
};