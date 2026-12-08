<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class PublicationResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        $isPublic = $this->visibility === 'public' && ! empty($this->file_path);

        return [
            'id' => $this->id,
            'title' => $this->title,
            'slug' => $this->slug,
            'author_name' => $this->author_name,
            'publication_year' => $this->publication_year,
            'abstract' => $this->abstract,
            'keywords' => $this->keywords ?? [],
            'visibility' => $this->visibility,
            'is_public' => $isPublic,

            // Em vez de expor o file_path real, expõe a rota da API para download
            'download_url' => $isPublic
                ? route('api.publications.download', $this->id)
                : null,

            'community' => $this->whenLoaded('community', fn () => [
                'id' => $this->community->id,
                'number' => $this->community->number,
                'name' => $this->community->name,
            ]),

            'sub_community' => $this->whenLoaded('subCommunity', fn () => $this->subCommunity ? [
                'id' => $this->subCommunity->id,
                'code' => $this->subCommunity->code,
                'name' => $this->subCommunity->name,
            ] : null),

            'collection' => $this->whenLoaded('collection', fn () => $this->collection ? [
                'id' => $this->collection->id,
                'code' => $this->collection->code,
                'name' => $this->collection->name,
            ] : null),

            'badge_label' => $this->collection?->name ?? $this->documentType?->name,
            'created_at' => $this->created_at?->toIso8601String(),
        ];
    }
}