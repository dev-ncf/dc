<?php

use App\Models\Post;
use App\Models\Publication;
use App\Models\OrganicUnit;
use App\Models\Page;
use Illuminate\Support\Facades\Route;
use App\Livewire\PublicationRepository;
use App\Livewire\PublicationSubmission;
use App\Livewire\CourseCatalog;
use App\Livewire\ResearchLinesExplorer;
use App\Livewire\EventExplorer;
use App\Livewire\EventSubmission;
use App\Models\Event;
use App\Livewire\ProjectExplorer;
use App\Livewire\ProjectSubmission;
use App\Models\ResearchProject;
use App\Http\Controllers\InstitutionalController;
use App\Livewire\ExtensionExplorer;
use App\Livewire\ExtensionSubmission;
use App\Livewire\InnovationExplorer;
use App\Livewire\PolicyExplorer;
use App\Livewire\PublicationPolicyExplorer;
use App\Livewire\PhdCourses;
use App\Livewire\MasterCourses;
use App\Http\Controllers\CourseDetailController;
use App\Livewire\DocentesEmFormacaoList;
use Illuminate\Support\Facades\Session;
use App\Livewire\CooperationProjectsList;
use App\Livewire\OfficialDocumentsExplorer;
use App\Livewire\RepositoryIndex;
use App\Services\GeoLocationService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;
use App\Livewire\PublicResearcherForm;

Route::get('/curso/{course}', [CourseDetailController::class, 'show'])->name('courses.show');



// Link colectivo (com validade e assinatura digital)
Route::get('/investigador/registo', PublicResearcherForm::class)
    ->name('researchers.public-register')
    ->middleware('signed');

// Link individual para um professor específico actualizar os seus dados
Route::get('/investigador/actualizar/{researcher}', PublicResearcherForm::class)
    ->name('researchers.public-edit')
    ->middleware('signed');


Route::get('/documentos', OfficialDocumentsExplorer::class)->name('documentos.index');
Route::get('/politicas-investigacao', PolicyExplorer::class)->name('policies.index');
Route::get('/projectos-inovacao', InnovationExplorer::class);

Route::get('/docentes-em-formacao', DocentesEmFormacaoList::class);
Route::get('/inovacao/{id}', function ($id) {
    $project = \App\Models\InnovationProject::with(['inventor', 'knowledgeArea'])->findOrFail($id);
    return view('innovation-show', compact('project')); // Podes replicar o layout de detalhe adaptando para mercado e TRL
});

Route::get('/projectos-extensao', ExtensionExplorer::class);
Route::get('/projetos-cooperacao', CooperationProjectsList::class)
    ->name('public.cooperacao.projetos');
Route::get('/extensao/submeter-proposta', ExtensionSubmission::class);
Route::get('/extensao/{id}', function ($id) {
    $project = \App\Models\ExtensionProject::with(['coordinator', 'knowledgeArea'])->findOrFail($id);
    return view('extension-show', compact('project'));
});


Route::get('/estructura', [InstitutionalController::class, 'structure'])->name('institutional.structure');
Route::get('/identidade-estrategica', [InstitutionalController::class, 'identity'])->name('institutional.identity');

Route::get('/historial', [InstitutionalController::class, 'history'])->name('institutional.history');

Route::get('/projectos', ProjectExplorer::class)->name('projects.index');

Route::get('/projectos/submeter-proposta', ProjectSubmission::class)->name('projects.submit');

Route::get('/projecto/{id}', function ($id) {

    $project = ResearchProject::with(['coordinator', 'organicUnit', 'knowledgeArea', 'teamMembers'])
        ->where('is_public', true)
        ->findOrFail($id);

    return view('project-detail', [
        'project' => $project
    ]);
})->name('projects.show');

Route::get('/evento/{slug}', function ($slug) {
    // Busca o evento ou retorna erro 404 se não existir
    $event = Event::where('slug', $slug)
        ->where('is_published', true)
        ->firstOrFail();

    return view('event-detail', compact('event'));
})->name('event.show');

