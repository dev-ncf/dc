<?php

namespace App\Filament\Resources;

use App\Filament\Resources\RelatorioProgressoResource\Pages;
use App\Models\OrganicUnit;
use App\Models\RelatorioProgressoAdmin;
use App\Notifications\ParecerRelatorioNotification;
use Filament\Forms;
use Filament\Infolists;
use Filament\Infolists\Infolist;
use Filament\Notifications\Notification;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Support\Facades\Storage;

class RelatorioProgressoResource extends BaseResource
{
    protected static ?string $model = RelatorioProgressoAdmin::class;

    protected static ?string $navigationIcon = 'heroicon-o-document-magnifying-glass';
    protected static ?string $navigationGroup = 'Formação de Docentes';
    protected static ?string $navigationLabel = 'Relatórios de Bolsistas';
    protected static ?string $modelLabel = 'Relatório de Progresso';
    protected static ?string $pluralModelLabel = 'Relatórios de Progresso';

    protected static function isAdmin(): bool
    {
        $user = auth()->user();

        if (! $user) {
            return false;
        }

        if (method_exists($user, 'hasAnyRole')) {
            return $user->hasAnyRole(['admin', 'Admin', 'super_admin', 'Super Admin', 'super-admin']);
        }

        return in_array(strtolower((string) ($user->role ?? '')), ['admin', 'super_admin', 'super-admin'], true);
    }

    /**
     * Badge no menu mostrando quantos relatórios aguardam revisão
     */
    public static function getNavigationBadge(): ?string
    {
        $count = static::getEloquentQuery()
            ->where('status', 'submetido')
            ->count();

        return $count > 0 ? (string) $count : null;
    }

    public static function getNavigationBadgeColor(): ?string
    {
        return 'warning';
    }

    /**
     * A Direcção Científica não vê rascunhos ainda não submetidos.
     * Utilizadores vinculados a uma Unidade Orgânica veem apenas os seus docentes.
     */
    public static function getEloquentQuery(): Builder
    {
        $query = parent::getEloquentQuery()
            ->with(['docente.organicUnit', 'docente.user', 'reviewer'])
            ->where('status', '!=', 'rascunho');

        if (! static::isAdmin() && filled(auth()->user()?->organic_unit_id)) {
            $unitId = auth()->user()->organic_unit_id;
            $query->whereHas('docente', fn(Builder $q) => $q->where('organic_unit_id', $unitId));
        }

        return $query;
    }

    public static function canCreate(): bool
    {
        return false;
    }

    public static function canEdit($record): bool
    {
        return false;
    }

