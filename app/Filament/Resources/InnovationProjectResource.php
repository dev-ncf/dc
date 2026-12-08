<?php

namespace App\Filament\Resources;

use App\Filament\Resources\InnovationProjectResource\Pages;
use App\Models\InnovationProject;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Forms\Get;
use Filament\Forms\Set;
use Filament\Notifications\Notification;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Support\Facades\Storage;

class InnovationProjectResource extends BaseResource
{
    protected static ?string $model = InnovationProject::class;
    protected static ?string $navigationIcon = 'heroicon-o-light-bulb';
    protected static ?string $navigationGroup = 'PRODUÇÃO CIENTÍFICA';
    protected static ?string $label = 'Projecto de Inovação';
    protected static ?string $pluralLabel = 'Projectos de Inovação';
    protected static ?int $navigationSort = 2;

    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\Grid::make(3)->schema([

                    // COLUNA ESQUERDA (WIZARD - 2 colunas)
                    Forms\Components\Group::make([
                        Forms\Components\Wizard::make([

                            // PASSO 1: IDENTIFICAÇÃO, INVENTORES E UNIDADES
                            Forms\Components\Wizard\Step::make('Identificação da Inovação')
                                ->icon('heroicon-o-sparkles')
                                ->schema([
                                    Forms\Components\TextInput::make('title')
                                        ->label('Título da Inovação / Protótipo')
                                        ->required()
                                        ->columnSpanFull(),

                                    // Múltiplos Inventores / Coordenadores (Researchers)
                                    Forms\Components\Select::make('inventors')
                                        ->label('Inventores / Coordenadores (Investigadores)')
                                        ->relationship('inventors', 'name')
                                        ->getOptionLabelFromRecordUsing(
                                            fn ($record) => trim(($record->academic_title ? "{$record->academic_title} " : '') . $record->name)
                                        )
                                        ->multiple()
                                        ->searchable(['name', 'academic_title', 'email'])
                                        ->preload()
                                        ->required()
                                        ->helperText('Pode seleccionar um ou mais investigadores.'),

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
                                        ->label('Área Científica / Tecnológica')
                                        ->relationship('knowledgeArea', 'name')
                                        ->searchable()
                                        ->preload()
                                        ->required(),

                                    Forms\Components\Select::make('innovation_type')
                                        ->label('Categoria da Inovação')
                                        ->options([
                                            'prototipo_tecnologico' => 'Protótipo Tecnológico / Hardware',
                                            'produto_alimentar' => 'Processamento Agroalimentar / Bioproduto',
                                            'software' => 'Software / Aplicativo Digital',
                                            'patente' => 'Registo de Patente / Propriedade Intelectual',
                                        ])
                                        ->native(false)
                                        ->required(),

                                    Forms\Components\Select::make('trl_level')
                                        ->label('Nível de Maturidade (TRL)')
                                        ->options([
                                            'trl_1_3' => 'TRL 1-3: Conceito / Pesquisa Básica',
                                            'trl_4_6' => 'TRL 4-6: Protótipo / Teste em Laboratório',
                                            'trl_7_9' => 'TRL 7-9: Pronto para o Mercado / Comercializável',
                                        ])
                                        ->native(false)
                                        ->required()
                                        ->columnSpanFull(),
                                ])->columns(2),

                            // PASSO 2: RESUMO / OBJECTIVOS OPCIONAIS E DOCUMENTAÇÃO
                            Forms\Components\Wizard\Step::make('Mercado e Documentação')
                                ->icon('heroicon-o-presentation-chart-line')
                                ->schema([
                                    Forms\Components\Textarea::make('abstract')
                                        ->label('Descrição / Resumo Técnico e Objectivos (Opcional)')
                                        ->nullable()
                                        ->rows(4)
                                        ->columnSpanFull(),

                                    Forms\Components\Textarea::make('market_potential')
                                        ->label('Potencial de Mercado e Aplicabilidade (Opcional)')
                                        ->helperText('Como este produto resolve um problema real da sociedade ou mercado?')
                                        ->nullable()
                                        ->rows(3)
                                        ->columnSpanFull(),

                                    Forms\Components\FileUpload::make('project_file_path')
                                        ->label('Pitch Deck / Documentação Técnica (PDF)')
                                        ->directory('innovation-projects/docs')
                                        ->acceptedFileTypes(['application/pdf'])
                                        ->openable()
                                        ->downloadable()
                                        ->required(fn (string $operation): bool => $operation === 'create')
                                        ->columnSpanFull(),
                                ]),

                            // PASSO 3: CRONOGRAMA E FINANCIAMENTO CONDICIONAL
                            Forms\Components\Wizard\Step::make('Cronograma e Financiamento')
                                ->icon('heroicon-o-currency-dollar')
                                ->schema([
                                    Forms\Components\Grid::make(2)->schema([
                                        Forms\Components\DatePicker::make('start_date')->label('Data de Início'),
                                        Forms\Components\DatePicker::make('end_date')->label('Data Prevista de Conclusão'),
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
                                                $set('funding_source', null);
                                                $set('requested_budget', null);
                                            }
                                        }),

                                    Forms\Components\Section::make('Dados do Financiamento')
                                        ->schema([
                                            Forms\Components\TextInput::make('funding_source')
                                                ->label('Fonte de Financiamento / Incubadora')
                                                ->placeholder('Ex: FNI, Incubadora UniRovuma, Parceiro Privado...')
                                                ->required(fn (Get $get): bool => (bool) $get('is_funded')),

                                            Forms\Components\TextInput::make('requested_budget')
                                                ->label('Orçamento / Investimento')
                                                ->numeric()
                                                ->minValue(0)
                                                ->prefix('MZN'),
                                        ])
                                        ->columns(2)
                                        ->visible(fn (Get $get): bool => (bool) $get('is_funded')),
                                ]),
                        ])
                    ])->columnSpan(2),

                    // COLUNA DIREITA (ESTADO - 1 coluna)
                    Forms\Components\Group::make([
                        Forms\Components\Section::make('Incubação & Gestão')
                            ->schema([
                                Forms\Components\Select::make('status')
                                    ->label('Estado da Inovação')
                                    ->options([
                                        'pending' => 'Pendente de Avaliação',
                                        'incubating' => 'Em Incubação (Startups)',
                                        'market_ready' => 'Pronto para o Mercado',
                                        'patented' => 'Patenteado / Registado',
                                        'rejected' => 'Rejeitado',
                                    ])
                                    ->default('pending')
                                    ->required()
                                    ->native(false),

                                Forms\Components\Toggle::make('is_public')
                                    ->label('Vitrine de Inovação (Público)')
                                    ->default(true)
                                    ->onColor('success'),

                                Forms\Components\Placeholder::make('created_at')
                                    ->label('Criado em')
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
                    ->label('Inovação')
                    ->searchable()
                    ->sortable()
                    ->limit(30)
                    ->tooltip(fn ($record) => $record->title),

                Tables\Columns\TextColumn::make('inventors.name')
                    ->label('Inventores')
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

                Tables\Columns\TextColumn::make('innovation_type')
                    ->label('Tipo')
                    ->badge()
                    ->formatStateUsing(fn (string $state): string => match ($state) {
                        'prototipo_tecnologico' => 'Protótipo',
                        'produto_alimentar' => 'Agroalimentar',
                        'software' => 'Software',
                        'patente' => 'Patente',
                        default => $state,
                    }),

                Tables\Columns\TextColumn::make('trl_level')
                    ->label('Maturidade')
                    ->badge()
                    ->color('info')
                    ->formatStateUsing(fn (string $state): string => match ($state) {
                        'trl_1_3' => 'TRL 1-3',
                        'trl_4_6' => 'TRL 4-6',
                        'trl_7_9' => 'TRL 7-9',
                        default => $state,
                    }),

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
                        'pending' => 'Pendente',
                        'incubating' => 'Em Incubação',
                        'market_ready' => 'Mercado',
                        'patented' => 'Patenteado',
                        'rejected' => 'Rejeitado',
                        default => $state,
                    })
                    ->colors([
                        'warning' => 'pending',
                        'primary' => 'incubating',
                        'success' => ['market_ready', 'patented'],
                        'danger' => 'rejected',
                    ]),

                Tables\Columns\IconColumn::make('is_public')
                    ->label('Público')
                    ->boolean(),
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('status')
                    ->label('Estado')
                    ->options([
                        'pending' => 'Pendente',
                        'incubating' => 'Em Incubação',
                        'market_ready' => 'Pronto para o Mercado',
                        'patented' => 'Patenteado',
                        'rejected' => 'Rejeitado',
                    ]),

                Tables\Filters\SelectFilter::make('innovation_type')
                    ->label('Tipo')
                    ->options([
                        'prototipo_tecnologico' => 'Protótipo Tecnológico',
                        'produto_alimentar' => 'Agroalimentar',
                        'software' => 'Software',
                        'patente' => 'Patente',
                    ]),

                Tables\Filters\TernaryFilter::make('is_funded')
                    ->label('Financiado'),

                Tables\Filters\SelectFilter::make('inventors')
                    ->relationship('inventors', 'name')
                    ->multiple()
                    ->searchable()
                    ->preload()
                    ->label('Inventor (Investigador)'),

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
                        ->label('Alterar Estado')
                        ->icon('heroicon-o-arrow-path')
                        ->color('info')
                        ->fillForm(fn (InnovationProject $record): array => [
                            'status' => $record->status,
                        ])
                        ->form([
                            Forms\Components\Select::make('status')
                                ->label('Novo Estado')
                                ->options([
                                    'pending' => 'Pendente de Avaliação',
                                    'incubating' => 'Em Incubação (Startups)',
                                    'market_ready' => 'Pronto para o Mercado',
                                    'patented' => 'Patenteado / Registado',
                                    'rejected' => 'Rejeitado',
                                ])
                                ->required()
                                ->native(false),
                        ])
                        ->action(function (InnovationProject $record, array $data): void {
                            $record->update(['status' => $data['status']]);

                            Notification::make()
                                ->title('Estado actualizado com sucesso!')
                                ->success()
                                ->send();
                        }),

                    Tables\Actions\Action::make('download')
                        ->label('Baixar PDF')
                        ->icon('heroicon-o-document-arrow-down')
                        ->url(fn (InnovationProject $record) => Storage::url($record->project_file_path))
                        ->openUrlInNewTab()
                        ->visible(fn (InnovationProject $record) => filled($record->project_file_path)),

                    Tables\Actions\DeleteAction::make(),
                ]),
            ]);
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListInnovationProjects::route('/'),
            'create' => Pages\CreateInnovationProject::route('/create'),
            'edit' => Pages\EditInnovationProject::route('/{record}/edit'),
        ];
    }
}