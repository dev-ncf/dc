<?php

namespace App\Filament\Pages;

use App\Filament\Widgets\DireccaoStatsOverview;
use App\Filament\Widgets\DocentesFormacaoChart;
use App\Filament\Widgets\EventosGeneroChart;
use App\Filament\Widgets\PendenciasRecentesWidget;
use App\Filament\Widgets\ProducaoPorUnidadeChart;
use App\Filament\Widgets\PublicacoesEvolucaoChart;
use App\Filament\Widgets\PublicacoesPorTipoChart;
use App\Filament\Widgets\RelatoriosProgressoChart;
use App\Models\DocenteEmFormacao;
use App\Models\Event;
use App\Models\OrganicUnit;
use App\Models\Publication;
use App\Models\RelatorioProgresso;
use Filament\Actions;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Pages\Dashboard as BaseDashboard;
use Filament\Pages\Dashboard\Concerns\HasFiltersForm;
use OpenSpout\Common\Entity\Row;
use OpenSpout\Writer\XLSX\Writer;

class Dashboard extends BaseDashboard
{
    use HasFiltersForm;

    public static function canViewDashboard(): bool
    {
        $user = auth()->user();

        if (! $user) {
            return false;
        }

        if (method_exists($user, 'hasAnyRole') && $user->hasAnyRole(['super_admin', 'Super Admin', 'admin', 'Admin'])) {
            return true;
        }

        if (in_array(strtolower((string) ($user->role ?? '')), ['admin', 'super_admin', 'super-admin'], true)) {
            return true;
        }

        return method_exists($user, 'can') && $user->can('page_Dashboard');
    }

    public static function shouldRegisterNavigation(): bool
    {
        return static::canViewDashboard();
    }

    public function mount(): void
    {
        if (static::canViewDashboard()) {
            return;
        }

        if ($url = static::getFirstPermittedUrl()) {
            $this->redirect($url);
            return;
        }

        abort(403, 'A sua conta não tem permissão para aceder a nenhum módulo do painel.');
    }

    protected static function getFirstPermittedUrl(): ?string
    {
        $panel = filament()->getCurrentPanel();
        if (! $panel) {
            return null;
        }

        $resources = collect($panel->getResources())
            ->sortBy(fn (string $resource) => $resource::getNavigationSort() ?? 0);

        foreach ($resources as $resource) {
            if ($resource::canViewAny() && $resource::shouldRegisterNavigation()) {
                return $resource::getUrl('index');
            }
        }

        $pages = collect($panel->getPages())
            ->reject(fn (string $page) => $page === static::class)
            ->sortBy(fn (string $page) => $page::getNavigationSort() ?? 0);

        foreach ($pages as $page) {
            if ($page::canAccess() && $page::shouldRegisterNavigation()) {
                return $page::getUrl();
            }
        }

        return null;
    }

    /**
     * Filtros Globais que controlam todos os gráficos e exportações
     */
    public function filtersForm(Form $form): Form
    {
        $anos = Publication::query()
            ->select('publication_year')
            ->distinct()
            ->orderByDesc('publication_year')
            ->pluck('publication_year', 'publication_year')
            ->toArray();

        if (! isset($anos[now()->year])) {
            $anos = [now()->year => now()->year] + $anos;
        }

        return $form->schema([
            Forms\Components\Section::make('Filtros Analíticos Globais')
                ->description('Filtre simultaneamente todos os indicadores, gráficos e exportações por ano e unidade orgânica.')
                ->icon('heroicon-o-funnel')
                ->collapsible()
                ->schema([
                    Forms\Components\Select::make('year')
                        ->label('Ano de Referência')
                        ->placeholder('Todos os anos')
                        ->options($anos)
                        ->native(false),

                    Forms\Components\Select::make('organic_unit_id')
                        ->label('Unidade Orgânica')
                        ->placeholder('Todas as Unidades Orgânicas')
                        ->options(fn () => OrganicUnit::orderBy('name')->pluck('name', 'id'))
                        ->searchable()
                        ->preload(),
                ])
                ->columns(2),
        ]);
    }

    public function getColumns(): int | string | array
    {
        return [
            'default' => 1,
            'md' => 2,
            'xl' => 2,
        ];
    }

    public function getWidgets(): array
    {
        if (! static::canViewDashboard()) {
            return [];
        }

        return [
            DireccaoStatsOverview::class,
            PublicacoesEvolucaoChart::class,
            PublicacoesPorTipoChart::class,
            ProducaoPorUnidadeChart::class,
            EventosGeneroChart::class,
            DocentesFormacaoChart::class,
            RelatoriosProgressoChart::class,
            PendenciasRecentesWidget::class,
        ];
    }