    /**
     * Visualização completa em formato de leitura (Infolist) para avaliação
     */
    public static function infolist(Infolist $infolist): Infolist
    {
        return $infolist->schema([
            Infolists\Components\Section::make('Estado e Período Relatado')
                ->columns(4)
                ->schema([
                    Infolists\Components\TextEntry::make('numero_sequencial')
                        ->label('Relatório')
                        ->formatStateUsing(fn($state) => "{$state}.º Relatório"),

                    Infolists\Components\TextEntry::make('periodo_inicio')
                        ->label('Período Relatado')
                        ->formatStateUsing(
                            fn(RelatorioProgressoAdmin $record) =>
                            $record->periodo_inicio?->format('d/m/Y') . ' a ' . $record->periodo_fim?->format('d/m/Y')
                        ),

                    Infolists\Components\TextEntry::make('status')
                        ->label('Estado')
                        ->badge()
                        ->color(fn(string $state): string => match ($state) {
                            'aprovado' => 'success',
                            'submetido' => 'warning',
                            'devolvido' => 'danger',
                            default => 'gray',
                        })
                        ->formatStateUsing(fn(string $state): string => match ($state) {
                            'submetido' => 'Aguardando Revisão',
                            'aprovado' => 'Aprovado',
                            'devolvido' => 'Devolvido p/ Correção',
                            default => $state,
                        }),

                    Infolists\Components\TextEntry::make('submitted_at')
                        ->label('Submetido em')
                        ->dateTime('d/m/Y H:i')
                        ->placeholder('—'),

                    Infolists\Components\TextEntry::make('parecer_direccao')
                        ->label('Parecer da Direcção Científica')
                        ->visible(fn(RelatorioProgressoAdmin $record) => filled($record->parecer_direccao))
                        ->columnSpanFull(),
                ]),

            Infolists\Components\Section::make('I. Identificação do Bolsista')
                ->columns(3)
                ->schema([
                    Infolists\Components\TextEntry::make('docente.nome_completo')->label('Nome Completo'),
                    Infolists\Components\TextEntry::make('docente.organicUnit.name')->label('Unidade Orgânica')->placeholder('—'),
                    Infolists\Components\TextEntry::make('bi_passaporte')->label('BI / Passaporte')->placeholder('—'),
                    Infolists\Components\TextEntry::make('docente.nivel_em_curso')->label('Nível que Frequenta'),
                    Infolists\Components\TextEntry::make('docente.curso')->label('Programa / Curso'),
                    Infolists\Components\TextEntry::make('docente.instituicao')->label('Instituição de Formação'),
                    Infolists\Components\TextEntry::make('provincia_estado')->label('Província / Estado'),
                    Infolists\Components\TextEntry::make('docente.pais')->label('País'),
                    Infolists\Components\TextEntry::make('docente.financiador')->label('Financiador')->placeholder('—'),
                    Infolists\Components\TextEntry::make('bolsa_inicio')
                        ->label('Vigência da Bolsa')
                        ->formatStateUsing(
                            fn(RelatorioProgressoAdmin $record) => ($record->bolsa_inicio?->format('d/m/Y') ?? '—') . ' a ' . ($record->bolsa_fim?->format('d/m/Y') ?? '—')
                        ),
                    Infolists\Components\TextEntry::make('docente.regime_bolsa')->label('Regime da Bolsa'),
                    Infolists\Components\TextEntry::make('local_assinatura')->label('Local de Submissão'),
                ]),

            Infolists\Components\Section::make('II. Disciplinas Previstas e Realizadas')
                ->schema([
                    Infolists\Components\RepeatableEntry::make('disciplinas_previstas')
                        ->label('2.1. Disciplinas Previstas no Período')
                        ->columns(3)
                        ->schema([
                            Infolists\Components\TextEntry::make('nome_disciplina')->label('Disciplina'),
                            Infolists\Components\TextEntry::make('tipo')->label('Tipo')->badge(),
                            Infolists\Components\TextEntry::make('observacoes')->label('Observações')->placeholder('—'),
                        ]),

                    Infolists\Components\RepeatableEntry::make('disciplinas_realizadas')
                        ->label('2.2. Disciplinas Realizadas no Período')
                        ->columns(5)
                        ->schema([
                            Infolists\Components\TextEntry::make('nome_disciplina')->label('Disciplina'),
                            Infolists\Components\TextEntry::make('nome_professor')->label('Professor'),
                            Infolists\Components\TextEntry::make('actividades_realizadas')->label('Actividades'),
                            Infolists\Components\TextEntry::make('resultado')->label('Resultado')->badge(),
                            Infolists\Components\TextEntry::make('observacoes')->label('Observações')->placeholder('—'),
                        ]),
                ]),

            Infolists\Components\Section::make('III a VI. Relato Académico')
                ->schema([
                    Infolists\Components\TextEntry::make('andamento_dissertacao')
                        ->label('III. Andamento da Dissertação / Tese')
                        ->placeholder('—'),
                    Infolists\Components\TextEntry::make('exames_realizados')
                        ->label('IV. Exames Realizados no Período')
                        ->placeholder('—'),
                    Infolists\Components\TextEntry::make('outras_actividades')
                        ->label('V. Outras Actividades Realizadas')
                        ->placeholder('—'),
                    Infolists\Components\TextEntry::make('constrangimentos')
                        ->label('VI. Constrangimentos')
                        ->placeholder('—'),
                ]),

            Infolists\Components\Section::make('VII. Anexos Comprovativos')
                ->schema([
                    Infolists\Components\RepeatableEntry::make('anexos')
                        ->hiddenLabel()
                        ->columns(2)
                        ->schema([
                            Infolists\Components\TextEntry::make('tipo')
                                ->label('Tipo de Documento')
                                ->formatStateUsing(fn(?string $state) => RelatorioProgressoAdmin::TIPOS_ANEXOS[$state] ?? $state),

                            Infolists\Components\TextEntry::make('ficheiro')
                                ->label('Ficheiro Anexo')
                                ->formatStateUsing(fn() => 'Abrir / Descarregar Documento')
                                ->badge()
                                ->color('info')
                                ->url(
                                    fn(?string $state) => $state ? Storage::disk('public')->url($state) : null,
                                    shouldOpenInNewTab: true
                                ),
                        ]),
                ]),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('docente.nome_completo')
                    ->label('Bolsista')
                    ->description(
                        fn(RelatorioProgressoAdmin $record) =>
                        "{$record->docente?->nivel_em_curso} • {$record->docente?->curso}"
                    )
                    ->searchable()
                    ->sortable(),

                Tables\Columns\TextColumn::make('docente.organicUnit.sigla')
                    ->label('Unidade')
                    ->badge()
                    ->color('gray')
                    ->sortable(),

                Tables\Columns\TextColumn::make('numero_sequencial')
                    ->label('N.º')
                    ->formatStateUsing(fn($state) => "{$state}.º")
                    ->sortable(),

                Tables\Columns\TextColumn::make('periodo_inicio')
                    ->label('Período Relatado')
                    ->formatStateUsing(
                        fn(RelatorioProgressoAdmin $record) =>
                        $record->periodo_inicio?->format('d/m/Y') . ' a ' . $record->periodo_fim?->format('d/m/Y')
                    ),

                Tables\Columns\TextColumn::make('status')
                    ->label('Estado')
                    ->badge()
                    ->color(fn(string $state): string => match ($state) {
                        'aprovado' => 'success',
                        'submetido' => 'warning',
                        'devolvido' => 'danger',
                        default => 'gray',
                    })
                    ->formatStateUsing(fn(string $state): string => match ($state) {
                        'submetido' => 'Aguardando Revisão',
                        'aprovado' => 'Aprovado',
                        'devolvido' => 'Devolvido',
                        default => $state,
                    }),

                Tables\Columns\TextColumn::make('submitted_at')
                    ->label('Submetido em')
                    ->dateTime('d/m/Y H:i')
                    ->sortable(),
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('status')
                    ->label('Estado')
                    ->options([
                        'submetido' => 'Aguardando Revisão',
                        'aprovado' => 'Aprovado',
                        'devolvido' => 'Devolvido p/ Correção',
                    ]),

                Tables\Filters\SelectFilter::make('organic_unit_id')
                    ->label('Unidade Orgânica')
                    ->options(fn() => OrganicUnit::orderBy('name')->pluck('name', 'id'))
                    ->query(function (Builder $query, array $data) {
                        if (! empty($data['value'])) {
                            $query->whereHas('docente', fn(Builder $q) => $q->where('organic_unit_id', $data['value']));
                        }
                    })
                    ->visible(fn() => static::isAdmin()),

                Tables\Filters\SelectFilter::make('nivel_em_curso')
                    ->label('Nível')
                    ->options([
                        'Mestrado' => 'Mestrado',
                        'Doutorado' => 'Doutorado',
                        'Pós-doutorado' => 'Pós-doutorado',
                    ])
                    ->query(function (Builder $query, array $data) {
                        if (! empty($data['value'])) {
                            $query->whereHas('docente', fn(Builder $q) => $q->where('nivel_em_curso', $data['value']));
                        }
                    }),
            ])
            ->actions([
                Tables\Actions\ViewAction::make()->label('Analisar'),

                Tables\Actions\Action::make('aprovar')
                    ->label('Aprovar')
                    ->icon('heroicon-o-check-circle')
                    ->color('success')
                    ->requiresConfirmation()
                    ->visible(fn(RelatorioProgressoAdmin $record) => $record->status !== 'aprovado')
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

                        static::notificarBolsista($record);

                        Notification::make()->title('Relatório aprovado com sucesso!')->success()->send();
                    }),

                Tables\Actions\Action::make('devolver')
                    ->label('Devolver')
                    ->icon('heroicon-o-arrow-uturn-left')
                    ->color('danger')
                    ->visible(fn(RelatorioProgressoAdmin $record) => $record->status === 'submetido')
                    ->form([
                        Forms\Components\Textarea::make('parecer_direccao')
                            ->label('Motivo da Devolução / Orientações para Correção')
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

                        static::notificarBolsista($record);

                        Notification::make()->title('Relatório devolvido ao bolsista.')->warning()->send();
                    }),

                Tables\Actions\Action::make('imprimir')
                    ->label('PDF')
                    ->icon('heroicon-o-printer')
                    ->url(fn(RelatorioProgressoAdmin $record) => route('relatorios-progresso.imprimir', $record))
                    ->openUrlInNewTab(),
            ])
            ->defaultSort('submitted_at', 'desc');
    }

    public static function notificarBolsista(RelatorioProgressoAdmin $record): void
    {
        $user = $record->docente?->user;
        if (! $user) {
            return;
        }

        try {
            $user->notify(new ParecerRelatorioNotification($record));
        } catch (\Throwable) {
            // Não bloqueia a avaliação caso o SMTP falhe
        }
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListRelatorioProgressos::route('/'),
            'view' => Pages\ViewRelatorioProgresso::route('/{record}'),
        ];
    }
}
