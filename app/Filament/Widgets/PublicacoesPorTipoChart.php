<?php

namespace App\Filament\Widgets;

use App\Models\Publication;
use Filament\Widgets\ChartWidget;
use Filament\Widgets\Concerns\InteractsWithPageFilters;

class PublicacoesPorTipoChart extends ChartWidget
{
    use InteractsWithPageFilters;

    protected static ?string $heading = 'Publicações por Tipo / Colecção';
    protected static ?string $maxHeight = '300px';

    protected function getType(): string
    {
        return 'doughnut';
    }

    protected function getData(): array
    {
        $year = $this->filters['year'] ?? null;
        $unitId = $this->filters['organic_unit_id'] ?? null;

        $pubs = Publication::with(['collection', 'documentType'])
            ->when($year, fn ($q) => $q->where('publication_year', $year))
            ->when($unitId, fn ($q) => $q->where('organic_unit_id', $unitId))
            ->get()
            ->groupBy(fn (Publication $p) => $p->collection?->name ?? $p->documentType?->name ?? 'Outros')
            ->map->count()
            ->sortDesc();

        return [
            'datasets' => [
                [
                    'label' => 'Documentos',
                    'data' => $pubs->values()->toArray(),
                    'backgroundColor' => [
                        '#003366', '#d97706', '#0284c7', '#16a34a',
                        '#9333ea', '#e11d48', '#0d9488', '#64748b',
                    ],
                ],
            ],
            'labels' => $pubs->keys()->toArray(),
        ];
    }
}