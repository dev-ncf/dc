<?php

namespace App\Livewire;

use App\Models\OfficialDocument;
use App\Models\OrganicUnit;
use Illuminate\Support\Facades\Storage;
use Livewire\Attributes\Url;
use Livewire\Component;
use Livewire\WithPagination;

class OfficialDocumentsExplorer extends Component
{
    use WithPagination;

    #[Url(except: '')]
    public string $search = '';

    #[Url(except: '')]
    public string $category = '';

    #[Url(except: '')]
    public string $year = '';

    #[Url(except: '')]
    public string $organicUnitId = '';

    public ?int $previewDocumentId = null;

    public function updatingSearch(): void
    {
        $this->resetPage();
    }

    public function updatingCategory(): void
    {
        $this->resetPage();
    }

    public function updatingYear(): void
    {
        $this->resetPage();
    }

    public function updatingOrganicUnitId(): void
    {
        $this->resetPage();
    }

    public function setCategory(string $category): void
    {
        $this->category = $category;
        $this->resetPage();
    }

    public function clearFilters(): void
    {
        $this->reset(['search', 'category', 'year', 'organicUnitId']);
        $this->resetPage();
    }

    public function openPreview(int $documentId): void
    {
        $this->previewDocumentId = $documentId;
    }

    public function closePreview(): void
    {
        $this->previewDocumentId = null;
    }

    public function render()
    {
        $baseQuery = OfficialDocument::query()->where('is_active', true);

        // Contagem por categoria (apenas categorias que têm documentos activos ou todas)
        $categoryCounts = (clone $baseQuery)
            ->selectRaw('category, COUNT(*) as total')
            ->groupBy('category')
            ->pluck('total', 'category')
            ->all();

        // Anos disponíveis
        $years = (clone $baseQuery)
            ->distinct()
            ->orderByDesc('version_year')
            ->pluck('version_year')
            ->all();

        // Unidades orgânicas que emitiram documentos
        $units = OrganicUnit::query()
            ->whereIn('id', (clone $baseQuery)->whereNotNull('organic_unit_id')->distinct()->pluck('organic_unit_id'))
            ->orderBy('name')
            ->get();

        // Listagem filtrada e paginada
        $documents = (clone $baseQuery)
            ->with('organicUnit')
            ->when($this->category !== '', fn ($q) => $q->where('category', $this->category))
            ->when($this->year !== '', fn ($q) => $q->where('version_year', (int) $this->year))
            ->when($this->organicUnitId !== '', fn ($q) => $q->where('organic_unit_id', (int) $this->organicUnitId))
            ->when(trim($this->search) !== '', function ($q) {
                $term = '%' . trim($this->search) . '%';
                $q->where(function ($sub) use ($term) {
                    $sub->where('title', 'like', $term)
                        ->orWhere('document_number', 'like', $term)
                        ->orWhere('description', 'like', $term);
                });
            })
            ->orderByDesc('version_year')
            ->orderByDesc('published_at')
            ->orderByDesc('created_at')
            ->paginate(9);

        $previewDocument = $this->previewDocumentId
            ? OfficialDocument::with('organicUnit')->where('is_active', true)->find($this->previewDocumentId)
            : null;

        return view('livewire.official-documents-explorer', [
            'documents' => $documents,
            'categories' => OfficialDocument::CATEGORIES,
            'categoryCounts' => $categoryCounts,
            'totalActive' => array_sum($categoryCounts),
            'years' => $years,
            'units' => $units,
            'previewDocument' => $previewDocument,
            'previewUrl' => $previewDocument?->document_file_path
                ? Storage::url($previewDocument->document_file_path)
                : null,
        ]);
    }
}