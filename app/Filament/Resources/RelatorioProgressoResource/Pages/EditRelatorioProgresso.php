<?php

namespace App\Filament\Resources\RelatorioProgressoResource\Pages;

use App\Filament\Resources\RelatorioProgressoResource;
use Filament\Actions;
use Filament\Resources\Pages\EditRecord;

class EditRelatorioProgresso extends EditRecord
{
    protected static string $resource = RelatorioProgressoResource::class;

    protected function getHeaderActions(): array
    {
        return [
            Actions\DeleteAction::make(),
        ];
    }
}
