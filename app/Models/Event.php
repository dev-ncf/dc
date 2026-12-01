<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Event extends Model
{
    //
    protected $fillable = [
        'title',
        'slug',
        'description',
        'featured_image',
        'start_date',
        'end_date',
        'location',
        'organic_unit_id',
        'user_id',
        'registration_url',
        'submitter_name',
        'submitter_email',
        'event_type',
        'scope',
        'scientific_area',
        'organizing_institution',
        'director_name',
        'participants_list_pdf',
        'modality',
        'link',
        'location',
        'professors',
        'students',
        'staff_cta',
        'evidence_photos',
        'is_published',
        'is_completed',
        'partners',
        'results_obtained',
        'main_constraints',
        'province',
        'participants_male',
        'participants_female',
    ];

    protected $casts = [
        'professors' => 'array',
        'students' => 'array',
        'staff_cta' => 'array',
        'evidence_photos' => 'array',
        'is_published' => 'boolean',
        'is_completed' => 'boolean',
        'start_date' => 'datetime',
        'end_date' => 'datetime',
    ];
    //  $table->string('event_type')->nullable(); // Palestra, Workshop, etc.
    //             $table->string('scope')->nullable(); // Local, Regional, Nacional, Internacional
    //             $table->string('scientific_area')->nullable();
    //             $table->string('organizing_institution')->nullable();
    //             $table->string('director_name')->nullable();
    //             $table->json('professors')->nullable();
    //             $table->json('students')->nullable();
    //             $table->json('staff_cta')->nullable();

    //             // 2º Momento: Pós-Realização
    //             $table->boolean('is_completed')->default(false); // Evento já realizado?
    //             $table->json('evidence_photos')->nullable(); // Mínimo 2 fotos
    //             $table->string('participants_list_pdf')->nullable(); // Opcional PDF

    public function organicUnit()
    {
        return $this->belongsTo(OrganicUnit::class);
    }
}
