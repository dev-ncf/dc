<?php

namespace App\Filament\Widgets;

use App\Models\OrganicUnit;
use Filament\Widgets\ChartWidget;
use Filament\Widgets\Concerns\InteractsWithPageFilters;

class ProducaoPorUnidadeChart extends ChartWidget
{
    use InteractsWithPageFilters;

    protected static ?string $heading = 'Top 10 Unidades Orgânicas (Publicações, Eventos e Bolsistas)';
    protected static ?string $maxHeight = '360px';
    protected int | string | array $columnSpan = 'full';

    protected function getType(): string
    {
        return 'bar';
    }

    protected function getOptions(): array
    {
        return [
            'indexAxis' => 'y',
        ];
    }

    protected function getData(): array
    {
        $year = $this->filters['year'] ?? null;
        $unitId = $this->filters['organic_unit_id'] ?? null;

        $units = OrganicUnit::query()
            ->when($unitId, fn ($q) => $q->where('id', $unitId))
            ->withCount([
                'publications' => fn ($q) => $q->when($year, fn ($p) => $p->where('publication_year', $year)),
                'events' => fn ($q) => $q->when($year, fn ($e) => $e->whereYear('start_date', $year)),
                'docentesEmFormacao',
            ])
            ->get()
            ->sortByDesc(fn ($u) => $u->publications_count + $u->events_count + $u->docentes_em_formacao_count)
            ->take(10);

        return [
            'datasets' => [
                [
                    'label' => 'Publicações',
                    'data' => $units->pluck('publications_count')->toArray(),
                    'backgroundColor' => '#003366',
                ],
                [
                    'label' => 'Eventos Científicos',
                    'data' => $units->pluck('events_count')->toArray(),
                    'backgroundColor' => '#d97706',
                ],
                [
                    'label' => 'Docentes em Formação',
                    'data' => $units->pluck('docentes_em_formacao_count')->toArray(),
                    'backgroundColor' => '#16a34a',
                ],
            ],
            'labels' => $units->map(fn ($u) => $u->sigla ?: $u->name)->values()->toArray(),
        ];
    }
}