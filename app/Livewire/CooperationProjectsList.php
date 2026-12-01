<?php

namespace App\Livewire;

use App\Models\CooperationProject;
use App\Models\OrganicUnit;
use Livewire\Component;
use Livewire\WithPagination;

class CooperationProjectsList extends Component
{
    use WithPagination;

    // Filtros de busca
    public string $search = '';
    public string $selectedScope = '';
    public string $selectedModality = '';
    public string $selectedUnit = '';

    // Projeto selecionado para o modal de detalhes
    public ?CooperationProject $selectedProject = null;
    public bool $showModal = false;

    // Resetar paginação ao alterar filtros
    public function updatingSearch(): void { $this->resetPage(); }
    public function updatingSelectedScope(): void { $this->resetPage(); }
    public function updatingSelectedModality(): void { $this->resetPage(); }
    public function updatingSelectedUnit(): void { $this->resetPage(); }

    public function openProjectModal(int $projectId): void
    {
        $this->selectedProject = CooperationProject::with(['coordinator', 'organicUnit', 'knowledgeArea'])->find($projectId);
        $this->showModal = true;
    }

    public function closeModal(): void
    {
        $this->showModal = false;
        $this->selectedProject = null;
    }

    public function render()
    {
        $projects = CooperationProject::query()
            ->with(['coordinator', 'organicUnit', 'knowledgeArea'])
            ->where('is_public', true)
            ->when($this->search, function ($query) {
                $query->where(function ($q) {
                    $q->where('title', 'like', "%{$this->search}%")
                      ->orWhere('partner_institution', 'like', "%{$this->search}%")
                      ->orWhere('partner_country', 'like', "%{$this->search}%")
                      ->orWhere('funding_agency', 'like', "%{$this->search}%");
                });
            })
            ->when($this->selectedScope, fn ($q) => $q->where('scope', $this->selectedScope))
            ->when($this->selectedModality, fn ($q) => $q->where('modality', $this->selectedModality))
            ->when($this->selectedUnit, fn ($q) => $q->where('organic_unit_id', $this->selectedUnit))
            ->orderBy('start_date', 'desc')
            ->paginate(9);

        $units = OrganicUnit::orderBy('name')->get();

        return view('livewire.cooperation-projects-list', [
            'projects' => $projects,
            'units' => $units,
        ]);
    }
}