<?php

namespace App\Filament\Widgets;

use App\Models\Publication;
use Filament\Widgets\ChartWidget;
use Filament\Widgets\Concerns\InteractsWithPageFilters;

class PublicacoesEvolucaoChart extends ChartWidget
{
    use InteractsWithPageFilters;

    protected static ?string $heading = 'Evolução da Produção Científica';
    protected static ?string $maxHeight = '300px';

    protected function getType(): string
    {
        return 'line';
    }

    protected function getData(): array
    {
        $year = $this->filters['year'] ?? null;
        $unitId = $this->filters['organic_unit_id'] ?? null;

        // Se escolheu um ano específico, mostra os 12 meses desse ano; senão, últimos 6 anos
        if ($year) {
            $meses = ['Jan', 'Fev', 'Mar', 'Abr', 'Mai', 'Jun', 'Jul', 'Ago', 'Set', 'Out', 'Nov', 'Dez'];
            $totalPorMes = [];
            $aprovadasPorMes = [];

            foreach (range(1, 12) as $m) {
                $base = Publication::where('publication_year', $year)
                    ->whereMonth('created_at', $m)
                    ->when($unitId, fn ($q) => $q->where('organic_unit_id', $unitId));

                $totalPorMes[] = (clone $base)->count();
                $aprovadasPorMes[] = (clone $base)->whereIn('status', ['approved', 'published'])->count();
            }

            return [
                'datasets' => [
                    [
                        'label' => "Submetidas ({$year})",
                        'data' => $totalPorMes,
                        'borderColor' => '#94a3b8',
                        'backgroundColor' => 'rgba(148, 163, 184, 0.15)',
                        'fill' => true,
                        'tension' => 0.35,
                    ],
                    [
                        'label' => "Aprovadas ({$year})",
                        'data' => $aprovadasPorMes,
                        'borderColor' => '#003366',
                        'backgroundColor' => 'rgba(0, 51, 102, 0.2)',
                        'fill' => true,
                        'tension' => 0.35,
                    ],
                ],
                'labels' => $meses,
            ];
        }

        $years = range(now()->year - 5, now()->year);
        $totais = [];
        $aprovadas = [];

        foreach ($years as $y) {
            $base = Publication::where('publication_year', $y)
                ->when($unitId, fn ($q) => $q->where('organic_unit_id', $unitId));

            $totais[] = (clone $base)->count();
            $aprovadas[] = (clone $base)->whereIn('status', ['approved', 'published'])->count();
        }

        return [
            'datasets' => [
                [
                    'label' => 'Total Registado',
                    'data' => $totais,
                    'borderColor' => '#d97706',
                    'backgroundColor' => 'rgba(217, 119, 6, 0.15)',
                    'fill' => true,
                    'tension' => 0.35,
                ],
                [
                    'label' => 'Aprovadas / Publicadas',
                    'data' => $aprovadas,
                    'borderColor' => '#003366',
                    'backgroundColor' => 'rgba(0, 51, 102, 0.2)',
                    'fill' => true,
                    'tension' => 0.35,
                ],
            ],
            'labels' => array_map('strval', $years),
        ];
    }
}