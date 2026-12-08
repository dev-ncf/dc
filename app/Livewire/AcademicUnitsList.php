<?php

namespace App\Livewire;

use Illuminate\Support\Collection;
use Illuminate\Support\Facades\DB;
use Livewire\Attributes\Url;
use Livewire\Component;

class AcademicUnitsList extends Component
{
    #[Url]
    public string $search = '';

    #[Url]
    public string $type = ''; // '' | 'faculdade' | 'extensao'

    #[Url]
    public string $location = '';

    public ?int $selectedUnitId = null;

    public function selectUnit(int $unitId): void
    {
        $this->selectedUnitId = $unitId;
    }

    public function closeModal(): void
    {
        $this->selectedUnitId = null;
    }

    public function resetFilters(): void
    {
        $this->reset(['search', 'type', 'location']);
    }

    public function getLocationsProperty(): array
    {
        return DB::table('organic_units')
            ->whereIn('type', ['faculdade', 'extensao'])
            ->distinct()
            ->orderBy('location')
            ->pluck('location')
            ->all();
    }

    public function getUnitsProperty(): Collection
    {
        $units = DB::table('organic_units')
            ->whereIn('type', ['faculdade', 'extensao'])
            ->when($this->type !== '', fn ($q) => $q->where('type', $this->type))
            ->when($this->location !== '', fn ($q) => $q->where('location', $this->location))
            ->when($this->search !== '', function ($q) {
                $term = '%' . trim($this->search) . '%';
                $q->where(function ($sub) use ($term) {
                    $sub->where('name', 'like', $term)
                        ->orWhere('sigla', 'like', $term)
                        ->orWhere('location', 'like', $term);
                });
            })
            ->orderByRaw("CASE WHEN type = 'faculdade' THEN 1 ELSE 2 END")
            ->orderBy('name')
            ->get();

        if ($units->isEmpty()) {
            return collect();
        }

        $unitIds = $units->pluck('id')->all();

        // Contagem de Cursos de Pós-Graduação
        $coursesCount = DB::table('courses')
            ->whereIn('organic_unit_id', $unitIds)
            ->selectRaw('organic_unit_id, COUNT(*) as total')
            ->groupBy('organic_unit_id')
            ->pluck('total', 'organic_unit_id');

        // Contagem de Linhas de Pesquisa activas
        $linesCount = DB::table('research_lines')
            ->whereIn('organic_unit_id', $unitIds)
            ->where('is_active', 1)
            ->selectRaw('organic_unit_id, COUNT(*) as total')
            ->groupBy('organic_unit_id')
            ->pluck('total', 'organic_unit_id');

        // Contagem de Publicações aprovadas (via unidade directa ou comunidade)
        $pubsCount = DB::table('publications as p')
            ->leftJoin('communities as c', 'c.id', '=', 'p.community_id')
            ->whereNull('p.deleted_at')
            ->where('p.status', 'approved')
            ->selectRaw('COALESCE(p.organic_unit_id, c.organic_unit_id) as unit_id, COUNT(p.id) as total')
            ->groupBy('unit_id')
            ->pluck('total', 'unit_id');

        // Contagem de Eventos publicados
        $eventsCount = DB::table('events')
            ->whereIn('organic_unit_id', $unitIds)
            ->where('is_published', 1)
            ->selectRaw('organic_unit_id, COUNT(*) as total')
            ->groupBy('organic_unit_id')
            ->pluck('total', 'organic_unit_id');

        // Contagem de Projectos de Investigação
        $projectsCount = DB::table('research_projects')
            ->whereIn('organic_unit_id', $unitIds)
            ->whereNull('deleted_at')
            ->selectRaw('organic_unit_id, COUNT(*) as total')
            ->groupBy('organic_unit_id')
            ->pluck('total', 'organic_unit_id');

        // Contagem de Docentes em Formação
        $trainingCount = DB::table('docentes_em_formacao')
            ->whereIn('organic_unit_id', $unitIds)
            ->selectRaw('organic_unit_id, COUNT(*) as total')
            ->groupBy('organic_unit_id')
            ->pluck('total', 'organic_unit_id');

        // Slug da comunidade no repositório (para link directo opcional)
        $communitySlugs = DB::table('communities')
            ->whereIn('organic_unit_id', $unitIds)
            ->pluck('slug', 'organic_unit_id');

        return $units->map(function ($u) use (
            $coursesCount,
            $linesCount,
            $pubsCount,
            $eventsCount,
            $projectsCount,
            $trainingCount,
            $communitySlugs
        ) {
            return [
                'id' => $u->id,
                'name' => trim($u->name),
                'sigla' => $u->sigla,
                'type' => $u->type,
                'type_label' => $u->type === 'faculdade' ? 'Faculdade' : 'Instituto Superior',
                'location' => $u->location,
                'slug' => $u->slug,
                'community_slug' => $communitySlugs[$u->id] ?? null,
                'courses_count' => (int) ($coursesCount[$u->id] ?? 0),
                'research_lines_count' => (int) ($linesCount[$u->id] ?? 0),
                'publications_count' => (int) ($pubsCount[$u->id] ?? 0),
                'events_count' => (int) ($eventsCount[$u->id] ?? 0),
                'projects_count' => (int) ($projectsCount[$u->id] ?? 0),
                'training_count' => (int) ($trainingCount[$u->id] ?? 0),
            ];
        });
    }

    public function getSelectedUnitDetailsProperty(): ?array
    {
        if (!$this->selectedUnitId) {
            return null;
        }

        $unit = DB::table('organic_units')
            ->whereIn('type', ['faculdade', 'extensao'])
            ->where('id', $this->selectedUnitId)
            ->first();

        if (!$unit) {
            return null;
        }

        $courses = DB::table('courses')
            ->where('organic_unit_id', $unit->id)
            ->orderBy('level')
            ->orderBy('name')
            ->get();

        $researchLines = DB::table('research_lines')
            ->where('organic_unit_id', $unit->id)
            ->where('is_active', 1)
            ->orderBy('title')
            ->get();

        return [
            'unit' => $unit,
            'type_label' => $unit->type === 'faculdade' ? 'Faculdade' : 'Instituto Superior',
            'courses' => $courses,
            'research_lines' => $researchLines,
        ];
    }

    public function render()
    {
        $units = $this->units;

        return view('livewire.academic-units-list', [
            'units' => $units,
            'locations' => $this->locations,
            'faculdadesCount' => $units->where('type', 'faculdade')->count(),
            'institutosCount' => $units->where('type', 'extensao')->count(),
            'selectedDetails' => $this->selectedUnitDetails,
        ]);
    }
}