Route::get('/agenda/propor-evento', EventSubmission::class)->name('event.submit');

Route::get('/agenda', EventExplorer::class)->name('agenda');

// Route::get('/evento/{slug}', function ($slug) {
//     $event = \App\Models\Event::where('slug', $slug)->firstOrFail();
//     return view('event-detail', compact('event'));
// });

Route::get('/investigacao/linhas', ResearchLinesExplorer::class)->name('research.lines');
Route::get('/cursos', CourseCatalog::class)->name('cursos');
Route::get('/cursos/doutoramento', PhDCourses::class)->name('cursos-doutoramento');
Route::get('/cursos/mestrado', MasterCourses::class)->name('cursos-mestrado');

Route::get('/submeter', PublicationSubmission::class)->name('submeter');

Route::get('/repositorio/{slug}', function (Request $request, $slug) {
    $publication = Publication::where('slug', $slug)
        ->with(['documentType', 'knowledgeArea', 'organicUnit', 'course', 'user'])
        ->firstOrFail();

    // Evita contar visualizações repetidas se o usuário atualizar a página (F5) na mesma sessão
    $sessionKey = 'viewed_pub_' . $publication->id;
    if (!session()->has($sessionKey)) {
        $ip = $request->ip();
        $location = GeoLocationService::getLocation($ip);

        $publication->accessLogs()->create([
            'type'       => 'view',
            'country'    => $location['country'],
            'city'       => $location['city'],
            'ip_address' => $ip,
        ]);

        session()->put($sessionKey, true);
    }

    return view('publication-detail', compact('publication'));
})->name('publication.show');

Route::get('/repositorio/{slug}/download', function (Request $request, $slug) {
    $publication = Publication::where('slug', $slug)->firstOrFail();

    // Bloqueia se não for público e não estiver logado
    if ($publication->visibility !== 'public' && !auth()->check()) {
        abort(403, 'Acesso Restrito.');
    }

    // Registra o log de Download com País e Cidade
    $ip = $request->ip();
    $location = GeoLocationService::getLocation($ip);

    $publication->accessLogs()->create([
        'type'       => 'download',
        'country'    => $location['country'],
        'city'       => $location['city'],
        'ip_address' => $ip,
    ]);

    // Dispara o download seguro do arquivo
    $filePath = public_path($publication->file_path);
    if (file_exists($filePath)) {
        return response()->download($filePath, $publication->title . '.pdf');
    }

    if (Storage::disk('public')->exists($publication->file_path)) {
        return Storage::disk('public')->download($publication->file_path, $publication->title . '.pdf');
    }

    return back()->with('error', 'Ficheiro não encontrado.');
})->name('publication.download');
Route::get('/repositorio/{slug}/estatisticas', function (Request $request, $slug) {
    $publication = Publication::where('slug', $slug)->firstOrFail();

    $tab = $request->query('tab', 'views'); // padrão: views

    // Agrupamento de Visualizações por País
    $viewsByCountry = $publication->views()
        ->select('country', DB::raw('count(*) as total'))
        ->groupBy('country')
        ->orderByDesc('total')
        ->get();

    // Agrupamento de Downloads por País
    $downloadsByCountry = $publication->downloads()
        ->select('country', DB::raw('count(*) as total'))
        ->groupBy('country')
        ->orderByDesc('total')
        ->get();

    // Detalhamento de Cidades
    $viewsByCity = $publication->views()
        ->select('city', 'country', DB::raw('count(*) as total'))
        ->groupBy('city', 'country')
        ->orderByDesc('total')
        ->take(8)
        ->get();

    $downloadsByCity = $publication->downloads()
        ->select('city', 'country', DB::raw('count(*) as total'))
        ->groupBy('city', 'country')
        ->orderByDesc('total')
        ->take(8)
        ->get();

    return view('publication-stats', compact(
        'publication',
        'tab',
        'viewsByCountry',
        'downloadsByCountry',
        'viewsByCity',
        'downloadsByCity'
    ));
})->name('publication.stats');

