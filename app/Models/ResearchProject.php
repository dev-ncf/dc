<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;
use Illuminate\Database\Eloquent\Relations\MorphMany;

class ResearchProject extends Model
{
    use SoftDeletes;

    protected $fillable = [
        'title',
        'abstract',
        'description',
        'status',
        'is_funded',
        'requested_budget',
        'approved_budget',
        'start_date',
        'end_date',
        'project_file_path',
        'coordinator_id',
        'knowledge_area_id',
        'organic_unit_id',
        'funding_agency',
        'is_public',
        'external_proponent_name',
        'external_proponent_email',
    ];

    protected $casts = [
        'start_date' => 'datetime',
        'end_date' => 'datetime',
        'is_funded' => 'boolean',
        'is_public' => 'boolean',
        'requested_budget' => 'decimal:2',
        'approved_budget' => 'decimal:2',
    ];

    // Múltiplos coordenadores (tabela researchers)
    public function coordinators(): BelongsToMany
    {
        return $this->belongsToMany(Researcher::class, 'research_project_coordinator', 'research_project_id', 'researcher_id')
            ->withTimestamps();
    }

    // Múltiplas unidades orgânicas
    public function organicUnits(): BelongsToMany
    {
        return $this->belongsToMany(OrganicUnit::class, 'research_project_organic_unit', 'research_project_id', 'organic_unit_id')
            ->withTimestamps();
    }

    // Coordenador único legado (agora também aponta para Researcher)
    public function coordinator(): BelongsTo
    {
        return $this->belongsTo(Researcher::class, 'coordinator_id');
    }

    public function knowledgeArea(): BelongsTo
    {
        return $this->belongsTo(KnowledgeArea::class);
    }

    public function organicUnit(): BelongsTo
    {
        return $this->belongsTo(OrganicUnit::class);
    }

    public function teamMembers(): BelongsToMany
    {
        return $this->belongsToMany(User::class, 'project_user')
            ->withPivot('role')
            ->withTimestamps();
    }

    public function evaluations(): MorphMany
    {
        return $this->morphMany(Evaluation::class, 'evaluable');
    }
}