<?php
// app/Models/Community.php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Community extends Model
{
    protected $fillable = [
        'number', 'name', 'slug', 'description',
        'organic_unit_id', 'has_subcommunities', 'is_active',
    ];

    protected $casts = [
        'has_subcommunities' => 'boolean',
        'is_active' => 'boolean',
    ];

    public function organicUnit(): BelongsTo
    {
        return $this->belongsTo(OrganicUnit::class);
    }

    public function subCommunities(): HasMany
    {
        return $this->hasMany(SubCommunity::class)->orderBy('sort_order');
    }

    public function collections(): HasMany
    {
        return $this->hasMany(Collection::class)->orderBy('sort_order');
    }

    // Colecções directas (usado na Comunidade 1: Documentos normativos)
    public function directCollections(): HasMany
    {
        return $this->hasMany(Collection::class)
            ->whereNull('sub_community_id')
            ->orderBy('sort_order');
    }

    public function publications(): HasMany
    {
        return $this->hasMany(Publication::class);
    }
}