<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Researcher extends Model
{
    //
    protected $fillable = [
        'name',
        'academic_title',
        'email',
        'phone',
        'photo',
        'organic_unit_id',
        'thesis_defense_date',
        'training_university',
        'course',
        'training_country',
        'orcid',
        'status',
        'submitted_via_link',
    ];
    protected $casts = [
        'thesis_defense_date' => 'date',
        'submitted_via_link' => 'boolean',
    ];

    public function researchLines()
    {
        return $this->belongsToMany(ResearchLine::class, 'research_line_researcher');
    }
    public function organicUnit(): BelongsTo
    {
        return $this->belongsTo(OrganicUnit::class);
    }
}
