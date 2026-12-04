<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class OrganicUnit extends Model
{
    protected $fillable = ['name', 'sigla', 'type', 'location', 'slug'];

    public function users(): HasMany
    {
        return $this->hasMany(User::class);
    }
    public function posts(): HasMany
    {
        return $this->hasMany(Post::class);
    }
    public function events(): HasMany
    {
        return $this->hasMany(Event::class);
    }
    public function communities(): HasMany
    {
        return $this->hasMany(Community::class);
    }
    public function collections(): HasMany
    {
        return $this->hasMany(Collection::class);
    }
    public function subCommunities(): HasMany
    {
        return $this->hasMany(SubCommunity::class);
    }
    public function documentTypes(): HasMany
    {
        return $this->hasMany(DocumentType::class);
    }
    public function researchProjects(): HasMany
    {
        return $this->hasMany(ResearchProject::class);
    }
    public function docentesEmFormacao(): HasMany
    {
        return $this->hasMany(DocenteEmFormacao::class);
    }
    public function publications(): HasMany
    {
        return $this->hasMany(Publication::class);
    }
    public function projects(): HasMany
    {
        return $this->hasMany(ResearchProject::class);
    }
    public function courses(): HasMany
    {
        return $this->hasMany(Course::class);
    }
    public function researchLines(): HasMany
    {
        return $this->hasMany(ResearchLine::class);
    }
    public function officials(): HasMany
    {
        return $this->hasMany(Official::class);
    }
    public function researchers(): HasMany
    {
        return $this->hasMany(Researcher::class);
    }
}
