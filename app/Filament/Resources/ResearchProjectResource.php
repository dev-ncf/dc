<?php

namespace App\Filament\Resources;

use App\Filament\Resources\ResearchProjectResource\Pages;
use App\Models\ResearchProject;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Forms\Get;
use Filament\Forms\Set;
use Filament\Notifications\Notification;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Support\Facades\Storage;

class ResearchProjectResource extends BaseResource
{
    protected static ?string $model = ResearchProject::class;
    protected static ?string $navigationIcon = 'heroicon-o-beaker';
    protected static ?string $navigationGroup = 'PRODUÇÃO CIENTÍFICA';
    protected static ?string $label = 'Projecto de Pesquisa';
    protected static ?string $pluralLabel = 'Projectos de Pesquisa';
    protected static ?int $navigationSort = 0;

    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\Grid::make(3)->schema([

                    // COLUNA DA ESQUERDA (WIZARD - 2 colunas)
                    Forms\Components\Group::make([
                        Forms\Components\Wizard::make([

                            // PASSO 1: IDENTIFICAÇÃO, COORDENADORES (RESEARCHERS) E UNIDADES
                            Forms\Components\Wizard\Step::make('Identificação')
                                ->icon('heroicon-o-information-circle')
                                ->schema([
                                    Forms\Components\TextInput::make('title')
                                        ->label('Título do Projeto')
                                        ->required()
                                        ->columnSpanFull(),

                                    // Múltiplos Coordenadores vindos da tabela `researchers`
                                    Forms\Components\Select::make('coordinators')
                                        ->label('Coordenadores (Investigadores)')
                                        ->relationship('coordinators', 'name')
                                        ->getOptionLabelFromRecordUsing(
                                            fn ($record) => trim(($record->academic_title ? "{$record->academic_title} " : '') . $record->name)
                                        )
                                        ->multiple()
                                        ->searchable(['name', 'academic_title', 'email'])
                                        ->preload()
                                        ->required()
                                        ->helperText('Seleccione um ou mais investigadores como coordenadores.'),

                                    // Múltiplas Unidades Orgânicas
                                    Forms\Components\Select::make('organicUnits')
                                        ->label('Faculdades / Unidades Orgânicas')
                                        ->relationship('organicUnits', 'name')
                                        ->getOptionLabelFromRecordUsing(fn ($record) => "{$record->name} ({$record->sigla})")
                                        ->multiple()
                                        ->searchable(['name', 'sigla'])
                                        ->preload()
                                        ->helperText('Pode seleccionar várias unidades envolvidas.'),

                                    Forms\Components\Select::make('knowledge_area_id')
                                        ->label('Área Científica')
                                        ->relationship('knowledgeArea', 'name')
                                        ->searchable()
                                        ->preload()
                                        ->required()
                                        ->columnSpanFull(),
                                ])->columns(2),

                            // PASSO 2: RESUMO E OBJECTIVOS (OPCIONAIS) + DOCUMENTAÇÃO
                            Forms\Components\Wizard\Step::make('Resumo e Documentação')
                                ->icon('heroicon-o-document-plus')
                                ->schema([
                                    Forms\Components\Textarea::make('abstract')
                                        ->label('Resumo Executivo / Objectivos (Opcional)')
                                        ->rows(4)
                                        ->nullable()
                                        ->columnSpanFull(),

                                    Forms\Components\RichEditor::make('description')
                                        ->label('Objectivos Específicos / Descrição (Opcional)')
                                        ->nullable()
                                        ->columnSpanFull(),

                                    Forms\Components\FileUpload::make('project_file_path')
                                        ->label('Proposta Técnica (PDF)')
                                        ->directory('projects/docs')
                                        ->acceptedFileTypes(['application/pdf'])
                                        ->openable()
                                        ->downloadable()
                                        ->required(fn (string $operation): bool => $operation === 'create')
                                        ->columnSpanFull(),
                                ]),

                            // PASSO 3: PLANEAMENTO E FINANCIAMENTO CONDICIONAL
                            Forms\Components\Wizard\Step::make('Planeamento e Financiamento')
                                ->icon('heroicon-o-currency-dollar')
                                ->schema([
                                    Forms\Components\Grid::make(2)->schema([
                                        Forms\Components\DatePicker::make('start_date')->label('Data Início'),
                                        Forms\Components\DatePicker::make('end_date')->label('Data Fim Prevista'),
                                    ]),

                                    Forms\Components\Radio::make('is_funded')
                                        ->label('O projecto foi financiado?')
                                        ->options([
                                            1 => 'Sim, possui financiamento',
                                            0 => 'Não possui financiamento',
                                        ])
                                        ->inline()
                                        ->default(0)
                                        ->required()
                                        ->live()
                                        ->afterStateUpdated(function ($state, Set $set) {
                                            if (!(bool) $state) {
                                                $set('funding_agency', null);
                                                $set('requested_budget', 0);
                                                $set('approved_budget', 0);
                                            }
                                        }),

                                    Forms\Components\Section::make('Dados do Financiamento')
                                        ->schema([
                                            Forms\Components\TextInput::make('funding_agency')
                                                ->label('Entidade Financiadora')
                                                ->placeholder('Ex: FNI, União Europeia, Banco Mundial...')
                                                ->required(fn (Get $get): bool => (bool) $get('is_funded'))
                                                ->columnSpanFull(),

                                            Forms\Components\TextInput::make('requested_budget')
                                                ->label('Orçamento Solicitado')
                                                ->numeric()
                                                ->minValue(0)
                                                ->default(0)
                                                ->dehydrateStateUsing(fn ($state) => $state ?? 0)
                                                ->prefix('MZN'),

                                            Forms\Components\TextInput::make('approved_budget')
                                                ->label('Orçamento Aprovado')
                                                ->numeric()
                                                ->minValue(0)
                                                ->default(0)
                                                ->dehydrateStateUsing(fn ($state) => $state ?? 0)
                                                ->prefix('MZN'),
                                        ])
                                        ->columns(2)
                                        ->visible(fn (Get $get): bool => (bool) $get('is_funded')),
                                ]),
                        ])
                    ])->columnSpan(2),

                    // COLUNA DA DIREITA (CONTROLE ADMINISTRATIVO - 1 coluna)
                    Forms\Components\Group::make([
                        Forms\Components\Section::make('Controle Administrativo')
                            ->schema([
                                Forms\Components\Select::make('status')
                                    ->label('Estado do Projeto')
                                    ->options([
                                        'pending_validation' => 'Pendente',
                                        'searching_funds' => 'Busca Financiamento',
                                        'portfolio' => 'Na Carteira',
                                        'funded' => 'Financiado',
                                        'in_execution' => 'Em Execução',
                                        'completed' => 'Concluído',
                                        'rejected' => 'Rejeitado',
                                    ])
                                    ->default('pending_validation')
                                    ->required()
                                    ->native(false),

                                Forms\Components\Toggle::make('is_public')
                                    ->label('Visível no Site')
                                    ->helperText('Define se o público pode ver este projeto.')
                                    ->onColor('success'),

                                Forms\Components\Placeholder::make('created_at')
                                    ->label('Submetido em')
                                    ->content(fn ($record) => $record?->created_at?->format('d/m/Y H:i') ?? 'Agora'),
                            ])
                    ])->columnSpan(1),
                ])
            ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('title')
                    ->label('Título')
                    ->limit(35)
                    ->tooltip(fn ($record) => $record->title)
                    ->searchable()
                    ->sortable(),

