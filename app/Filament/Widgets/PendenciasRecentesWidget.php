<?php

namespace App\Filament\Widgets;

use App\Filament\Resources\RelatorioProgressoResource;
use App\Models\RelatorioProgresso;
use Filament\Tables;
use Filament\Tables\Table;
use Filament\Widgets\Concerns\InteractsWithPageFilters;
use Filament\Widgets\TableWidget as BaseWidget;

class PendenciasRecentesWidget extends BaseWidget
{
    use InteractsWithPageFilters;

    protected static ?string $heading = 'Relatórios de Bolsistas Aguardando Parecer';
    protected int | string | array $columnSpan = 1;

    public function table(Table $table): Table
    {
        $year = $this->filters['year'] ?? null;
        $unitId = $this->filters['organic_unit_id'] ?? null;

        return $table
            ->query(
                RelatorioProgresso::query()
                    ->with(['docente.organicUnit'])
                    ->where('status', 'submetido')
                    ->when($year, fn ($q) => $q->whereYear('periodo_fim', $year))
                    ->when($unitId, fn ($q) => $q->whereHas('docente', fn ($d) => $d->where('organic_unit_id', $unitId)))
                    ->latest('submitted_at')
            )
            ->columns([
                Tables\Columns\TextColumn::make('docente.nome_completo')->label('Bolsista'),
                Tables\Columns\TextColumn::make('docente.organicUnit.sigla')->label('Unidade')->badge(),
                Tables\Columns\TextColumn::make('submitted_at')->label('Submetido')->since(),
            ])
            ->actions([
                Tables\Actions\Action::make('analisar')
                    ->label('Analisar')
                    ->icon('heroicon-o-eye')
                    ->url(fn (RelatorioProgresso $record) => RelatorioProgressoResource::getUrl('view', ['record' => $record])),
            ])
            ->paginated([5]);
    }
}