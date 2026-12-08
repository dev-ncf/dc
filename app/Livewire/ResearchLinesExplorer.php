<?php

namespace App\Livewire;

use App\Models\OrganicUnit;
use App\Models\ResearchLine;
use Livewire\Component;

class ResearchLinesExplorer extends Component
{
    public $selectedUnitId = null;
    public string $search = '';

    public function updatedSelectedUnitId($value): void
    {
        $this->selectedUnitId = $value === '' ? null : (int) $value;
    }

    public function clearFilters(): void
    {
        $this->selectedUnitId = null;
        $this->search = '';
    }

    public function render()
    {
        $units = OrganicUnit::query()
            ->whereHas('researchLines', fn ($q) => $q->where('is_active', true))
            ->withCount(['researchLines' => fn ($q) => $q->where('is_active', true)])
            ->orderBy('name')
            ->get();

        $lines = ResearchLine::query()
            ->with('organicUnit')
            ->where('is_active', true)
            ->when($this->selectedUnitId, fn ($q) => $q->where('organic_unit_id', $this->selectedUnitId))
            ->when(trim($this->search) !== '', function ($q) {
                $term = '%' . trim($this->search) . '%';
                $q->where(function ($sub) use ($term) {
                    $sub->where('title', 'like', $term)
                        ->orWhere('description', 'like', $term);
                });
            })
            ->orderBy('title')
            ->get();

        return view('livewire.research-lines-explorer', [
            'units' => $units,
            'lines' => $lines,
        ]);
    }
}