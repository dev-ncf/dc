<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;

class InnovationProject extends Model
{
    use HasFactory;

    protected $fillable = [
        'title',
        'inventor_id',
        'knowledge_area_id',
        'innovation_type',
        'trl_level',
        'abstract',
        'market_potential',
        'project_file_path',
        'start_date',
        'end_date',
        'is_funded',
        'funding_source',
        'requested_budget',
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

    // Múltiplos inventores / coordenadores (tabela researchers)
    public function inventors(): BelongsToMany
    {
        return $this->belongsToMany(Researcher::class, 'innovation_project_researcher', 'innovation_project_id', 'researcher_id')
            ->withTimestamps();
    }

    // Múltiplas unidades orgânicas
    public function organicUnits(): BelongsToMany
    {
        return $this->belongsToMany(OrganicUnit::class, 'innovation_project_organic_unit', 'innovation_project_id', 'organic_unit_id')
            ->withTimestamps();
    }

    // Inventor único legado (agora aponta para Researcher)
    public function inventor(): BelongsTo
    {
        return $this->belongsTo(Researcher::class, 'inventor_id');
    }

    public function knowledgeArea(): BelongsTo
    {
        return $this->belongsTo(KnowledgeArea::class, 'knowledge_area_id');
    }
}