    /**
     * Botões de Exportação no topo da página
     */
    protected function getHeaderActions(): array
    {
        if (! static::canViewDashboard()) {
            return [];
        }

        return [
            Actions\Action::make('exportarExcel')
                ->label('Exportar Excel (.xlsx)')
                ->icon('heroicon-o-table-cells')
                ->color('success')
                ->action(fn () => $this->exportarExcel()),

            Actions\Action::make('exportarPdf')
                ->label('Relatório Executivo (PDF)')
                ->icon('heroicon-o-document-arrow-down')
                ->color('primary')
                ->url(fn () => route('admin.relatorio-executivo.imprimir', [
                    'year' => $this->filters['year'] ?? null,
                    'organic_unit_id' => $this->filters['organic_unit_id'] ?? null,
                ]))
                ->openUrlInNewTab(),
        ];
    }

    /**
     * Exportação Excel Multi-Abas usando OpenSpout (nativo no Filament)
     */
    public function exportarExcel()
    {
        $year = $this->filters['year'] ?? null;
        $unitId = $this->filters['organic_unit_id'] ?? null;

        $filename = 'relatorio-estatistico-unirovuma-' . ($year ?: 'geral') . '-' . now()->format('Ymd-His') . '.xlsx';

        return response()->streamDownload(function () use ($year, $unitId) {
            $writer = new Writer();
            $writer->openToFile('php://output');

            // ABA 1: RESUMO EXECUTIVO
            $writer->getCurrentSheet()->setName('Resumo Executivo');
            $writer->addRow(Row::fromValues(['UNIVERSIDADE ROVUMA - DIRECÇÃO CIENTÍFICA']));
            $writer->addRow(Row::fromValues(['Relatório Gerado em:', now()->format('d/m/Y H:i')]));
            $writer->addRow(Row::fromValues(['Filtro Ano:', $year ?: 'Todos']));
            $writer->addRow(Row::fromValues(['Filtro Unidade:', $unitId ? (OrganicUnit::find($unitId)?->name ?? 'N/A') : 'Todas']));
            $writer->addRow(Row::fromValues([]));
            $writer->addRow(Row::fromValues(['Indicador', 'Quantidade']));

            $pubQuery = Publication::query()
                ->when($year, fn ($q) => $q->where('publication_year', $year))
                ->when($unitId, fn ($q) => $q->where('organic_unit_id', $unitId));

            $evtQuery = Event::query()
                ->when($year, fn ($q) => $q->whereYear('start_date', $year))
                ->when($unitId, fn ($q) => $q->where('organic_unit_id', $unitId));

            $docQuery = DocenteEmFormacao::query()
                ->when($unitId, fn ($q) => $q->where('organic_unit_id', $unitId));

            $relQuery = RelatorioProgresso::query()
                ->when($year, fn ($q) => $q->whereYear('periodo_fim', $year))
                ->when($unitId, fn ($q) => $q->whereHas('docente', fn ($d) => $d->where('organic_unit_id', $unitId)));

            $writer->addRow(Row::fromValues(['Total de Publicações', (clone $pubQuery)->count()]));
            $writer->addRow(Row::fromValues(['Publicações Aprovadas/Publicadas', (clone $pubQuery)->whereIn('status', ['approved', 'published'])->count()]));
            $writer->addRow(Row::fromValues(['Publicações Pendentes', (clone $pubQuery)->where('status', 'pending')->count()]));
            $writer->addRow(Row::fromValues(['Eventos Científicos', (clone $evtQuery)->count()]));
            $writer->addRow(Row::fromValues(['Eventos Realizados', (clone $evtQuery)->where('is_completed', true)->count()]));
            $writer->addRow(Row::fromValues(['Participantes Masculinos em Eventos', (int) (clone $evtQuery)->sum('participants_male')]));
            $writer->addRow(Row::fromValues(['Participantes Femininos em Eventos', (int) (clone $evtQuery)->sum('participants_female')]));
            $writer->addRow(Row::fromValues(['Docentes em Formação', (clone $docQuery)->count()]));
            $writer->addRow(Row::fromValues(['Relatórios de Progresso Submetidos (Aguardando Revisão)', (clone $relQuery)->where('status', 'submetido')->count()]));
            $writer->addRow(Row::fromValues(['Relatórios de Progresso Aprovados', (clone $relQuery)->where('status', 'aprovado')->count()]));

            // ABA 2: PUBLICAÇÕES
            $writer->addNewSheetAndMakeItCurrent();
            $writer->getCurrentSheet()->setName('Publicacoes');
            $writer->addRow(Row::fromValues(['ID', 'Título', 'Autor', 'Grau', 'Ano', 'Tipo/Colecção', 'Unidade Orgânica', 'Estado', 'DOI']));

            $pubQuery->with(['documentType', 'collection', 'organicUnit'])
                ->orderByDesc('publication_year')
                ->chunk(500, function ($rows) use ($writer) {
                    foreach ($rows as $p) {
                        $writer->addRow(Row::fromValues([
                            $p->id,
                            $p->title,
                            $p->author_name,
                            $p->author_degree ?? '—',
                            $p->publication_year,
                            $p->collection?->name ?? $p->documentType?->name ?? '—',
                            $p->organicUnit?->name ?? 'Externo/Central',
                            $p->status,
                            $p->doi ?? '',
                        ]));
                    }
                });

            // ABA 3: EVENTOS
            $writer->addNewSheetAndMakeItCurrent();
            $writer->getCurrentSheet()->setName('Eventos Cientificos');
            $writer->addRow(Row::fromValues(['ID', 'Título', 'Tipo', 'Abrangência', 'Modalidade', 'Província', 'Data Início', 'Unidade', 'Realizado', 'Homens', 'Mulheres', 'Total Participantes']));

            $evtQuery->with('organicUnit')
                ->orderByDesc('start_date')
                ->chunk(500, function ($rows) use ($writer) {
                    foreach ($rows as $e) {
                        $m = (int) $e->participants_male;
                        $f = (int) $e->participants_female;
                        $writer->addRow(Row::fromValues([
                            $e->id,
                            $e->title,
                            $e->event_type,
                            $e->scope,
                            $e->modality,
                            $e->province ?? '—',
                            $e->start_date ? \Carbon\Carbon::parse($e->start_date)->format('d/m/Y') : '—',
                            $e->organicUnit?->sigla ?? 'CENTRAL',
                            $e->is_completed ? 'Sim' : 'Não',
                            $m,
                            $f,
                            $m + $f,
                        ]));
                    }
                });

            // ABA 4: DOCENTES EM FORMAÇÃO
            $writer->addNewSheetAndMakeItCurrent();
            $writer->getCurrentSheet()->setName('Docentes em Formacao');
            $writer->addRow(Row::fromValues(['ID', 'Nome Completo', 'Sexo', 'Unidade', 'Categoria', 'Nível em Curso', 'Curso', 'Instituição', 'País', 'Regime Bolsa', 'Financiador', 'Prev. Conclusão', 'Situação']));

            $docQuery->with('organicUnit')
                ->orderBy('nome_completo')
                ->chunk(500, function ($rows) use ($writer) {
                    foreach ($rows as $d) {
                        $writer->addRow(Row::fromValues([
                            $d->id,
                            $d->nome_completo,
                            $d->sexo,
                            $d->organicUnit?->sigla ?? '—',
                            $d->categoria,
                            $d->nivel_em_curso,
                            $d->curso,
                            $d->instituicao,
                            $d->pais,
                            $d->regime_bolsa,
                            $d->financiador ?? '—',
                            $d->ano_previsao_fim,
                            $d->situacao_actual ?? '—',
                        ]));
                    }
                });

            // ABA 5: RELATÓRIOS DE PROGRESSO
            $writer->addNewSheetAndMakeItCurrent();
            $writer->getCurrentSheet()->setName('Relatorios de Progresso');
            $writer->addRow(Row::fromValues(['ID', 'Bolsista', 'Unidade', 'N.º Relatório', 'Início Período', 'Fim Período', 'Estado', 'Submetido em']));

            $relQuery->with(['docente.organicUnit'])
                ->orderByDesc('submitted_at')
                ->chunk(500, function ($rows) use ($writer) {
                    foreach ($rows as $r) {
                        $writer->addRow(Row::fromValues([
                            $r->id,
                            $r->docente?->nome_completo ?? '—',
                            $r->docente?->organicUnit?->sigla ?? '—',
                            "{$r->numero_sequencial}.º",
                            $r->periodo_inicio?->format('d/m/Y') ?? '—',
                            $r->periodo_fim?->format('d/m/Y') ?? '—',
                            $r->status,
                            $r->submitted_at?->format('d/m/Y H:i') ?? '—',
                        ]));
                    }
                });

            $writer->close();
        }, $filename, [
            'Content-Type' => 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        ]);
    }
}