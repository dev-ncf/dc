<?php

namespace App\Livewire;

use App\Models\Publication;
use App\Services\GeoLocationService;
use Illuminate\Support\Facades\Storage;
use Livewire\Component;

class PublicationShow extends Component
{
    public Publication $publication;
    public int $totalViews = 0;
    public int $totalDownloads = 0;

    public function mount(string $slug)
    {
        $this->publication = Publication::where('slug', $slug)
            ->with(['documentType', 'knowledgeArea', 'organicUnit', 'course'])
            ->firstOrFail();

        // 1. REGISTRA A VISUALIZAÇÃO (View)
        // Evita inflar acessos caso dê F5 várias vezes na mesma sessão
        $sessionKey = 'viewed_publication_' . $this->publication->id;
        if (!session()->has($sessionKey)) {
            $ip = request()->ip();
            $location = GeoLocationService::getLocation($ip);

            $this->publication->accessLogs()->create([
                'type'       => 'view',
                'country'    => $location['country'],
                'city'       => $location['city'],
                'ip_address' => $ip,
            ]);

            session()->put($sessionKey, true);
        }

        $this->refreshCounts();
    }

    public function refreshCounts()
    {
        $this->totalViews = $this->publication->views()->count();
        $this->totalDownloads = $this->publication->downloads()->count();
    }

    // 2. REGISTRA O DOWNLOAD
    public function download()
    {
        if ($this->publication->visibility !== 'public' && !auth()->check()) {
            return;
        }

        $ip = request()->ip();
        $location = GeoLocationService::getLocation($ip);

        $this->publication->accessLogs()->create([
            'type'       => 'download',
            'country'    => $location['country'],
            'city'       => $location['city'],
            'ip_address' => $ip,
        ]);

        // Atualiza os contadores na tela instantaneamente!
        $this->refreshCounts();

        // Faz o download
        $filePath = public_path($this->publication->file_path);
        if (file_exists($filePath)) {
            return response()->download($filePath, $this->publication->title . '.pdf');
        }

        return Storage::disk('public')->download($this->publication->file_path, $this->publication->title . '.pdf');
    }

    public function render()
    {
        return view('livewire.publication-show')->layout('components.layouts.app');
    }
}