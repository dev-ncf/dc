<?php

namespace App\Livewire;

use App\Models\Event;
use App\Models\OrganicUnit;
use Livewire\Component;
use Livewire\WithPagination;

class EventExplorer extends Component
{
    use WithPagination;

    public $unitFilter = '';
    public $typeFilter = '';
    public $statusFilter = 'upcoming'; // 'upcoming' (agendados) ou 'completed' (realizados)

    public function updatedUnitFilter() { $this->resetPage(); }
    public function updatedTypeFilter() { $this->resetPage(); }
    public function updatedStatusFilter() { $this->resetPage(); }

    public function render()
    {
        $query = Event::query()
            ->with('organicUnit');
            

        // Filtro por Estado (Agendados vs Realizados)
        // if ($this->statusFilter === 'completed') {
            
        //     $query->where('is_completed', true)->orderBy('start_date', 'desc');
        // } else {
        //     $query->where('is_completed', false)
        //           ->where('start_date', '>=', now()->subDays(1))
        //           ->orderBy('start_date', 'asc');
        //           dd($query->get());
        // }

        if ($this->unitFilter) {
            $query->where('organic_unit_id', $this->unitFilter);
        }

        if ($this->typeFilter) {
            $query->where('event_type', $this->typeFilter);
        }

        return view('livewire.event-explorer', [
            'events' => $query->paginate(9),
            'units' => OrganicUnit::orderBy('name')->get(),
        ])->layout('components.layouts.app');
    }
}