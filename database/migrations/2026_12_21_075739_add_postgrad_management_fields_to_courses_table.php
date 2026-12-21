<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('courses', function (Blueprint $table) {
            // 1. Organização e gestão dos cursos
            $table->boolean('has_approved_curriculum')->default(false);
            $table->string('curriculum_approval_ref')->nullable();
            $table->string('curriculum_plan_file')->nullable();
            $table->boolean('has_postgrad_regulation')->default(false);
            $table->string('regulation_file')->nullable();
            $table->string('coordinator_name')->nullable();
            $table->string('coordination_functioning')->nullable(); // regular, irregular, nao_constituida
            $table->boolean('scientific_committee_active')->default(false);
            $table->string('academic_calendar_compliance')->nullable(); // integral, parcial, incumprimento
            $table->text('governance_notes')->nullable();

            // 2. Corpo docente e qualificação académica
            $table->unsignedInteger('teachers_male')->default(0);
            $table->unsignedInteger('teachers_female')->default(0);
            $table->unsignedInteger('teachers_phd')->default(0);
            $table->unsignedInteger('teachers_masters')->default(0);
            $table->unsignedInteger('teachers_other_qualifications')->default(0);
            $table->unsignedInteger('teachers_full_time')->default(0);
            $table->unsignedInteger('teachers_part_time')->default(0);
            $table->unsignedInteger('teachers_with_research')->default(0);
            $table->text('research_experience_notes')->nullable();

            // 3. Acompanhamento e desempenho dos estudantes
            $table->unsignedInteger('students_male')->default(0);
            $table->unsignedInteger('students_female')->default(0);
            $table->unsignedInteger('students_foreign')->default(0);
            $table->decimal('pass_rate', 5, 2)->nullable();
            $table->decimal('dropout_rate', 5, 2)->nullable();
            $table->decimal('retention_rate', 5, 2)->nullable();
            $table->string('supervisor_monitoring_status')->nullable(); // regular, irregular, insuficiente, nao_aplicavel
            $table->json('academic_support_mechanisms')->nullable();
            $table->text('student_monitoring_notes')->nullable();

            // 4. Orientação de dissertações e teses
            $table->text('supervisor_assignment_criteria')->nullable();
            $table->unsignedInteger('active_supervisors_count')->default(0);
            $table->unsignedInteger('max_students_per_supervisor')->nullable();
            $table->string('has_work_plans_and_schedules')->nullable(); // sim, parcial, nao
            $table->unsignedInteger('defenses_completed_count')->default(0);
            $table->text('defense_evaluation_procedures')->nullable();
        });
    }

    public function down(): void
    {
        Schema::table('courses', function (Blueprint $table) {
            $table->dropColumn([
                'has_approved_curriculum',
                'curriculum_approval_ref',
                'curriculum_plan_file',
                'has_postgrad_regulation',
                'regulation_file',
                'coordinator_name',
                'coordination_functioning',
                'scientific_committee_active',
                'academic_calendar_compliance',
                'governance_notes',
                'teachers_male',
                'teachers_female',
                'teachers_phd',
                'teachers_masters',
                'teachers_other_qualifications',
                'teachers_full_time',
                'teachers_part_time',
                'teachers_with_research',
                'research_experience_notes',
                'students_male',
                'students_female',
                'students_foreign',
                'pass_rate',
                'dropout_rate',
                'retention_rate',
                'supervisor_monitoring_status',
                'academic_support_mechanisms',
                'student_monitoring_notes',
                'supervisor_assignment_criteria',
                'active_supervisors_count',
                'max_students_per_supervisor',
                'has_work_plans_and_schedules',
                'defenses_completed_count',
                'defense_evaluation_procedures',
            ]);
        });
    }
};