<?php

namespace App\Filament\Resources\MeuRelatorioProgressoResource\Pages;

use App\Filament\Resources\MeuRelatorioProgressoResource;
use Filament\Actions;
use Filament\Resources\Pages\ListRecords;

class ListMeuRelatorioProgressos extends ListRecords
{
    protected static string $resource = MeuRelatorioProgressoResource::class;

    protected function getHeaderActions(): array
    {
        return [
            Actions\CreateAction::make(),
        ];
    }
}
