<?php

namespace App\Filament\Widgets;

use App\Models\Event;
use Filament\Widgets\ChartWidget;
use Filament\Widgets\Concerns\InteractsWithPageFilters;

class EventosGeneroChart extends ChartWidget
{
    use InteractsWithPageFilters;

    protected static ?string $heading = 'Participantes em Eventos por Género e Tipologia';
    protected static ?string $maxHeight = '300px';

    protected function getType(): string
    {
        return 'bar';
    }

    protected function getOptions(): array
    {
        return [
            'scales' => [
                'x' => ['stacked' => true],
                'y' => ['stacked' => true],
            ],
        ];
    }

    protected function getData(): array
    {
        $year = $this->filters['year'] ?? null;
        $unitId = $this->filters['organic_unit_id'] ?? null;

        $rows = Event::query()
            ->where('is_completed', true)
            ->when($year, fn ($q) => $q->whereYear('start_date', $year))
            ->when($unitId, fn ($q) => $q->where('organic_unit_id', $unitId))
            ->selectRaw('event_type, SUM(COALESCE(participants_male, 0)) as male, SUM(COALESCE(participants_female, 0)) as female')
            ->groupBy('event_type')
            ->get();

        return [
            'datasets' => [
                [
                    'label' => 'Masculino',
                    'data' => $rows->pluck('male')->map(fn ($v) => (int) $v)->toArray(),
                    'backgroundColor' => '#0284c7',
                ],
                [
                    'label' => 'Feminino',
                    'data' => $rows->pluck('female')->map(fn ($v) => (int) $v)->toArray(),
                    'backgroundColor' => '#e11d48',
                ],
            ],
            'labels' => $rows->pluck('event_type')->toArray(),
        ];
    }
}