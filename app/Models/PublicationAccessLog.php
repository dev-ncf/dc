<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class PublicationAccessLog extends Model
{
    protected $fillable = [
        'publication_id',
        'type',
        'country',
        'city',
        'ip_address',
    ];

    public function publication(): BelongsTo
    {
        return $this->belongsTo(Publication::class);
    }
}