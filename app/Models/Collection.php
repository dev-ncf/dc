<?php
// app/Models/Collection.php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Collection extends Model
{
    protected $fillable = [
        'community_id', 'sub_community_id', 'document_type_id',
        'code', 'name', 'slug', 'sort_order',
    ];

    public function community(): BelongsTo
    {
        return $this->belongsTo(Community::class);
    }

    public function subCommunity(): BelongsTo
    {
        return $this->belongsTo(SubCommunity::class);
    }

    public function documentType(): BelongsTo
    {
        return $this->belongsTo(DocumentType::class);
    }

    public function publications(): HasMany
    {
        return $this->hasMany(Publication::class);
    }
}