                Tables\Columns\TextColumn::make('coordinators.name')
                    ->label('Coordenadores')
                    ->badge()
                    ->color('gray')
                    ->limitList(2)
                    ->expandableLimitedList()
                    ->searchable(),

                Tables\Columns\TextColumn::make('organicUnits.sigla')
                    ->label('Unidades')
                    ->badge()
                    ->color('info')
                    ->placeholder('Geral'),

                Tables\Columns\IconColumn::make('is_funded')
                    ->label('Financiado')
                    ->boolean()
                    ->trueIcon('heroicon-o-banknotes')
                    ->falseIcon('heroicon-o-minus-circle')
                    ->trueColor('success')
                    ->falseColor('gray'),

                Tables\Columns\TextColumn::make('status')
                    ->label('Estado')
                    ->badge()
                    ->formatStateUsing(fn (string $state): string => match ($state) {
                        'pending_validation' => 'Pendente',
                        'searching_funds' => 'Busca Financiamento',
                        'portfolio' => 'Na Carteira',
                        'funded' => 'Financiado',
                        'in_execution' => 'Em Execução',
                        'completed' => 'Concluído',
                        'rejected' => 'Rejeitado',
                        default => $state,
                    })
                    ->colors([
                        'gray' => 'pending_validation',
                        'warning' => 'searching_funds',
                        'info' => 'portfolio',
                        'success' => ['funded', 'completed'],
                        'primary' => 'in_execution',
                        'danger' => 'rejected',
                    ]),

