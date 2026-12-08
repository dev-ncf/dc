<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Resources\PublicationResource;
use App\Models\Community;
use App\Models\Publication;
use App\Models\SubCommunity;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class RepositoryController extends Controller
{
    /**
     * Lista publicações aprovadas com os mesmos filtros do RepositoryIndex.
     * GET /api/v1/publications
     */
    public function index(Request $request)
    {
        $perPage = min((int) $request->input('per_page', 10), 50);

        $query = Publication::with(['community', 'subCommunity', 'collection'])
            ->where('status', 'approved')
            ->when($request->filled('search'), function ($q) use ($request) {
                $term = '%' . $request->input('search') . '%';
                $q->where(function ($sub) use ($term) {
                    $sub->where('title', 'like', $term)
                        ->orWhere('author_name', 'like', $term)
                        ->orWhere('abstract', 'like', $term)
                        ->orWhere('keywords', 'like', $term);
                });
            })
            ->when($request->filled('community_id'), fn ($q) => $q->where('community_id', $request->input('community_id')))
            ->when($request->filled('sub_community_id'), fn ($q) => $q->where('sub_community_id', $request->input('sub_community_id')))
            ->when($request->filled('collection_id'), fn ($q) => $q->where('collection_id', $request->input('collection_id')))
            ->when($request->filled('year'), fn ($q) => $q->where('publication_year', $request->input('year')));

        match ($request->input('sort', 'latest')) {
            'oldest' => $query->orderBy('publication_year', 'asc'),
            'title' => $query->orderBy('title', 'asc'),
            default => $query->orderByDesc('publication_year')->latest(),
        };

        return PublicationResource::collection($query->paginate($perPage));
    }

    /**
     * Detalhes de uma única publicação pelo slug.
     * GET /api/v1/publications/{slug}
     */
    public function show(string $slug): PublicationResource
    {
        $publication = Publication::with(['community', 'subCommunity', 'collection'])
            ->where('status', 'approved')
            ->where('slug', $slug)
            ->firstOrFail();

        return new PublicationResource($publication);
    }

    /**
     * Retorna toda a estrutura de comunidades, sub-comunidades, colecções e anos
     * para montar o breadcrumb, menu exploratório e selects de filtro na app externa.
     * GET /api/v1/repository/filters
     */
    public function filters(Request $request): JsonResponse
    {
        $communities = Community::where('is_active', true)
            ->withCount(['publications' => fn ($q) => $q->where('status', 'approved')])
            ->orderBy('number')
            ->get(['id', 'number', 'name', 'has_subcommunities']);

        $years = Publication::where('status', 'approved')
            ->distinct()
            ->orderByDesc('publication_year')
            ->pluck('publication_year');

        $subCommunities = [];
        $collections = [];

        if ($request->filled('community_id')) {
            $activeCommunity = Community::with([
                'subCommunities' => fn ($q) => $q->withCount(['publications' => fn ($p) => $p->where('status', 'approved')]),
                'directCollections' => fn ($q) => $q->withCount(['publications' => fn ($p) => $p->where('status', 'approved')]),
            ])->find($request->input('community_id'));

            if ($activeCommunity) {
                if ($activeCommunity->has_subcommunities) {
                    $subCommunities = $activeCommunity->subCommunities;
                } else {
                    $collections = $activeCommunity->directCollections;
                }
            }
        }

        if ($request->filled('sub_community_id')) {
            $activeSubCommunity = SubCommunity::with([
                'collections' => fn ($q) => $q->withCount(['publications' => fn ($p) => $p->where('status', 'approved')]),
            ])->find($request->input('sub_community_id'));

            if ($activeSubCommunity) {
                $collections = $activeSubCommunity->collections;
            }
        }

        return response()->json([
            'communities' => $communities,
            'sub_communities' => $subCommunities,
            'collections' => $collections,
            'years' => $years,
        ]);
    }

    /**
     * Retorna a árvore hierárquica completa de uma só vez (ideal se quiseres fazer
     * filtros instantâneos no frontend sem fazer múltiplos requests ao clicar nos selects).
     * GET /api/v1/repository/tree
     */
    public function tree(): JsonResponse
    {
        $approvedCount = fn ($q) => $q->where('status', 'approved');

        $communities = Community::where('is_active', true)
            ->withCount(['publications' => $approvedCount])
            ->with([
                'subCommunities' => fn ($q) => $q->withCount(['publications' => $approvedCount])
                    ->with([
                        'collections' => fn ($c) => $c->withCount(['publications' => $approvedCount]),
                    ]),
                'directCollections' => fn ($q) => $q->withCount(['publications' => $approvedCount]),
            ])
            ->orderBy('number')
            ->get();

        $years = Publication::where('status', 'approved')
            ->distinct()
            ->orderByDesc('publication_year')
            ->pluck('publication_year');

        return response()->json([
            'communities' => $communities,
            'years' => $years,
        ]);
    }

    /**
     * Download do PDF público.
     * GET /api/v1/publications/{id}/download
     */
    public function download(int $id)
    {
        $pub = Publication::where('status', 'approved')->findOrFail($id);

        if ($pub->visibility !== 'public' || ! $pub->file_path) {
            abort(403, 'Acesso não autorizado.');
        }

        if (Storage::disk('public')->exists($pub->file_path)) {
            return Storage::disk('public')->download($pub->file_path, $pub->slug . '.pdf');
        }

        if (Storage::exists($pub->file_path)) {
            return Storage::download($pub->file_path, $pub->slug . '.pdf');
        }

        abort(404, 'Ficheiro não encontrado.');
    }
}