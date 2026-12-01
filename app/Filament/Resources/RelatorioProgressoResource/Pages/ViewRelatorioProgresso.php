<?php

namespace App\Filament\Resources\RelatorioProgressoResource\Pages;

use App\Filament\Resources\RelatorioProgressoResource;
use App\Models\RelatorioProgresso;
use App\Models\RelatorioProgressoAdmin;
use Filament\Actions;
use Filament\Forms;
use Filament\Notifications\Notification;
use Filament\Resources\Pages\ViewRecord;

class ViewRelatorioProgresso extends ViewRecord
{
    protected static string $resource = RelatorioProgressoResource::class;

    protected function getHeaderActions(): array
    {
        return [
            Actions\Action::make('aprovar')
                ->label('Aprovar Relatório')
                ->icon('heroicon-o-check-circle')
                ->color('success')
                ->requiresConfirmation()
                ->visible(fn (RelatorioProgressoAdmin $record) => $record->status !== 'aprovado')
                ->form([
                    Forms\Components\Textarea::make('parecer_direccao')
                        ->label('Parecer / Observações (opcional)')
                        ->rows(3),
                ])
                ->action(function (RelatorioProgressoAdmin $record, array $data) {
                    $record->update([
                        'status' => 'aprovado',
                        'parecer_direccao' => $data['parecer_direccao'] ?? null,
                        'reviewed_at' => now(),
                        'reviewed_by' => auth()->id(),
                    ]);

                    RelatorioProgressoResource::notificarBolsista($record);
                    Notification::make()->title('Relatório aprovado!')->success()->send();
                }),

            Actions\Action::make('devolver')
                ->label('Devolver para Correção')
                ->icon('heroicon-o-arrow-uturn-left')
                ->color('danger')
                ->visible(fn (RelatorioProgressoAdmin $record) => $record->status === 'submetido')
                ->form([
                    Forms\Components\Textarea::make('parecer_direccao')
                        ->label('Motivo da Devolução / Correções Necessárias')
                        ->rows(4)
                        ->required(),
                ])
                ->action(function (RelatorioProgressoAdmin $record, array $data) {
                    $record->update([
                        'status' => 'devolvido',
                        'parecer_direccao' => $data['parecer_direccao'],
                        'reviewed_at' => now(),
                        'reviewed_by' => auth()->id(),
                    ]);

                    RelatorioProgressoResource::notificarBolsista($record);
                    Notification::make()->title('Relatório devolvido ao bolsista.')->warning()->send();
                }),

            Actions\Action::make('imprimir')
                ->label('PDF / Imprimir')
                ->icon('heroicon-o-printer')
                ->url(fn (RelatorioProgressoAdmin $record) => route('relatorios-progresso.imprimir', $record))
                ->openUrlInNewTab(),
        ];
    }
}