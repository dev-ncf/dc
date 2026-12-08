<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;

class ExtensionProject extends Model
{
    use HasFactory;

    protected $fillable = [
        'title',
        'coordinator_id',
        'knowledge_area_id',
        'community_partner',
        'target_beneficiaries',
        'abstract',
        'expected_impact',
        'project_file_path',
        'start_date',
        'end_date',
        'is_funded',
        'requested_budget',
        'funding_source',
        'status',
        'is_public',
    ];

    protected $casts = [
        'start_date' => 'date',
        'end_date' => 'date',
        'is_funded' => 'boolean',
        'requested_budget' => 'decimal:2',
        'is_public' => 'boolean',
    ];

    // Múltiplos coordenadores (tabela researchers)
    public function coordinators(): BelongsToMany
    {
        return $this->belongsToMany(Researcher::class, 'extension_project_coordinator', 'extension_project_id', 'researcher_id')
            ->withTimestamps();
    }

    // Múltiplas unidades orgânicas
    public function organicUnits(): BelongsToMany
    {
        return $this->belongsToMany(OrganicUnit::class, 'extension_project_organic_unit', 'extension_project_id', 'organic_unit_id')
            ->withTimestamps();
    }

    // Coordenador único legado (agora também aponta para Researcher)
    public function coordinator(): BelongsTo
    {
        return $this->belongsTo(Researcher::class, 'coordinator_id');
    }

    // Relação com a Área Científica
    public function knowledgeArea(): BelongsTo
    {
        return $this->belongsTo(KnowledgeArea::class, 'knowledge_area_id');
    }
}