<?php

namespace App\Livewire;

use App\Models\Collection;
use App\Models\Community;
use App\Models\Publication;
use App\Models\SubCommunity;
use Illuminate\Support\Facades\Storage;
use Livewire\Component;
use Livewire\WithPagination;

class RepositoryIndex extends Component
{
    use WithPagination;

    public string $search = '';
    public string $selectedCommunity = '';
    public string $selectedSubCommunity = '';
    public string $selectedCollection = '';
    public string $selectedYear = '';
    public string $sort = 'latest';
    public bool $showDirectory = true; // Mostra navegação visual das 25 comunidades/sub-níveis

    protected $queryString = [
        'search' => ['except' => ''],
        'selectedCommunity' => ['except' => ''],
        'selectedSubCommunity' => ['except' => ''],
        'selectedCollection' => ['except' => ''],
        'selectedYear' => ['except' => ''],
        'sort' => ['except' => 'latest'],
    ];

    public function updatingSearch(): void
    {
        $this->resetPage();
    }

    public function updatedSelectedCommunity(): void
    {
        $this->selectedSubCommunity = '';
        $this->selectedCollection = '';
        $this->resetPage();
    }

    public function updatedSelectedSubCommunity(): void
    {
        $this->selectedCollection = '';
        $this->resetPage();
    }

    public function updatedSelectedCollection(): void
    {
        $this->resetPage();
    }

    public function updatedSelectedYear(): void
    {
        $this->resetPage();
    }

    public function selectCommunity(int $id): void
    {
        $this->selectedCommunity = (string) $id;
        $this->selectedSubCommunity = '';
        $this->selectedCollection = '';
        $this->resetPage();
    }

    public function selectSubCommunity(int $id): void
    {
        $this->selectedSubCommunity = (string) $id;
        $this->selectedCollection = '';
        $this->resetPage();
    }

    public function selectCollection(int $id): void
    {
        $this->selectedCollection = (string) $id;
        $this->resetPage();
    }

    public function resetFilters(): void
    {
        $this->reset([
            'search',
            'selectedCommunity',
            'selectedSubCommunity',
            'selectedCollection',
            'selectedYear',
        ]);
        $this->sort = 'latest';
        $this->resetPage();
    }

    public function downloadFile(int $publicationId)
    {
        $pub = Publication::where('status', 'approved')->findOrFail($publicationId);

        if ($pub->visibility !== 'public' || ! $pub->file_path) {
            abort(403, 'Acesso não autorizado.');
        }

        if (Storage::disk('public')->exists($pub->file_path)) {
            return Storage::disk('public')->download($pub->file_path, $pub->slug . '.pdf');
        }

        return Storage::download($pub->file_path, $pub->slug . '.pdf');
    }

    public function render()
    {
        $communities = Community::where('is_active', true)
            ->withCount(['publications' => fn ($q) => $q->where('status', 'approved')])
            ->orderBy('number')
            ->get();

        $activeCommunity = $this->selectedCommunity
            ? Community::with([
                'subCommunities' => fn ($q) => $q->withCount(['publications' => fn ($p) => $p->where('status', 'approved')]),
                'directCollections' => fn ($q) => $q->withCount(['publications' => fn ($p) => $p->where('status', 'approved')]),
            ])->find($this->selectedCommunity)
            : null;

        $subCommunities = $activeCommunity && $activeCommunity->has_subcommunities
            ? $activeCommunity->subCommunities
            : collect();

        $activeSubCommunity = $this->selectedSubCommunity
            ? SubCommunity::with([
                'collections' => fn ($q) => $q->withCount(['publications' => fn ($p) => $p->where('status', 'approved')]),
            ])->find($this->selectedSubCommunity)
            : null;

        // Colecções disponíveis no filtro
        $collections = collect();
        if ($activeCommunity) {
            if (! $activeCommunity->has_subcommunities) {
                $collections = $activeCommunity->directCollections;
            } elseif ($activeSubCommunity) {
                $collections = $activeSubCommunity->collections;
            }
        }

        $years = Publication::where('status', 'approved')
            ->distinct()
            ->orderByDesc('publication_year')
            ->pluck('publication_year');

        $query = Publication::with(['community', 'subCommunity', 'collection'])
            ->where('status', 'approved')
            ->when($this->search, function ($q) {
                $term = '%' . $this->search . '%';
                $q->where(function ($sub) use ($term) {
                    $sub->where('title', 'like', $term)
                        ->orWhere('author_name', 'like', $term)
                        ->orWhere('abstract', 'like', $term)
                        ->orWhere('keywords', 'like', $term);
                });
            })
            ->when($this->selectedCommunity, fn ($q) => $q->where('community_id', $this->selectedCommunity))
            ->when($this->selectedSubCommunity, fn ($q) => $q->where('sub_community_id', $this->selectedSubCommunity))
            ->when($this->selectedCollection, fn ($q) => $q->where('collection_id', $this->selectedCollection))
            ->when($this->selectedYear, fn ($q) => $q->where('publication_year', $this->selectedYear));

        match ($this->sort) {
            'oldest' => $query->orderBy('publication_year', 'asc'),
            'title' => $query->orderBy('title', 'asc'),
            default => $query->orderByDesc('publication_year')->latest(),
        };

        return view('livewire.repository-index', [
            'publications' => $query->paginate(10),
            'communities' => $communities,
            'activeCommunity' => $activeCommunity,
            'subCommunities' => $subCommunities,
            'activeSubCommunity' => $activeSubCommunity,
            'collections' => $collections,
            'years' => $years,
        ]);
    }
}