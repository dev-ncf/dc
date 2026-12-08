<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class OfficialDocument extends Model
{
    protected $fillable = [
        'title',
        'document_number',
        'category',
        'organic_unit_id',
        'description',
        'document_file_path',
        'version_year',
        'published_at',
        'is_active',
    ];

    protected $casts = [
        'version_year' => 'integer',
        'published_at' => 'date',
        'is_active' => 'boolean',
    ];

    public const CATEGORIES = [
        'politica'          => 'Política Institucional',
        'regulamento'       => 'Regulamento',
        'ata'               => 'Ata',
        'deliberacao'       => 'Deliberação / Resolução',
        'despacho'          => 'Despacho / Circular',
        'calendario_agenda' => 'Calendário / Agenda',
        'guiao_manual'      => 'Guião / Manual Normativo',
        'outro'             => 'Outro Documento Oficial',
    ];

    public const CATEGORY_COLORS = [
        'politica'          => 'primary',
        'regulamento'       => 'info',
        'ata'               => 'warning',
        'deliberacao'       => 'success',
        'despacho'          => 'danger',
        'calendario_agenda' => 'gray',
        'guiao_manual'      => 'info',
        'outro'             => 'gray',
    ];

    public function organicUnit(): BelongsTo
    {
        return $this->belongsTo(OrganicUnit::class);
    }

    public function getCategoryLabelAttribute(): string
    {
        return self::CATEGORIES[$this->category] ?? $this->category;
    }
}