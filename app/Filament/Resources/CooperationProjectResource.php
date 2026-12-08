<?php

namespace App\Filament\Resources;

use App\Filament\Resources\CooperationProjectResource\Pages;
use App\Models\CooperationProject;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Forms\Get;
use Filament\Forms\Set;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Support\Facades\Storage;

class CooperationProjectResource extends BaseResource
{
    protected static ?string $model = CooperationProject::class;

    protected static ?string $navigationIcon = 'heroicon-o-globe-alt';
    protected static ?string $navigationGroup = 'PRODUÇÃO CIENTÍFICA';
    protected static ?string $label = 'Projecto de Cooperação';
    protected static ?string $pluralLabel = 'Projectos de Cooperação';
    protected static ?int $navigationSort = 3;

    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\Grid::make(3)->schema([

                    // COLUNA PRINCIPAL (2 COLUNAS)
                    Forms\Components\Group::make([
                        Forms\Components\Tabs::make('Dados do Projeto de Cooperação')
                            ->tabs([

                                // ABA 1: IDENTIFICAÇÃO E PARCERIA
                                Forms\Components\Tabs\Tab::make('Identificação e Parceria')
                                    ->icon('heroicon-o-identification')
                                    ->schema([
                                        Forms\Components\TextInput::make('title')
                                            ->label('Título do Projeto de Cooperação')
                                            ->placeholder('Ex: Fortalecimento das Competências Científicas em Recursos Marinhos')
                                            ->required()
                                            ->columnSpanFull(),

                                        Forms\Components\TextInput::make('code')
                                            ->label('Código / Referência')
                                            ->placeholder('Ex: COOP-UR-2026/02'),

                                        Forms\Components\Select::make('modality')
                                            ->label('Modalidade de Cooperação')
                                            ->options([
                                                'Investigação Científica Conjunta' => 'Investigação Científica Conjunta',
                                                'Mobilidade Académica (Docente/Estudantil)' => 'Mobilidade Académica (Docente/Estudantil)',
                                                'Desenvolvimento Institucional e Infraestrutura' => 'Desenvolvimento Institucional e Infraestrutura',
                                                'Pós-Graduação e Formação Doutoral' => 'Pós-Graduação e Formação Doutoral',
                                                'Capacitação Pedagógica e Curricular' => 'Capacitação Pedagógica e Curricular',
                                                'Extensão Comunitária Internacional' => 'Extensão Comunitária Internacional',
                                                'Outro' => 'Outro',
                                            ])
                                            ->default('Investigação Científica Conjunta')
                                            ->required(),

                                        Forms\Components\TextInput::make('partner_institution')
                                            ->label('Instituição Parceira')
                                            ->placeholder('Ex: Universidade de Coimbra, Fiocruz, DAAD')
                                            ->required(),

                                        Forms\Components\TextInput::make('partner_country')
                                            ->label('País do Parceiro')
                                            ->default('Portugal')
                                            ->required(),

                                        Forms\Components\Select::make('scope')
                                            ->label('Âmbito Territorial')
                                            ->options([
                                                'Nacional' => 'Nacional',
                                                'Internacional (Bilateral)' => 'Internacional (Bilateral)',
                                                'Regional (SADC)' => 'Regional (SADC)',
                                                'Comunidade CPLP' => 'Comunidade CPLP',
                                                'Multilateral / Consórcio' => 'Multilateral / Consórcio',
                                            ])
                                            ->default('Internacional (Bilateral)')
                                            ->required(),

                                        Forms\Components\Select::make('knowledge_area_id')
                                            ->label('Área Científica Geral')
                                            ->relationship('knowledgeArea', 'name')
                                            ->searchable()
                                            ->preload(),
                                    ])->columns(2),

                                // ABA 2: ENQUADRAMENTO E COORDENAÇÃO
                                Forms\Components\Tabs\Tab::make('Coordenação e Enquadramento')
                                    ->icon('heroicon-o-user-group')
                                    ->schema([
                                        // Múltiplos Coordenadores
                                        Forms\Components\Select::make('coordinators')
                                            ->label('Coordenadores / Pontos Focais UniRovuma')
                                            ->relationship('coordinators', 'name')
                                            ->multiple()
                                            ->searchable()
                                            ->preload()
                                            ->required()
                                            ->helperText('Pode seleccionar um ou mais coordenadores/investigadores.')
                                            ->columnSpanFull(),

                                        // Múltiplas Unidades Orgânicas
                                        Forms\Components\Select::make('organicUnits')
                                            ->label('Faculdades / Unidades Orgânicas Beneficiárias')
                                            ->relationship('organicUnits', 'name')
                                            ->getOptionLabelFromRecordUsing(fn ($record) => "{$record->name} ({$record->sigla})")
                                            ->multiple()
                                            ->searchable()
                                            ->preload()
                                            ->helperText('Pode seleccionar várias unidades orgânicas envolvidas no projecto.')
                                            ->columnSpanFull(),

                                        Forms\Components\TextInput::make('external_coordinator_name')
                                            ->label('Coordenador na Instituição Parceira')
                                            ->placeholder('Ex: Prof. Doutor António Dias'),

                                        Forms\Components\TextInput::make('external_coordinator_email')
                                            ->label('E-mail do Coordenador Externo')
                                            ->email(),

                                        // Campos de Objectivos opcionais
                                        Forms\Components\Textarea::make('abstract')
                                            ->label('Resumo e Objetivos do Projeto (Opcional)')
                                            ->rows(4)
                                            ->nullable()
                                            ->columnSpanFull(),

                                        Forms\Components\Textarea::make('expected_results')
                                            ->label('Resultados e Entregáveis Esperados (Opcional)')
                                            ->placeholder('Ex: Publicação de 3 artigos conjuntos, intercâmbio de 2 docentes, instalação de equipamento laboratorial...')
                                            ->rows(3)
                                            ->nullable()
                                            ->columnSpanFull(),
                                    ])->columns(2),

                                // ABA 3: CRONOGRAMA E FINANCIAMENTO
                                Forms\Components\Tabs\Tab::make('Cronograma e Financiamento')
                                    ->icon('heroicon-o-banknotes')
                                    ->schema([
                                        Forms\Components\DatePicker::make('start_date')
                                            ->label('Data de Início'),

                                        Forms\Components\DatePicker::make('end_date')
                                            ->label('Data de Término Prevista'),

                                        // Pergunta obrigatória antes de preencher os dados de financiamento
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
                                                    $set('budget', null);
                                                }
                                            })
                                            ->columnSpanFull(),

                                        // Dados relacionados ao financiamento (visíveis apenas se is_funded = true)
                                        Forms\Components\Section::make('Detalhes do Financiamento')
                                            ->schema([
                                                Forms\Components\TextInput::make('funding_agency')
                                                    ->label('Agência / Entidade Financiadora')
                                                    ->placeholder('Ex: Erasmus+, DAAD, FNI, Embaixada da França')
                                                    ->required(fn (Get $get): bool => (bool) $get('is_funded'))
                                                    ->columnSpanFull(),

                                                Forms\Components\TextInput::make('budget')
                                                    ->label('Orçamento Global')
                                                    ->numeric()
                                                    ->minValue(0),

                                                Forms\Components\Select::make('currency')
                                                    ->label('Moeda')
                                                    ->options([
                                                        'MZN' => 'MZN (Metical)',
                                                        'USD' => 'USD (Dólar)',
                                                        'EUR' => 'EUR (Euro)',
                                                    ])
                                                    ->default('MZN'),
                                            ])
                                            ->columns(2)
                                            ->visible(fn (Get $get): bool => (bool) $get('is_funded'))
                                            ->columnSpanFull(),

                                        Forms\Components\FileUpload::make('document_path')
                                            ->label('Documento da Proposta / Acordo (PDF)')
                                            ->directory('cooperation-projects/docs')
                                            ->acceptedFileTypes(['application/pdf'])
                                            ->maxSize(20480)
                                            ->openable()
                                            ->downloadable()
                                            ->columnSpanFull(),
                                    ])->columns(2),

                            ])
                    ])->columnSpan(2),

                    // COLUNA LATERAL ADMINISTRATIVA (1 COLUNA)
                    Forms\Components\Group::make([
                        Forms\Components\Section::make('Gestão Institucional')
                            ->schema([
                                Forms\Components\Select::make('status')
                                    ->label('Estado do Projeto')
                                    ->options([
                                        'proposal' => 'Em Elaboração / Negociação',
                                        'approved' => 'Aprovado',
                                        'in_progress' => 'Em Execução',
                                        'completed' => 'Concluído',
                                        'suspended' => 'Suspenso',
                                        'canceled' => 'Cancelado',
                                    ])
                                    ->default('in_progress')
                                    ->required(),

                                Forms\Components\Toggle::make('is_public')
                                    ->label('Visível no Portal Público')
                                    ->helperText('Apresentar na vitrine de Cooperação da UniRovuma.')
                                    ->default(true)
                                    ->onColor('success'),

                                Forms\Components\Placeholder::make('created_at')
                                    ->label('Registado em')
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
                    ->label('Projeto')
                    ->limit(35)
                    ->tooltip(fn ($record) => $record->title)
                    ->searchable()
                    ->sortable(),

                Tables\Columns\TextColumn::make('partner_institution')
                    ->label('Parceiro')
                    ->description(fn (CooperationProject $record) => "{$record->partner_country} ({$record->scope})")
                    ->searchable(),

                Tables\Columns\TextColumn::make('coordinators.name')
                    ->label('Coordenadores UniRovuma')
                    ->badge()
                    ->color('gray')
                    ->limitList(2)
                    ->expandableLimitedList()
                    ->toggleable(),

                Tables\Columns\TextColumn::make('organicUnits.sigla')
                    ->label('Unidades')
                    ->badge()
                    ->color('info')
                    ->placeholder('UniRovuma'),

                Tables\Columns\IconColumn::make('is_funded')
                    ->label('Financiado')
                    ->boolean()
                    ->trueIcon('heroicon-o-banknotes')
                    ->falseIcon('heroicon-o-minus-circle')
                    ->trueColor('success')
                    ->falseColor('gray'),

                Tables\Columns\TextColumn::make('modality')
                    ->label('Modalidade')
                    ->badge()
                    ->color('gray')
                    ->toggleable(isToggledHiddenByDefault: true),

                Tables\Columns\TextColumn::make('status')
                    ->label('Estado')
                    ->badge()
                    ->formatStateUsing(fn (string $state): string => match ($state) {
                        'proposal' => 'Em Negociação',
                        'approved' => 'Aprovado',
                        'in_progress' => 'Em Execução',
                        'completed' => 'Concluído',
                        'suspended' => 'Suspenso',
                        'canceled' => 'Cancelado',
                        default => $state,
                    })
                    ->colors([
                        'warning' => 'proposal',
                        'info' => 'approved',
                        'primary' => 'in_progress',
                        'success' => 'completed',
                        'danger' => ['suspended', 'canceled'],
                    ]),

                Tables\Columns\IconColumn::make('is_public')
                    ->label('Público')
                    ->boolean(),
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('status')
                    ->label('Estado do Projeto')
                    ->options([
                        'in_progress' => 'Em Execução',
                        'approved' => 'Aprovado',
                        'completed' => 'Concluído',
                        'proposal' => 'Em Negociação',
                    ]),

                Tables\Filters\TernaryFilter::make('is_funded')
                    ->label('Financiado'),

                Tables\Filters\SelectFilter::make('scope')
                    ->label('Âmbito')
                    ->options([
                        'Nacional' => 'Nacional',
                        'Internacional (Bilateral)' => 'Internacional (Bilateral)',
                        'Regional (SADC)' => 'Regional (SADC)',
                        'Comunidade CPLP' => 'Comunidade CPLP',
                        'Multilateral / Consórcio' => 'Multilateral / Consórcio',
                    ]),

                Tables\Filters\SelectFilter::make('organicUnits')
                    ->relationship('organicUnits', 'sigla')
                    ->multiple()
                    ->label('Unidades Orgânicas'),
            ])
            ->actions([
                Tables\Actions\ViewAction::make(),
                Tables\Actions\EditAction::make(),

                Tables\Actions\Action::make('download_doc')
                    ->label('Baixar PDF')
                    ->icon('heroicon-o-document-arrow-down')
                    ->url(fn (CooperationProject $record) => Storage::url($record->document_path))
                    ->openUrlInNewTab()
                    ->visible(fn (CooperationProject $record) => filled($record->document_path)),
            ]);
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListCooperationProjects::route('/'),
            'create' => Pages\CreateCooperationProject::route('/create'),
            'edit' => Pages\EditCooperationProject::route('/{record}/edit'),
        ];
    }
}