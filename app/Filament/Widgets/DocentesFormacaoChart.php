<?php

namespace App\Filament\Widgets;

use App\Models\DocenteEmFormacao;
use Filament\Widgets\ChartWidget;
use Filament\Widgets\Concerns\InteractsWithPageFilters;

class DocentesFormacaoChart extends ChartWidget
{
    use InteractsWithPageFilters;

    protected static ?string $heading = 'Docentes em Formação por Nível e Género';
    protected static ?string $maxHeight = '300px';

    protected function getType(): string
    {
        return 'bar';
    }

    protected function getData(): array
    {
        $unitId = $this->filters['organic_unit_id'] ?? null;
        $niveis = ['Mestrado', 'Doutorado', 'Pós-doutorado'];

        $masculino = [];
        $feminino = [];

        foreach ($niveis as $nivel) {
            $base = DocenteEmFormacao::where('nivel_em_curso', $nivel)
                ->when($unitId, fn ($q) => $q->where('organic_unit_id', $unitId));

            $masculino[] = (clone $base)->where('sexo', 'Masculino')->count();
            $feminino[] = (clone $base)->where('sexo', 'Feminino')->count();
        }

        return [
            'datasets' => [
                [
                    'label' => 'Masculino',
                    'data' => $masculino,
                    'backgroundColor' => '#003366',
                ],
                [
                    'label' => 'Feminino',
                    'data' => $feminino,
                    'backgroundColor' => '#d97706',
                ],
            ],
            'labels' => $niveis,
        ];
    }
}