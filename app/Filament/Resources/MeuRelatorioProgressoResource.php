<?php

namespace App\Filament\Resources;

use App\Filament\Resources\MeuRelatorioProgressoResource\Pages;
use App\Models\RelatorioProgresso;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;

class MeuRelatorioProgressoResource extends Resource
{
    protected static ?string $model = RelatorioProgresso::class;
    protected static ?string $navigationIcon = 'heroicon-o-document-check'; 
    protected static ?string $navigationGroup = 'Formação de Docentes';
    protected static ?string $navigationLabel = 'Relatórios de Progresso';
    protected static ?string $modelLabel = 'Relatório de Progresso';
    protected static ?string $pluralModelLabel = 'Relatórios de Progresso';
    protected static bool $hasTitleCaseModelLabel = false;

    public static function getEloquentQuery(): Builder
    {
        $docenteId = auth()->user()?->docenteEmFormacao?->id;

        return parent::getEloquentQuery()
            ->where('docente_em_formacao_id', $docenteId ?? 0);
    }

    public static function canEdit($record): bool
    {
        return in_array($record->status, ['rascunho', 'devolvido'], true);
    }

    public static function form(Form $form): Form
    {
        $docente = auth()->user()?->docenteEmFormacao;
        $sugerido = $docente?->proximoPeriodoSugerido();

        return $form->schema([
            // Aviso caso tenha sido devolvido pela Direcção Científica
            Forms\Components\Placeholder::make('parecer_alerta')
                ->label('Parecer da Direcção Científica')
                ->content(fn (?RelatorioProgresso $record) => $record?->parecer_direccao ?? '')
                ->visible(fn (?RelatorioProgresso $record) => filled($record?->parecer_direccao))
                ->columnSpanFull(),

            // PERÍODO RELATADO
            Forms\Components\Section::make('Período Relatado')
                ->columns(3)
                ->schema([
                    Forms\Components\Hidden::make('docente_em_formacao_id')
                        ->default($docente?->id),

                    Forms\Components\TextInput::make('numero_sequencial')
                        ->label('N.º do Relatório')
                        ->numeric()
                        ->default($sugerido['sequencial'] ?? 1)
                        ->required(),

                    Forms\Components\DatePicker::make('periodo_inicio')
                        ->label('Período: De')
                        ->default($sugerido['inicio'] ?? null)
                        ->required(),

                    Forms\Components\DatePicker::make('periodo_fim')
                        ->label('Até')
                        ->afterOrEqual('periodo_inicio')
                        ->default($sugerido['fim'] ?? null)
                        ->required(),
                ]),

            // I. IDENTIFICAÇÃO DO BOLSISTA
            Forms\Components\Section::make('I. Identificação do Bolsista')
                ->columns(3)
                ->schema([
                    Forms\Components\Placeholder::make('info_nome')
                        ->label('Nome completo')
                        ->content($docente?->nome_completo ?? '—'),

                    Forms\Components\Placeholder::make('info_unidade')
                        ->label('Unidade Orgânica de origem')
                        ->content($docente?->organicUnit?->name ?? '—'),

                    Forms\Components\TextInput::make('bi_passaporte')
                        ->label('N.º de Bilhete de Identidade / Passaporte')
                        ->default($docente?->bi_passaporte)
                        ->required(),

                    Forms\Components\Placeholder::make('info_nivel')
                        ->label('Nível que frequenta')
                        ->content($docente?->nivel_em_curso ?? '—'),

                    Forms\Components\Placeholder::make('info_curso')
                        ->label('Programa / Curso que frequenta')
                        ->content($docente?->curso ?? '—'),

                    Forms\Components\Placeholder::make('info_instituicao')
                        ->label('Universidade / Instituição de formação')
                        ->content($docente?->instituicao ?? '—'),

                    Forms\Components\TextInput::make('provincia_estado')
                        ->label('Província / Estado')
                        ->default($docente?->provincia_estado ?? $docente?->cidade)
                        ->required(),

                    Forms\Components\Placeholder::make('info_pais')
                        ->label('País')
                        ->content($docente?->pais ?? '—'),

                    Forms\Components\Placeholder::make('info_financiador')
                        ->label('Entidade que financia a bolsa')
                        ->content($docente?->financiador ?? '—'),

                    Forms\Components\DatePicker::make('bolsa_inicio')
                        ->label('Vigência da bolsa (Início)')
                        ->default($docente?->bolsa_inicio)
                        ->required(),

                    Forms\Components\DatePicker::make('bolsa_fim')
                        ->label('Vigência da bolsa (Fim - duração normal sem prorrogação)')
                        ->default($docente?->bolsa_fim)
                        ->afterOrEqual('bolsa_inicio')
                        ->required(),

                    Forms\Components\Placeholder::make('info_regime')
                        ->label('Regime da bolsa')
                        ->content($docente?->regime_bolsa ?? '—'),
                ]),

            // II. RELAÇÃO DE DISCIPLINAS
            Forms\Components\Section::make('II. Relação de Disciplinas Previstas e Frequentadas no Período')
                ->schema([
                    Forms\Components\Repeater::make('disciplinas_previstas')
                        ->label('2.1. Disciplinas Previstas no Período')
                        ->schema([
                            Forms\Components\TextInput::make('nome_disciplina')
                                ->label('Nome da disciplina')
                                ->required()
                                ->columnSpan(2),
                            Forms\Components\Radio::make('tipo')
                                ->label('Tipo de disciplina')
                                ->options([
                                    'Obrigatória' => 'Obrigatória',
                                    'Optativa' => 'Optativa',
                                ])
                                ->inline()
                                ->required(),
                            Forms\Components\TextInput::make('observacoes')
                                ->label('Observações'),
                        ])
                        ->columns(4)
                        ->defaultItems(0)
                        ->addActionLabel('Adicionar disciplina prevista')
                        ->collapsible(),

                    Forms\Components\Repeater::make('disciplinas_realizadas')
                        ->label('2.2. Disciplinas Realizadas no Período')
                        ->schema([
                            Forms\Components\TextInput::make('nome_disciplina')
                                ->label('Nome da disciplina')
                                ->required(),
                            Forms\Components\TextInput::make('nome_professor')
                                ->label('Nome do Professor')
                                ->required(),
                            Forms\Components\TextInput::make('actividades_realizadas')
                                ->label('Actividades realizadas')
                                ->required(),
                            Forms\Components\TextInput::make('resultado')
                                ->label('Resultado')
                                ->required(),
                            Forms\Components\TextInput::make('observacoes')
                                ->label('Observações'),
                        ])
                        ->columns(5)
                        ->defaultItems(0)
                        ->addActionLabel('Adicionar disciplina realizada')
                        ->collapsible(),
                ]),

            // III, IV, V e VI
            Forms\Components\Section::make('III. Andamento da Dissertação / Tese')
                ->schema([
                    Forms\Components\Textarea::make('andamento_dissertacao')
                        ->hiddenLabel()
                        ->placeholder('Apresente, resumidamente, o ponto de situação da dissertação ou tese, incluindo as datas de cada sessão de orientação tida e o resultado obtido.')
                        ->rows(4)
                        ->required(),
                ]),

            Forms\Components\Section::make('IV. Exames Realizados no Período')
                ->schema([
                    Forms\Components\Textarea::make('exames_realizados')
                        ->hiddenLabel()
                        ->placeholder('Descreva, resumidamente, os exames previstos e realizados/não realizados no período, bem como os resultados e créditos obtidos.')
                        ->rows(4),
                ]),

            Forms\Components\Section::make('V. Outras Actividades Realizadas no Período')
                ->schema([
                    Forms\Components\Textarea::make('outras_actividades')
                        ->hiddenLabel()
                        ->placeholder('Liste as outras actividades realizadas (participação/organização de eventos científicos, participação/desenvolvimento de pesquisas, entre outras).')
                        ->rows(4),
                ]),

            Forms\Components\Section::make('VI. Constrangimentos')
                ->schema([
                    Forms\Components\Textarea::make('constrangimentos')
                        ->hiddenLabel()
                        ->placeholder('Descreva, resumidamente, os constrangimentos tidos no período e os mecanismos de superação.')
                        ->rows(4),
                ]),

            // VII. ANEXOS
            Forms\Components\Section::make('VII. Anexos Comprovativos')
                ->description('Anexe os documentos que comprovam o que foi descrito no relatório.')
                ->schema([
                    Forms\Components\Repeater::make('anexos')
                        ->hiddenLabel()
                        ->schema([
                            Forms\Components\Select::make('tipo')
                                ->label('Tipo de Documento')
                                ->options(RelatorioProgresso::TIPOS_ANEXOS)
                                ->required(),
                            Forms\Components\FileUpload::make('ficheiro')
                                ->label('Ficheiro (PDF ou Imagem)')
                                ->disk('public')
                                ->directory('relatorios-progresso/anexos')
                                ->acceptedFileTypes(['application/pdf', 'image/*'])
                                ->maxSize(10240)
                                ->required(),
                        ])
                        ->columns(2)
                        ->defaultItems(0)
                        ->addActionLabel('Adicionar Anexo'),

                    Forms\Components\TextInput::make('local_assinatura')
                        ->label('Local de Submissão')
                        ->default($docente?->cidade ?? 'Nampula')
                        ->required(),
                ]),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('numero_sequencial')
                    ->label('N.º')
                    ->formatStateUsing(fn ($state) => "{$state}.º Relatório")
                    ->sortable(),

                Tables\Columns\TextColumn::make('periodo_inicio')
                    ->label('Período Relatado')
                    ->formatStateUsing(fn (RelatorioProgresso $record) =>
                        $record->periodo_inicio->format('d/m/Y') . ' a ' . $record->periodo_fim->format('d/m/Y')
                    ),

                Tables\Columns\TextColumn::make('status')
                    ->label('Estado')
                    ->badge()
                    ->color(fn (string $state): string => match ($state) {
                        'aprovado' => 'success',
                        'submetido' => 'info',
                        'devolvido' => 'danger',
                        default => 'warning',
                    })
                    ->formatStateUsing(fn (string $state): string => match ($state) {
                        'rascunho' => 'Rascunho',
                        'submetido' => 'Submetido',
                        'aprovado' => 'Aprovado',
                        'devolvido' => 'Devolvido p/ Correção',
                        default => $state,
                    }),

                Tables\Columns\TextColumn::make('submitted_at')
                    ->label('Submetido em')
                    ->dateTime('d/m/Y H:i')
                    ->placeholder('Não submetido'),
            ])
            ->actions([
                Tables\Actions\EditAction::make()
                    ->visible(fn (RelatorioProgresso $record) => in_array($record->status, ['rascunho', 'devolvido'], true)),

                Tables\Actions\Action::make('submeter')
                    ->label('Submeter')
                    ->icon('heroicon-o-paper-airplane')
                    ->color('success')
                    ->requiresConfirmation()
                    ->modalHeading('Submeter Relatório de Progresso')
                    ->modalDescription('Após submeter, o relatório será enviado à Direcção Científica e não poderá ser alterado salvo se for devolvido.')
                    ->visible(fn (RelatorioProgresso $record) => in_array($record->status, ['rascunho', 'devolvido'], true))
                    ->action(function (RelatorioProgresso $record) {
                        // Sincroniza BI/Província/Vigência no perfil do docente para relatórios futuros
                        $record->docente->update([
                            'bi_passaporte' => $record->bi_passaporte,
                            'provincia_estado' => $record->provincia_estado,
                            'bolsa_inicio' => $record->bolsa_inicio,
                            'bolsa_fim' => $record->bolsa_fim,
                        ]);

                        $record->update([
                            'status' => 'submetido',
                            'submitted_at' => now(),
                        ]);
                    }),

                Tables\Actions\Action::make('imprimir')
                    ->label('PDF / Imprimir')
                    ->icon('heroicon-o-printer')
                    ->url(fn (RelatorioProgresso $record) => route('relatorios-progresso.imprimir', $record))
                    ->openUrlInNewTab(),
            ])
            ->defaultSort('periodo_fim', 'desc');
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListMeuRelatorioProgressos::route('/'),
            'create' => Pages\CreateMeuRelatorioProgresso::route('/create'),
            'edit' => Pages\EditMeuRelatorioProgresso::route('/{record}/edit'),
        ];
    }
}