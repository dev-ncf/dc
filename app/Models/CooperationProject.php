<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;

class CooperationProject extends Model
{
    use HasFactory;

    protected $table = 'cooperation_projects';

    protected $guarded = ['id'];

    protected $casts = [
        'start_date' => 'date',
        'end_date' => 'date',
        'budget' => 'decimal:2',
        'is_funded' => 'boolean',
        'is_public' => 'boolean',
    ];

    // Múltiplos coordenadores (tabela pivot: cooperation_project_researcher)
    public function coordinators(): BelongsToMany
    {
        return $this->belongsToMany(Researcher::class, 'cooperation_project_researcher')
            ->withTimestamps();
    }

    // Múltiplas unidades orgânicas (tabela pivot: cooperation_project_organic_unit)
    public function organicUnits(): BelongsToMany
    {
        return $this->belongsToMany(OrganicUnit::class, 'cooperation_project_organic_unit')
            ->withTimestamps();
    }

    public function coordinator(): BelongsTo
    {
        return $this->belongsTo(Researcher::class, 'coordinator_id');
    }

    public function organicUnit(): BelongsTo
    {
        return $this->belongsTo(OrganicUnit::class, 'organic_unit_id');
    }

    public function knowledgeArea(): BelongsTo
    {
        return $this->belongsTo(KnowledgeArea::class, 'knowledge_area_id');
    }
}