<?php

namespace App\Filament\Widgets;

use App\Models\DocenteEmFormacao;
use App\Models\Event;
use App\Models\Publication;
use App\Models\RelatorioProgresso;
use Filament\Widgets\Concerns\InteractsWithPageFilters;
use Filament\Widgets\StatsOverviewWidget as BaseWidget;
use Filament\Widgets\StatsOverviewWidget\Stat;

class DireccaoStatsOverview extends BaseWidget
{
    use InteractsWithPageFilters;

    protected int | string | array $columnSpan = 'full';

    protected function getStats(): array
    {
        $year = $this->filters['year'] ?? null;
        $unitId = $this->filters['organic_unit_id'] ?? null;

        $pubQuery = Publication::query()
            ->when($year, fn ($q) => $q->where('publication_year', $year))
            ->when($unitId, fn ($q) => $q->where('organic_unit_id', $unitId));

        $totalPubs = (clone $pubQuery)->count();
        $approvedPubs = (clone $pubQuery)->whereIn('status', ['approved', 'published'])->count();
        $pendingPubs = (clone $pubQuery)->where('status', 'pending')->count();

        $evtQuery = Event::query()
            ->when($year, fn ($q) => $q->whereYear('start_date', $year))
            ->when($unitId, fn ($q) => $q->where('organic_unit_id', $unitId));

        $totalEvents = (clone $evtQuery)->count();
        $completedEvents = (clone $evtQuery)->where('is_completed', true)->count();
        $totalParticipants = (int) (clone $evtQuery)->sum('participants_male') + (int) (clone $evtQuery)->sum('participants_female');

        $docQuery = DocenteEmFormacao::query()
            ->when($unitId, fn ($q) => $q->where('organic_unit_id', $unitId));

        $totalDocentes = (clone $docQuery)->count();
        $doutorandos = (clone $docQuery)->whereIn('nivel_em_curso', ['Doutorado', 'Pós-doutorado'])->count();

        $relPending = RelatorioProgresso::query()
            ->where('status', 'submetido')
            ->when($year, fn ($q) => $q->whereYear('periodo_fim', $year))
            ->when($unitId, fn ($q) => $q->whereHas('docente', fn ($d) => $d->where('organic_unit_id', $unitId)))
            ->count();

        $relApproved = RelatorioProgresso::query()
            ->where('status', 'aprovado')
            ->when($year, fn ($q) => $q->whereYear('periodo_fim', $year))
            ->when($unitId, fn ($q) => $q->whereHas('docente', fn ($d) => $d->where('organic_unit_id', $unitId)))
            ->count();

        // Sparkline últimos 5 anos de publicações
        $trendPubs = collect(range(now()->year - 4, now()->year))
            ->map(fn ($y) => Publication::where('publication_year', $y)
                ->when($unitId, fn ($q) => $q->where('organic_unit_id', $unitId))
                ->count())
            ->toArray();

        return [
            Stat::make('Produção Científica', $totalPubs)
                ->description("{$approvedPubs} aprovadas • {$pendingPubs} pendentes")
                ->descriptionIcon('heroicon-m-document-text')
                ->chart($trendPubs)
                ->color('primary'),

            Stat::make('Eventos & Participação', $totalEvents)
                ->description("{$completedEvents} realizados • {$totalParticipants} participantes")
                ->descriptionIcon('heroicon-m-calendar-days')
                ->color('info'),

            Stat::make('Docentes em Formação', $totalDocentes)
                ->description("{$doutorandos} em Doutoramento / Pós-doc")
                ->descriptionIcon('heroicon-m-academic-cap')
                ->color('success'),

            Stat::make('Relatórios de Bolsistas', $relPending)
                ->description("Aguardando revisão • {$relApproved} aprovados")
                ->descriptionIcon('heroicon-m-clipboard-document-check')
                ->color($relPending > 0 ? 'warning' : 'success'),
        ];
    }
}