                Tables\Columns\TextColumn::make('requested_budget')
                    ->label('Orçamento')
                    ->money('MZN')
                    ->toggleable(),

                Tables\Columns\IconColumn::make('is_public')
                    ->label('Público')
                    ->boolean(),
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('status')
                    ->label('Estado')
                    ->options([
                        'pending_validation' => 'Pendente',
                        'searching_funds' => 'Busca Financiamento',
                        'portfolio' => 'Carteira',
                        'funded' => 'Financiado',
                        'in_execution' => 'Em Execução',
                        'completed' => 'Concluído',
                        'rejected' => 'Rejeitado',
                    ]),

                Tables\Filters\TernaryFilter::make('is_funded')
                    ->label('Financiado'),

                Tables\Filters\SelectFilter::make('coordinators')
                    ->relationship('coordinators', 'name')
                    ->multiple()
                    ->searchable()
                    ->preload()
                    ->label('Coordenador (Investigador)'),

                Tables\Filters\SelectFilter::make('organicUnits')
                    ->relationship('organicUnits', 'sigla')
                    ->multiple()
                    ->preload()
                    ->label('Unidade Orgânica'),
            ])
            ->actions([
                Tables\Actions\ActionGroup::make([
                    Tables\Actions\EditAction::make(),

                    Tables\Actions\Action::make('updateStatus')
                        ->label('Alterar Status')
                        ->icon('heroicon-o-arrow-path')
                        ->color('info')
                        ->fillForm(fn (ResearchProject $record): array => [
                            'status' => $record->status,
                        ])
                        ->form([
                            Forms\Components\Select::make('status')
                                ->label('Novo Estado')
                                ->options([
                                    'pending_validation' => 'Pendente',
                                    'searching_funds' => 'Busca Financiamento',
                                    'portfolio' => 'Na Carteira',
                                    'funded' => 'Financiado',
                                    'in_execution' => 'Em Execução',
                                    'completed' => 'Concluído',
                                    'rejected' => 'Rejeitado',
                                ])
                                ->required()
                                ->native(false),
                        ])
                        ->action(function (ResearchProject $record, array $data): void {
                            $record->update(['status' => $data['status']]);

                            Notification::make()
                                ->title('Estado actualizado com sucesso!')
                                ->success()
                                ->send();
                        }),

                    Tables\Actions\Action::make('download')
                        ->label('Baixar PDF')
                        ->icon('heroicon-o-document-arrow-down')
                        ->url(fn (ResearchProject $record) => Storage::url($record->project_file_path))
                        ->openUrlInNewTab()
                        ->visible(fn (ResearchProject $record) => filled($record->project_file_path)),

                    Tables\Actions\DeleteAction::make(),
                ]),
            ]);
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListResearchProjects::route('/'),
            'create' => Pages\CreateResearchProject::route('/create'),
            'edit' => Pages\EditResearchProject::route('/{record}/edit'),
        ];
    }
}