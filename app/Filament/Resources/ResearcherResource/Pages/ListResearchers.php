<?php

namespace App\Filament\Resources\ResearcherResource\Pages;

use App\Filament\Resources\ResearcherResource;
use App\Models\OrganicUnit;
use Filament\Actions;
use Filament\Forms;
use Filament\Forms\Get;
use Filament\Resources\Pages\ListRecords;
use Illuminate\Support\Facades\URL;
use Illuminate\Support\HtmlString;

class ListResearchers extends ListRecords
{
    protected static string $resource = ResearcherResource::class;

    protected function getHeaderActions(): array
    {
        return [
            Actions\Action::make('shareRegistrationLink')
                ->label('Gerar Link de Cadastro')
                ->icon('heroicon-o-share')
                ->color('info')
                ->modalHeading('Partilhar Link de Auto-Cadastro de Professores')
                ->modalDescription('Envie este link por WhatsApp ou e-mail para que os professores preencham os seus próprios dados.')
                ->modalSubmitAction(false)
                ->modalCancelActionLabel('Fechar')
                ->form([
                    Forms\Components\Select::make('organic_unit_id')
                        ->label('Restringir a uma Unidade Orgânica (Opcional)')
                        ->options(fn () => OrganicUnit::query()->orderBy('name')->pluck('name', 'id'))
                        ->placeholder('Todas as unidades (o professor escolhe)')
                        ->searchable()
                        ->live(),

                    Forms\Components\Select::make('days')
                        ->label('Validade do Link')
                        ->options([
                            7 => '7 dias',
                            15 => '15 dias',
                            30 => '30 dias',
                            60 => '60 dias',
                        ])
                        ->default(30)
                        ->required()
                        ->live(),

                    Forms\Components\Placeholder::make('generated_url')
                        ->label('Link Pronto a Partilhar')
                        ->content(function (Get $get): HtmlString {
                            $days = (int) ($get('days') ?: 30);
                            $params = [];

                            if ($unitId = $get('organic_unit_id')) {
                                $params['organic_unit'] = $unitId;
                            }

                            $url = URL::temporarySignedRoute(
                                'researchers.public-register',
                                now()->addDays($days),
                                $params
                            );

                            $escapedUrl = e($url);

                            return new HtmlString("
                                <div style='display:flex; gap:8px; align-items:center;'>
                                    <input id='public-researcher-link' type='text' readonly value='{$escapedUrl}'
                                        style='width:100%; padding:8px 10px; border:1px solid #d1d5db; border-radius:8px; font-size:13px; background:#f9fafb;' />
                                    <button type='button'
                                        onclick=\"navigator.clipboard.writeText(document.getElementById('public-researcher-link').value); this.innerText='Copiado!'; setTimeout(() => this.innerText='Copiar', 2000);\"
                                        style='padding:8px 14px; background:#0284c7; color:#fff; border:none; border-radius:8px; font-weight:600; cursor:pointer; white-space:nowrap;'>
                                        Copiar
                                    </button>
                                </div>
                            ");
                        }),
                ]),

            Actions\CreateAction::make(),
        ];
    }
}