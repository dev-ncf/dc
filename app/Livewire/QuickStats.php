<?php

namespace App\Livewire;

use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\DB;
use Livewire\Component;

class QuickStats extends Component
{
    public array $stats = [];

    public function mount(): void
    {
        // Cache de 5 minutos para não sobrecarregar a página inicial
        $this->stats = Cache::remember('home_quick_stats', 300, function () {
            // 1. Publicações Académicas aprovadas
            $publications = DB::table('publications')
                ->whereNull('deleted_at')
                ->where('status', 'approved')
                ->count();

            // 2. Projectos (Investigação + Extensão + Inovação + Cooperação)
            $researchProjects = DB::table('research_projects')
                ->whereNull('deleted_at')
                ->where('status', '!=', 'rejected')
                ->count();

            $extensionProjects = DB::table('extension_projects')
                ->whereNotIn('status', ['rejected', 'canceled'])
                ->count();

            $innovationProjects = DB::table('innovation_projects')
                ->whereNotIn('status', ['rejected', 'canceled'])
                ->count();

            $cooperationProjects = DB::table('cooperation_projects')
                ->whereNotIn('status', ['canceled', 'suspended'])
                ->count();

            $totalAllProjects = $researchProjects + $extensionProjects + $innovationProjects + $cooperationProjects;

            // 3. Faculdades e Institutos (unidades académicas)
            $facultiesCount = DB::table('organic_units')
                ->where('type', 'faculdade')
                ->count();

            $institutesCount = DB::table('organic_units')
                ->where('type', 'extensao')
                ->count();

            $academicUnitsCount = $facultiesCount + $institutesCount;

            // Total geral incluindo centros de estudo/reitoria (caso queira mostrar no detalhe)
            $allUnitsCount = DB::table('organic_units')->count();

            return [
                'publications' => $publications,
                // Use $researchProjects se quiser contar apenas a tabela research_projects,
                // ou $totalAllProjects para contar Investigação + Extensão + Inovação + Cooperação
                'projects' => $researchProjects,
                'all_projects' => $totalAllProjects,
                'units' => $academicUnitsCount,
                'faculties' => $facultiesCount,
                'institutes' => $institutesCount,
                'all_units' => $allUnitsCount,
            ];
        });
    }

    public function render()
    {
        return view('livewire.quick-stats');
    }
}