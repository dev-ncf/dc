<?php
// app/Models/SubCommunity.php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class SubCommunity extends Model
{
    protected $fillable = ['community_id', 'code', 'name', 'slug', 'sort_order'];

    public function community(): BelongsTo
    {
        return $this->belongsTo(Community::class);
    }

    public function collections(): HasMany
    {
        return $this->hasMany(Collection::class)->orderBy('sort_order');
    }

    public function publications(): HasMany
    {
        return $this->hasMany(Publication::class);
    }
}