Route::get('/repositorio', RepositoryIndex::class)->name('repositorio');

Route::get('/', function () {
    $upcomingEvents = \App\Models\Event::where('is_published', true)
        ->whereRaw('COALESCE(end_date, start_date) >= ?', [now()])
        ->orderBy('start_date', 'asc')
        ->take(5)
        ->get();

    $events = $upcomingEvents->count() < 5
        ? $upcomingEvents->concat(
            \App\Models\Event::where('is_published', true)
                ->whereRaw('COALESCE(end_date, start_date) < ?', [now()])
                ->orderBy('start_date', 'desc')
                ->take(5 - $upcomingEvents->count())
                ->get()
        )
        : $upcomingEvents;

    return view('welcome', [
        'events' => $events,
        'news' => Post::where('type', 'news')->where('is_published', true)->latest()->take(4)->get(),
        'stats' => [
            'publications' => Publication::where('status', 'published')->count(),
            'projects' => \App\Models\ResearchProject::where('status', 'approved')->count(),
            'units' => OrganicUnit::count(),
        ],
    ]);
});

// Rota para páginas dinâmicas (Historial, etc)
Route::get('/pagina/{slug}', function ($slug) {
    $page = Page::where('slug', $slug)->where('is_active', true)->firstOrFail();
    return view('page-detail', compact('page'));
});
Route::get('/relatorios-progresso/{relatorio}/imprimir', function (\App\Models\RelatorioProgresso $relatorio) {
    $user = auth()->user();
    $isBolsistaOnly = $user->docenteEmFormacao()->exists() && ($user->role ?? 'bolsista') === 'bolsista';

    abort_if($isBolsistaOnly && $user->docenteEmFormacao->id !== $relatorio->docente_em_formacao_id, 403);

    $relatorio->load(['docente.organicUnit']);

    return view('relatorios.imprimir', compact('relatorio'));
})->middleware('auth')->name('relatorios-progresso.imprimir');
Route::get('/admin/relatorio-executivo/imprimir', function (\Illuminate\Http\Request $request) {
    $year = $request->query('year');
    $unitId = $request->query('organic_unit_id');

    $publications = \App\Models\Publication::with(['documentType', 'collection', 'organicUnit'])
        ->when($year, fn($q) => $q->where('publication_year', $year))
        ->when($unitId, fn($q) => $q->where('organic_unit_id', $unitId))
        ->get();

    $events = \App\Models\Event::with('organicUnit')
        ->when($year, fn($q) => $q->whereYear('start_date', $year))
        ->when($unitId, fn($q) => $q->where('organic_unit_id', $unitId))
        ->get();

    $docentes = \App\Models\DocenteEmFormacao::with('organicUnit')
        ->when($unitId, fn($q) => $q->where('organic_unit_id', $unitId))
        ->get();

    $relatorios = \App\Models\RelatorioProgresso::where('status', '!=', 'rascunho')
        ->when($year, fn($q) => $q->whereYear('periodo_fim', $year))
        ->when($unitId, fn($q) => $q->whereHas('docente', fn($d) => $d->where('organic_unit_id', $unitId)))
        ->get();

    $unitName = $unitId ? (\App\Models\OrganicUnit::find($unitId)?->name ?? 'Unidade') : 'Todas as Unidades Orgânicas';

    return view('admin.relatorio-executivo', compact('publications', 'events', 'docentes', 'relatorios', 'year', 'unitName'));
})->middleware('auth')->name('admin.relatorio-executivo.imprimir');

Route::get('/lang/{locale}', function (string $locale) {
    if (in_array($locale, ['pt', 'en'])) {
        Session::put('locale', $locale);
    }
    return redirect()->back();
})->name('lang.switch');
