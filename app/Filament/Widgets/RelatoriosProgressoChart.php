<?php

namespace App\Filament\Widgets;

use App\Models\RelatorioProgresso;
use Filament\Widgets\ChartWidget;
use Filament\Widgets\Concerns\InteractsWithPageFilters;

class RelatoriosProgressoChart extends ChartWidget
{
    use InteractsWithPageFilters;

    protected static ?string $heading = 'Estado dos Relatórios de Progresso';
    protected static ?string $maxHeight = '300px';

    protected function getType(): string
    {
        return 'pie';
    }

    protected function getData(): array
    {
        $year = $this->filters['year'] ?? null;
        $unitId = $this->filters['organic_unit_id'] ?? null;

        $base = RelatorioProgresso::query()
            ->where('status', '!=', 'rascunho')
            ->when($year, fn ($q) => $q->whereYear('periodo_fim', $year))
            ->when($unitId, fn ($q) => $q->whereHas('docente', fn ($d) => $d->where('organic_unit_id', $unitId)));

        return [
            'datasets' => [
                [
                    'data' => [
                        (clone $base)->where('status', 'aprovado')->count(),
                        (clone $base)->where('status', 'submetido')->count(),
                        (clone $base)->where('status', 'devolvido')->count(),
                    ],
                    'backgroundColor' => ['#16a34a', '#f59e0b', '#dc2626'],
                ],
            ],
            'labels' => ['Aprovados', 'Aguardando Revisão', 'Devolvidos'],
        ];
    }
}
