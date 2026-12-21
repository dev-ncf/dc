<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Course extends Model
{
    protected $fillable = [
        'name',
        'edition',
        'description',
        'level',
        'regime',
        'duration',
        'start_date',
        'end_date',
        'status',
        'is_manual_status',
        'ponto_situacao',
        'ponto_situacao_updated_at',
        'finalized_at',
        'finalization_notes',
        'organic_unit_id',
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
    ];

    protected $casts = [
        'is_manual_status' => 'boolean',
        'ponto_situacao_updated_at' => 'datetime',
        'finalized_at' => 'datetime',
        'has_approved_curriculum' => 'boolean',
        'has_postgrad_regulation' => 'boolean',
        'scientific_committee_active' => 'boolean',
        'academic_support_mechanisms' => 'array',
        'pass_rate' => 'decimal:2',
        'dropout_rate' => 'decimal:2',
        'retention_rate' => 'decimal:2',
    ];

    // Accessors úteis para a tabela e relatórios:


    public const STATUS_LABELS = [
        'por_iniciar' => 'Por Iniciar',
        'em_curso'    => 'Em Curso',
        'atrasado'    => 'Em Atraso',
        'finalizado'  => 'Finalizado',
        'suspenso'    => 'Suspenso',
        'cancelado'   => 'Cancelado',
    ];

    public const STATUS_COLORS = [
        'por_iniciar' => 'warning',
        'em_curso'    => 'info',
        'atrasado'    => 'danger',
        'finalizado'  => 'success',
        'suspenso'    => 'gray',
        'cancelado'   => 'danger',
    ];
    public function getTotalTeachersAttribute(): int
    {
        return (int) $this->teachers_male + (int) $this->teachers_female;
    }

    public function getTotalStudentsAttribute(): int
    {
        return (int) $this->students_male + (int) $this->students_female;
    }

    public function getStudentSupervisorRatioAttribute(): ?float
    {
        if ((int) $this->active_supervisors_count <= 0) {
            return null;
        }

        return round($this->total_students / $this->active_supervisors_count, 1);
    }

    protected static function booted(): void
    {
        static::saving(function (Course $course) {
            if (!empty($course->edition)) {
                $course->edition = strtoupper(trim($course->edition));
            }

            if ($course->finalized_at !== null) {
                $course->status = 'finalizado';
            } elseif (!$course->is_manual_status) {
                $course->status = self::calculateStatusFromDates($course->start_date, $course->end_date);
            }

            if ($course->isDirty('ponto_situacao')) {
                $course->ponto_situacao_updated_at = now();
            }
        });
    }

    /**
     * Calcula o estado automático por Mês/Ano (YYYY-MM).
     * Se o prazo terminar sem finalizar, retorna 'atrasado'.
     */
    public static function calculateStatusFromDates(?string $startMonth, ?string $endMonth, bool $isFinalized = false): string
    {
        if ($isFinalized) {
            return 'finalizado';
        }

        $currentMonth = now()->format('Y-m');

        if (empty($startMonth) && empty($endMonth)) {
            return 'por_iniciar';
        }

        if (!empty($startMonth) && $currentMonth < $startMonth) {
            return 'por_iniciar';
        }

        if (!empty($endMonth) && $currentMonth > $endMonth) {
            return 'atrasado';
        }

        return 'em_curso';
    }

    /**
     * Estado efectivo em tempo real.
     */
    public function getCurrentStatusAttribute(): string
    {
        if ($this->finalized_at !== null) {
            return 'finalizado';
        }

        if ($this->is_manual_status && in_array($this->status, ['suspenso', 'cancelado'], true)) {
            return $this->status;
        }

        return self::calculateStatusFromDates($this->start_date, $this->end_date, false);
    }

    /**
     * Indica se o curso está em atraso (tempo acabou sem premir Finalizar).
     */
    public function getIsOverdueAttribute(): bool
    {
        return $this->current_status === 'atrasado';
    }

    /**
     * Quantidade de meses de atraso desde o mês/ano de fim previsto.
     */
    public function getDelayMonthsAttribute(): int
    {
        if (!$this->is_overdue || empty($this->end_date) || !preg_match('/^(\d{4})-(\d{2})$/', $this->end_date, $m)) {
            return 0;
        }

        $endYear = (int) $m[1];
        $endMonth = (int) $m[2];
        $nowYear = (int) now()->format('Y');
        $nowMonth = (int) now()->format('m');

        return max(0, (($nowYear - $endYear) * 12) + ($nowMonth - $endMonth));
    }

    /**
     * Mensagem legível sobre o atraso ou finalização.
     */
    public function getDelayInfoAttribute(): ?string
    {
        if ($this->finalized_at !== null) {
            return 'Finalizado em ' . $this->finalized_at->format('d/m/Y');
        }

        if ($this->is_overdue) {
            $months = $this->delay_months;
            $label = $months === 1 ? '1 mês' : "{$months} meses";
            return "Atraso de {$label} (prazo: " . self::formatMonthYear($this->end_date) . ")";
        }

        return $this->is_manual_status ? 'Estado manual' : 'Automático';
    }

    public static function formatMonthYear(?string $ym): string
    {
        if (empty($ym) || !preg_match('/^(\d{4})-(\d{2})$/', $ym, $matches)) {
            return '—';
        }

        $months = [
            '01' => 'Jan',
            '02' => 'Fev',
            '03' => 'Mar',
            '04' => 'Abr',
            '05' => 'Mai',
            '06' => 'Jun',
            '07' => 'Jul',
            '08' => 'Ago',
            '09' => 'Set',
            '10' => 'Out',
            '11' => 'Nov',
            '12' => 'Dez',
        ];

        return ($months[$matches[2]] ?? $matches[2]) . '/' . $matches[1];
    }
    public function organicUnit(): BelongsTo
    {
        return $this->belongsTo(OrganicUnit::class, 'organic_unit_id');
    }
    public function researchLines()
    {
        return $this->hasMany(ResearchLine::class);
    }
}
